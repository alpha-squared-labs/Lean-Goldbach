/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.GammaBounds
import LeanGoldbach.RealFourier
import LeanGoldbach.DirichletGrowth
import LeanGoldbach.Vendored.DivisorBounds
import Mathlib.NumberTheory.Harmonic.Bounds
import Mathlib.Analysis.MellinInversion
import Mathlib.Analysis.Fourier.FourierTransformDeriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Lib.Analytic.EntireLFunction

/-! The analytic estimates entering (A1) and (A2). -/

noncomputable section

open Finset MeasureTheory MeromorphicOn Set
open scoped ArithmeticFunction.Moebius ArithmeticFunction.vonMangoldt BigOperators ENNReal
  FourierTransform InnerProductSpace

namespace LeanGoldbach
/-- Zeros of the character L-function in the open critical strip. -/
def nontrivialZeros {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) : Set ℂ :=
  {ρ | 0 < ρ.re ∧ ρ.re < 1 ∧ χ.LFunction ρ = 0}
/-- Nontrivial zeros whose ordinates lie within one of height t. -/
def zeroWindow {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (t : ℝ) : Set ℂ :=
  {ρ ∈ nontrivialZeros χ | |ρ.im - t| ≤ 1}
/-- The zero window at t fits in the disk about 2+it of radius 9/4. -/
private theorem zeroWindow_subset_closedBall {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (t : ℝ) :
    zeroWindow χ t ⊆ Metric.closedBall (2 + (t : ℂ) * Complex.I) (9 / 4) := by
  rintro z ⟨⟨hlo, hhi, _⟩, hband⟩
  let c : ℂ := 2 + (t : ℂ) * Complex.I
  rw [Metric.mem_closedBall, dist_eq_norm]
  change ‖z - c‖ ≤ 9 / 4
  have hre : (z - c).re = z.re - 2 := by simp [c, Complex.sub_re]
  have him : (z - c).im = z.im - t := by simp [c, Complex.sub_im]
  have hr : |z.re - 2| ≤ 2 := abs_le.mpr ⟨by linarith, by linarith⟩
  have hr' := pow_le_pow_left₀ (abs_nonneg _) hr 2
  have hi' := pow_le_pow_left₀ (abs_nonneg _) hband 2
  simp only [sq_abs] at hr' hi'
  have hn : ‖z - c‖ ^ 2 ≤ (9 / 4 : ℝ) ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply, hre, him, ← sq, ← sq]
    linarith
  exact (sq_le_sq₀ (norm_nonneg _) (by norm_num)).mp hn
/-- Uniform polynomial growth of the pole-removed L-function on the larger zero-counting disk. -/
private theorem norm_entireDirichletL_on_ball :
    ∃ A : ℝ, 1 ≤ A ∧ ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (t : ℝ) (z : ℂ),
      z ∈ Metric.closedBall (2 + (t : ℂ) * Complex.I) (11 / 4) →
      ‖entireDirichletL χ z‖ ≤ A * ((q : ℝ) * (|t| + 2)) ^ (7 : ℕ) := by
  obtain ⟨C, hC, hnorm⟩ := norm_entireDirichletL
  refine ⟨64 * C, by linarith, ?_⟩
  intro q _ χ t z hz
  let c : ℂ := 2 + (t : ℂ) * Complex.I
  have hdist : ‖z - c‖ ≤ 11 / 4 := by simpa only [Metric.mem_closedBall, dist_eq_norm] using hz
  have hre : (z - c).re = z.re - 2 := by simp [c, Complex.sub_re]
  have hres := abs_le.mp ((Complex.abs_re_le_norm (z - c)).trans hdist)
  rw [hre] at hres
  have hc : ‖c‖ ≤ 2 + |t| := by
    simpa [c, norm_mul, Real.norm_eq_abs] using norm_add_le (2 : ℂ) ((t : ℂ) * Complex.I)
  have hn : ‖z‖ + 2 ≤ 4 * (|t| + 2) := by
    have h := norm_add_le (z - c) c
    rw [sub_add_cancel] at h
    linarith [abs_nonneg t]
  have ht : 1 ≤ |t| + 2 := by linarith [abs_nonneg t]
  calc
    _ ≤ C * (q : ℝ) ^ 7 * (‖z‖ + 2) ^ 3 := hnorm q χ z (by linarith [hres.1]) (by linarith [hres.2])
    _ ≤ C * (q : ℝ) ^ 7 * (4 * (|t| + 2)) ^ 3 :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hn 3) (by positivity)
    _ = 64 * C * (q : ℝ) ^ 7 * (|t| + 2) ^ 3 := by ring
    _ ≤ 64 * C * (q : ℝ) ^ 7 * (|t| + 2) ^ 7 :=
      mul_le_mul_of_nonneg_left (pow_le_pow_right₀ ht (by decide)) (by positivity)
    _ = _ := by ring
/-- Control the logarithm of the polynomial growth majorant relative to a lower bound at the disk centre. -/
private theorem log_polynomial_bound {A Q V : ℝ} (hA : 1 ≤ A) (hQ : 2 ≤ Q) (hV : 1 / 2 ≤ V) :
    Real.log (A * Q ^ 7 / V) ≤ (Real.log (2 * A) / Real.log 2 + 7) * Real.log Q := by
  have hV₀ : 0 < V := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hV
  have hQ₀ : 0 < Q := (by norm_num : (0 : ℝ) < 2).trans_le hQ
  have hlogA : 0 ≤ Real.log (2 * A) := Real.log_nonneg (by linarith)
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hupper : A * Q ^ 7 / V ≤ 2 * (A * Q ^ 7) := by
    apply (div_le_iff₀ hV₀).2
    have h := mul_le_mul_of_nonneg_left hV (by positivity : 0 ≤ 2 * (A * Q ^ 7))
    linarith
  have hconst := mul_le_mul_of_nonneg_left (Real.log_le_log (by norm_num : (0 : ℝ) < 2) hQ)
    (div_nonneg hlogA hlog2.le)
  rw [div_mul_cancel₀ _ hlog2.ne'] at hconst
  calc
    _ ≤ Real.log (2 * (A * Q ^ 7)) := Real.log_le_log (by positivity) hupper
    _ = Real.log (2 * A) + 7 * Real.log Q := by
      rw [← mul_assoc, Real.log_mul (by positivity) (pow_ne_zero _ hQ₀.ne'), Real.log_pow]
      norm_num
    _ ≤ _ := by rw [add_mul]; exact add_le_add hconst le_rfl

open scoped LSeries.notation in
/-- The pole-removed L-function has absolute value at least one half on Re s = 2. -/ private theorem entireDirichletL_center_lower {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (t : ℝ) :
    (1 / 2 : ℝ) ≤ ‖entireDirichletL χ (2 + (t : ℂ) * Complex.I)‖ := by
  let c : ℂ := 2 + (t : ℂ) * Complex.I
  let g : ℕ → ℂ := ↗χ * ↗μ
  have hre : c.re = 2 := by simp [c]
  have hσ : 1 < c.re := by rw [hre]; norm_num
  have hgs : LSeriesSummable g c := χ.LSeriesSummable_mul (ArithmeticFunction.LSeriesSummable_moebius_iff.mpr hσ)
  have hmul : χ.LFunction c * LSeries g c = 1 := by
    rw [χ.LFunction_eq_LSeries hσ]
    exact DirichletCharacter.LSeries.mul_mu_eq_one χ hσ
  have hg (n : ℕ) : ‖g n‖ ≤ 1 := by
    have hμ : ‖((μ n : ℤ) : ℂ)‖ ≤ 1 := by
      norm_cast
      exact ArithmeticFunction.abs_moebius_le_one
    change ‖χ (n : ZMod q) * ((μ n : ℤ) : ℂ)‖ ≤ 1
    rw [norm_mul]
    exact (mul_le_mul (χ.norm_le_one n) hμ (norm_nonneg _) zero_le_one).trans_eq (one_mul _)
  have ht (n : ℕ) : ‖LSeries.term g c n‖ ≤ 1 / (n : ℝ) ^ 2 := by
    rw [LSeries.norm_term_eq, hre]
    by_cases hn : n = 0
    · simp [hn]
    · rw [ite_eq_right hn, ← Real.rpow_natCast]
      norm_num only [Nat.cast_ofNat]
      exact div_le_div_of_nonneg_right (hg n) (Real.rpow_nonneg (Nat.cast_nonneg _) _)
  have hnorm : ‖LSeries g c‖ ≤ (2 : ℝ) := by
    calc
      _ ≤ ∑' n, ‖LSeries.term g c n‖ := norm_tsum_le_tsum_norm hgs.norm
      _ ≤ ∑' n : ℕ, 1 / (n : ℝ) ^ 2 := hgs.norm.tsum_le_tsum ht hasSum_zeta_two.summable
      _ = Real.pi ^ 2 / 6 := hasSum_zeta_two.tsum_eq
      _ ≤ _ := by
        have hpi := pow_le_pow_left₀ Real.pi_pos.le Real.pi_lt_d2.le 2
        linarith
  have hL : (1 / 2 : ℝ) ≤ ‖χ.LFunction c‖ := by
    have h := congrArg norm hmul
    rw [norm_mul, norm_one] at h
    have h' := mul_le_mul_of_nonneg_left hnorm (norm_nonneg (χ.LFunction c))
    linarith
  have hne : c ≠ 1 := by
    intro he
    rw [he] at hre
    norm_num at hre
  have hfactor : (1 : ℝ) ≤ ‖if χ = 1 then c - 1 else 1‖ := by
    split_ifs
    · have hsub : (c - 1).re = 1 := by norm_num [Complex.sub_re, hre]
      simpa only [hsub] using Complex.re_le_norm (c - 1)
    · simp
  change (1 / 2 : ℝ) ≤ ‖entireDirichletL χ c‖
  rw [entireDirichletL_apply_of_ne_one χ hne, norm_mul]
  exact hL.trans (le_mul_of_one_le_left (norm_nonneg _) hfactor)
/-- The centre of each zero-counting disk is a nonzero point of the pole-removed L-function. -/
private theorem entireDirichletL_center_ne_zero {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (t : ℝ) :
    entireDirichletL χ (2 + (t : ℂ) * Complex.I) ≠ 0 :=
  norm_pos_iff.mp ((by norm_num : 0 < (1 / 2 : ℝ)).trans_le (entireDirichletL_center_lower χ t))
/-- Only finitely many nontrivial zeros occur in a unit-height window. -/
theorem zeroWindow_finite {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (t : ℝ) :
    (zeroWindow χ t).Finite := by
  let L := entireDirichletL χ
  let c : ℂ := 2 + (t : ℂ) * Complex.I
  let K := Metric.closedBall c (9 / 4)
  have ha (z : ℂ) : AnalyticAt ℂ L z := (differentiable_entireDirichletL χ).analyticAt z
  have hm : MeromorphicOn L Set.univ := fun z _ => (ha z).meromorphicAt
  have h₂ : L 2 ≠ 0 := by simpa [L] using entireDirichletL_center_ne_zero χ 0
  have h₂order : meromorphicOrderAt L 2 ≠ ⊤ := by
    rw [(ha 2).meromorphicOrderAt_eq, (ha 2).analyticOrderAt_eq_zero.mpr h₂]
    simp
  have hd : {z | L z ≠ 0} ∈ Filter.codiscreteWithin K :=
    (show MeromorphicOn L K from fun z _ => (ha z).meromorphicAt).eventually_codiscreteWithin_apply_ne_zero fun _ _ =>
      hm.meromorphicOrderAt_ne_top_of_isPreconnected isPreconnected_univ (Set.mem_univ (2 : ℂ))
        (Set.mem_univ _) h₂order
  refine ((isCompact_closedBall c (9 / 4)).finite_sdiff_of_mem_codiscreteWithin hd).subset ?_
  intro z hz
  have hzne : z ≠ 1 := by
    have hre := hz.1.2.1
    rintro rfl
    norm_num at hre
  refine ⟨zeroWindow_subset_closedBall χ t hz, ?_⟩
  change ¬entireDirichletL χ z ≠ 0
  rw [entireDirichletL_apply_of_ne_one χ hzne, hz.1.2.2, mul_zero]
  simp

/-- Uniform in the modulus, including the principal character and modulus one. -/
theorem zeroWindow_count :
    ∃ C : ℝ, 0 < C ∧ ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (t : ℝ),
      (zeroWindow χ t).Finite ∧
      (∑ᶠ ρ ∈ zeroWindow χ t, (analyticOrderNatAt χ.LFunction ρ : ℝ)) ≤
        C * Real.log (q * (|t| + 2)) := by
  classical
  obtain ⟨A, hA, hgrowth⟩ := norm_entireDirichletL_on_ball
  let k : ℕ := 7
  let B := Real.log (2 * A) / Real.log 2 + (k : ℝ)
  have hA₀ : 0 < A := zero_lt_one.trans_le hA
  have hlogA : 0 < Real.log (2 * A) := Real.log_pos (by linarith)
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hB : 0 < B := add_pos_of_pos_of_nonneg (div_pos hlogA hlog2) (Nat.cast_nonneg _)
  let r : ℝ := 9 / 4
  let R : ℝ := 5 / 2
  have hlog : 0 < Real.log (R / r) := Real.log_pos (by norm_num [R, r])
  refine ⟨B / Real.log (R / r), div_pos hB hlog, ?_⟩
  intro q _ χ t
  let c : ℂ := 2 + (t : ℂ) * Complex.I
  let Q := (q : ℝ) * (|t| + 2)
  let M := A * Q ^ k
  let L := entireDirichletL χ
  let K := Metric.closedBall c r
  have ha (z : ℂ) : AnalyticAt ℂ L z := (differentiable_entireDirichletL χ).analyticAt z
  have hK : AnalyticOnNhd ℂ L K := fun z _ => ha z
  have hf := zeroWindow_finite χ t
  have hnz : L c ≠ 0 := entireDirichletL_center_ne_zero χ t
  have hQ : 2 ≤ Q := by
    have hq : (1 : ℝ) ≤ q := by exact_mod_cast (NeZero.pos q)
    exact (by linarith [abs_nonneg t] : 2 ≤ |t| + 2).trans (le_mul_of_one_le_left (by positivity) hq)
  have hM : 1 ≤ M := one_le_mul_of_one_le_of_one_le hA (one_le_pow₀ (by linarith))
  have hratio : Real.log (M / ‖L c‖) ≤ B * Real.log Q := by
    simpa only [M, B, k, Nat.cast_ofNat] using
      log_polynomial_bound hA hQ (entireDirichletL_center_lower χ t)
  have hJ : ((∑ᶠ z, (divisor L K) z : ℤ) : ℝ) ≤
      Real.log (M / ‖L c‖) / Real.log (R / r) := by
    have hbig : AnalyticOnNhd ℂ L (Metric.closedBall c |R|) := fun z _ => ha z
    have hb (z : ℂ) (hz : z ∈ Metric.sphere c |R|) : ‖L z‖ ≤ M := by
      apply hgrowth q χ t z
      have hd := Metric.mem_sphere.mp hz
      exact Metric.mem_closedBall.mpr (hd.trans_le (by norm_num [R]))
    have h := AnalyticOnNhd.sum_divisor_le (r := r) (R := R)
      (by norm_num [r]) (by norm_num [r, R]) hM hbig hnz hb
    have hball : Metric.closedBall c |r| = K := by
      dsimp [K]
      rw [abs_of_nonneg (by norm_num [r] : 0 ≤ r)]
    rw [hball] at h
    exact h
  have hdiv (z : ℂ) (hz : z ∈ zeroWindow χ t) :
      (divisor L K) z = (analyticOrderNatAt χ.LFunction z : ℤ) := by
    have hzK : z ∈ K := zeroWindow_subset_closedBall χ t hz
    have hzne : z ≠ 1 := by
      have hre := hz.1.2.1
      rintro rfl
      norm_num at hre
    have haχ : AnalyticAt ℂ χ.LFunction z := by
      apply Complex.analyticAt_iff_eventually_differentiableAt.mpr
      filter_upwards [isOpen_ne.mem_nhds hzne] with w hw
      exact χ.differentiableAt_LFunction w (.inl hw)
    have horeq : meromorphicOrderAt L z = meromorphicOrderAt χ.LFunction z := by
      by_cases hχ : χ = 1
      · have heq : L =ᶠ[nhds z] (fun w : ℂ => w - 1) * χ.LFunction := by
          filter_upwards [isOpen_ne.mem_nhds hzne] with w hw
          exact (entireDirichletL_apply_of_ne_one χ hw).trans (by simp [hχ])
        have haf : AnalyticAt ℂ (fun w : ℂ => w - 1) z := analyticAt_id.sub analyticAt_const
        exact (meromorphicOrderAt_congr (heq.filter_mono nhdsWithin_le_nhds)).trans
          (meromorphicOrderAt_mul_of_ne_zero haf (sub_ne_zero.mpr hzne))
      · rw [show L = χ.LFunction by simp [L, entireDirichletL, hχ]]
    rw [hK.meromorphicOn.divisor_apply hzK, horeq, haχ.meromorphicOrderAt_eq]
    unfold analyticOrderNatAt
    generalize analyticOrderAt χ.LFunction z = n
    cases n using ENat.recTopCoe <;> simp
  have hfin : (divisor L K).support.Finite := (divisor L K).finiteSupport (isCompact_closedBall _ _)
  have hsum : (∑ᶠ z ∈ zeroWindow χ t, (analyticOrderNatAt χ.LFunction z : ℝ)) ≤
      ∑ᶠ z, ((divisor L K) z : ℝ) := by
    let S := hf.toFinset ∪ hfin.toFinset
    have hs : Function.support (fun z => ((divisor L K) z : ℝ)) ⊆ (S : Set ℂ) := by
      intro z hz
      have hz' : z ∈ (divisor L K).support := by simpa [Function.mem_support] using hz
      exact Finset.mem_union.mpr (.inr (show z ∈ hfin.toFinset by simpa using hz'))
    rw [finsum_mem_eq_finite_toFinset_sum _ hf, finsum_eq_finsetSum_of_support_subset _ hs]
    calc
      _ = ∑ z ∈ hf.toFinset, ((divisor L K) z : ℝ) := by
        apply Finset.sum_congr rfl
        intro z hz
        have hz' : z ∈ zeroWindow χ t := by simpa using hz
        exact_mod_cast (hdiv z hz').symm
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg Finset.subset_union_left
        (fun z _ _ => by exact_mod_cast hK.divisor_nonneg z)
  refine ⟨hf, hsum.trans ?_⟩
  have hcast := map_finsum (Int.castRingHom ℝ) hfin
  change ((∑ᶠ z, (divisor L K) z : ℤ) : ℝ) = (∑ᶠ z, ((divisor L K) z : ℝ)) at hcast
  rw [← hcast]
  exact (hJ.trans (div_le_div_of_nonneg_right hratio hlog.le)).trans_eq (by ring)
/-- Bound the total multiplicity of a selected set of zeros by that of its containing window. -/
private theorem sum_zeroOrders_le_window {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    (t : ℝ) (S : Finset (nontrivialZeros χ))
    (hS : ∀ ρ ∈ S, (ρ : ℂ) ∈ zeroWindow χ t) :
    (∑ ρ ∈ S, (analyticOrderNatAt χ.LFunction ρ : ℝ)) ≤
      ∑ᶠ ρ ∈ zeroWindow χ t, (analyticOrderNatAt χ.LFunction ρ : ℝ) := by
  classical
  let val : nontrivialZeros χ ↪ ℂ := ⟨Subtype.val, Subtype.val_injective⟩
  have hfin := zeroWindow_finite χ t
  have hsub : S.map val ⊆ hfin.toFinset := by
    intro ρ hρ
    obtain ⟨r, hr, rfl⟩ := Finset.mem_map.mp hρ
    exact hfin.mem_toFinset.mpr (hS r hr)
  rw [finsum_mem_eq_finite_toFinset_sum _ hfin]
  calc
    _ = ∑ ρ ∈ S.map val, (analyticOrderNatAt χ.LFunction ρ : ℝ) :=
      (Finset.sum_map _ _ _).symm
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => Nat.cast_nonneg _)
/-- A logarithmic zero count per window bounds the multiplicity in a shell of absolute ordinates. -/
private theorem sum_zeroOrders_le_height {C : ℝ} {q : ℕ} [NeZero q]
    (χ : DirichletCharacter ℂ q) (k : ℕ) (S : Finset (nontrivialZeros χ))
    (hcount : ∀ t : ℝ, (∑ᶠ ρ ∈ zeroWindow χ t, (analyticOrderNatAt χ.LFunction ρ : ℝ)) ≤
      C * Real.log (q * (|t| + 2)))
    (hS : ∀ ρ ∈ S, ⌊|(ρ : ℂ).im|⌋₊ = k) :
    (∑ ρ ∈ S, (analyticOrderNatAt χ.LFunction ρ : ℝ)) ≤
      2 * C * Real.log (q * ((k : ℝ) + 2)) := by
  classical
  have hrange (ρ : nontrivialZeros χ) (hρ : ρ ∈ S) :
      (k : ℝ) ≤ |(ρ : ℂ).im| ∧ |(ρ : ℂ).im| < (k : ℝ) + 1 := by
    rw [← hS ρ hρ]
    exact ⟨Nat.floor_le (abs_nonneg _), Nat.lt_floor_add_one _⟩
  rw [← Finset.sum_filter_add_sum_filter_not S (fun ρ : nontrivialZeros χ => 0 ≤ (ρ : ℂ).im)]
  have hpos := sum_zeroOrders_le_window χ (k : ℝ)
    (S.filter fun ρ => 0 ≤ (ρ : ℂ).im) (by
      intro ρ hρ
      obtain ⟨hρ, him⟩ := Finset.mem_filter.mp hρ
      have hr := hrange ρ hρ
      rw [abs_of_nonneg him] at hr
      exact ⟨ρ.property, abs_le.mpr ⟨by linarith only [hr.1], by linarith only [hr.2]⟩⟩)
  have hneg := sum_zeroOrders_le_window χ (-(k : ℝ))
    (S.filter fun ρ => ¬0 ≤ (ρ : ℂ).im) (by
      intro ρ hρ
      obtain ⟨hρ, him⟩ := Finset.mem_filter.mp hρ
      have hr := hrange ρ hρ
      rw [abs_of_neg (lt_of_not_ge him)] at hr
      exact ⟨ρ.property, abs_le.mpr ⟨by linarith only [hr.2], by linarith only [hr.1]⟩⟩)
  have h₁ := hpos.trans (hcount (k : ℝ))
  have h₂ := hneg.trans (hcount (-(k : ℝ)))
  rw [abs_of_nonneg (Nat.cast_nonneg _)] at h₁
  rw [abs_neg, abs_of_nonneg (Nat.cast_nonneg _)] at h₂
  linarith only [h₁, h₂]
/-- Sum the geometric majorant with decay rate d/2, obtaining at most 3/d. -/
private theorem geometric_exp_bound {d : ℝ} (hd : 0 < d) (h₁ : d ≤ 1) :
    (∑' n : ℕ, Real.exp (-d / 2) ^ n) ≤ 3 / d := by
  have hq : Real.exp (-d / 2) < 1 := Real.exp_lt_one_iff.mpr (by linarith)
  rw [tsum_geometric_of_lt_one (Real.exp_pos _).le hq]
  have hE : 1 + d / 2 ≤ Real.exp (d / 2) := by linarith [Real.add_one_le_exp (d / 2)]
  have hq' : Real.exp (-d / 2) ≤ (1 + d / 2)⁻¹ := by
    rw [show -d / 2 = -(d / 2) by ring, Real.exp_neg]
    exact inv_anti₀ (by positivity) hE
  calc
    _ ≤ (1 - (1 + d / 2)⁻¹)⁻¹ := by
      apply inv_anti₀ _ (sub_le_sub_left hq' 1)
      have h' : (1 + d / 2)⁻¹ < 1 := by
        simpa only [inv_one] using inv_strictAnti₀ (by norm_num : 0 < (1 : ℝ)) (by linarith : 1 < 1 + d / 2)
      linarith only [h']
    _ = (2 + d) / d := by field_simp [hd.ne']; ring
    _ ≤ 3 / d := (div_le_div_iff_of_pos_right hd).2 (by linarith)
/-- Bound the logarithm of conductor times height by a constant at height 1/d plus a linear term. -/
private theorem log_height_le_add {q : ℕ} [NeZero q] {d v : ℝ} (hd : 0 < d) (hv : 0 ≤ v) :
    Real.log ((q : ℝ) * (v + 2)) ≤ Real.log ((q : ℝ) * (d⁻¹ + 2)) + d * v := by
  have hq : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  have hprod : v + 2 ≤ (d⁻¹ + 2) * (1 + d * v) := by
    have heq : (d⁻¹ + 2) * (1 + d * v) = v + 2 + d⁻¹ + 2 * (d * v) := by
      field_simp
      ring
    rw [heq]
    linarith only [inv_pos.mpr hd, mul_nonneg hd.le hv]
  have h := Real.log_le_log (by positivity : 0 < (q : ℝ) * (v + 2))
    (mul_le_mul_of_nonneg_left hprod hq.le)
  rw [← mul_assoc, Real.log_mul (by positivity : (q : ℝ) * (d⁻¹ + 2) ≠ 0)
    (by positivity : 1 + d * v ≠ 0)] at h
  have he := Real.log_le_sub_one_of_pos (by positivity : 0 < 1 + d * v)
  linarith only [h, he]
/-- Absorb the logarithmic height weight into an exponential with half the decay rate. -/
private theorem log_height_exp_le {q : ℕ} [NeZero q] {d : ℝ} (hd : 0 < d) (k : ℕ) :
    Real.log ((q : ℝ) * ((k : ℝ) + 2)) * Real.exp (-d * k) ≤
      (Real.log ((q : ℝ) * (d⁻¹ + 2)) + 2) * Real.exp (-d / 2) ^ k := by
  let L := Real.log ((q : ℝ) * (d⁻¹ + 2))
  have hq : (1 : ℝ) ≤ q := by exact_mod_cast NeZero.pos q
  have hdk : 0 ≤ d * (k : ℝ) := by positivity
  have hL : 0 ≤ L := Real.log_nonneg
    (one_le_mul_of_one_le_of_one_le hq (by linarith only [inv_pos.mpr hd]))
  have hlog : Real.log ((q : ℝ) * ((k : ℝ) + 2)) ≤ L + d * k :=
    log_height_le_add hd (Nat.cast_nonneg k)
  have hExp : 1 + d * (k : ℝ) / 2 ≤ Real.exp (d * (k : ℝ) / 2) := by
    linarith only [Real.add_one_le_exp (d * (k : ℝ) / 2)]
  have hbound : L + d * (k : ℝ) ≤ (L + 2) * Real.exp (d * (k : ℝ) / 2) := by
    have ha := mul_le_mul_of_nonneg_left hExp (by linarith only [hL] : 0 ≤ L + 2)
    nlinarith only [ha, mul_nonneg hL hdk]
  calc
    _ ≤ ((L + 2) * Real.exp (d * (k : ℝ) / 2)) * Real.exp (-d * k) :=
      mul_le_mul_of_nonneg_right (hlog.trans hbound) (Real.exp_pos _).le
    _ = _ := by
      rw [← Real.exp_nat_mul, mul_assoc, ← Real.exp_add]
      congr 2
      ring

/-- Exponentially weighted zero sums satisfy a uniform bound in the conductor and decay parameter. -/
theorem weightedZeroOrders_summable :
    ∃ C : ℝ, 0 < C ∧ ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (d : ℝ),
      0 < d → d ≤ 1 →
      let w := fun ρ : nontrivialZeros χ =>
        (analyticOrderNatAt χ.LFunction ρ : ℝ) * Real.exp (-d * |(ρ : ℂ).im|)
      Summable w ∧ (∑' ρ, w ρ) ≤ C * (Real.log (q * (d⁻¹ + 2)) + 2) / d := by
  classical
  obtain ⟨C, hC, hcount⟩ := zeroWindow_count
  refine ⟨6 * C, by positivity, fun q _ χ d hd h₁ => ?_⟩
  let w := fun ρ : nontrivialZeros χ =>
    (analyticOrderNatAt χ.LFunction ρ : ℝ) * Real.exp (-d * |(ρ : ℂ).im|)
  change Summable w ∧ _
  let k (ρ : nontrivialZeros χ) : ℕ := ⌊|(ρ : ℂ).im|⌋₊
  let L := Real.log ((q : ℝ) * (d⁻¹ + 2))
  have hq : (1 : ℝ) ≤ q := by exact_mod_cast NeZero.pos q
  have hL : 0 ≤ L := Real.log_nonneg
    (one_le_mul_of_one_le_of_one_le hq (by linarith only [inv_pos.mpr hd]))
  have hsum (S : Finset (nontrivialZeros χ)) :
      (∑ ρ ∈ S, w ρ) ≤ (6 * C) * (L + 2) / d := by
    rw [← Finset.sum_fiberwise_of_maps_to (g := k) (t := S.image k)
      (fun ρ hρ => Finset.mem_image.mpr ⟨ρ, hρ, rfl⟩) w]
    have hfiber (j : ℕ) :
        ∑ ρ ∈ S.filter (fun ρ => k ρ = j), w ρ ≤
          (2 * C * (L + 2)) * Real.exp (-d / 2) ^ j := by
      calc
        _ ≤ ∑ ρ ∈ S.filter (fun ρ => k ρ = j),
              (analyticOrderNatAt χ.LFunction ρ : ℝ) * Real.exp (-d * (j : ℝ)) := by
          apply Finset.sum_le_sum
          intro ρ hρ
          have hk := (Finset.mem_filter.mp hρ).2
          exact mul_le_mul_of_nonneg_left
            (Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left
              (hk ▸ Nat.floor_le (abs_nonneg (ρ : ℂ).im)) (neg_nonpos.mpr hd.le))) (Nat.cast_nonneg _)
        _ ≤ (2 * C * Real.log (q * ((j : ℝ) + 2))) * Real.exp (-d * (j : ℝ)) := by
          rw [← Finset.sum_mul]
          exact mul_le_mul_of_nonneg_right (sum_zeroOrders_le_height χ j _
            (fun t => (hcount q χ t).2) (fun ρ hρ => (Finset.mem_filter.mp hρ).2)) (Real.exp_pos _).le
        _ = (2 * C) * (Real.log (q * ((j : ℝ) + 2)) * Real.exp (-d * (j : ℝ))) := by ring
        _ ≤ (2 * C) * ((L + 2) * Real.exp (-d / 2) ^ j) :=
          mul_le_mul_of_nonneg_left (log_height_exp_le (q := q) hd j) (by positivity)
        _ = _ := by ring
    have hgeom := summable_geometric_of_lt_one (Real.exp_pos (-d / 2)).le
      (Real.exp_lt_one_iff.mpr (by linarith))
    calc
      _ ≤ ∑ j ∈ S.image k, (2 * C * (L + 2)) * Real.exp (-d / 2) ^ j :=
        Finset.sum_le_sum fun j _ => hfiber j
      _ = (2 * C * (L + 2)) * ∑ j ∈ S.image k, Real.exp (-d / 2) ^ j := by rw [Finset.mul_sum]
      _ ≤ (2 * C * (L + 2)) * ∑' j : ℕ, Real.exp (-d / 2) ^ j :=
        mul_le_mul_of_nonneg_left (hgeom.sum_le_tsum _ (fun j _ => by positivity)) (by positivity)
      _ ≤ (2 * C * (L + 2)) * (3 / d) :=
        mul_le_mul_of_nonneg_left (geometric_exp_bound hd h₁) (by positivity)
      _ = _ := by ring
  have hn : 0 ≤ w := fun ρ => mul_nonneg (Nat.cast_nonneg _) (Real.exp_pos _).le
  exact ⟨summable_of_sum_le hn hsum, Real.tsum_le_of_sum_le hn hsum⟩

/-- The pole term at one is removed for a principal character. -/
def regularLogDerivative {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (z : ℂ) : ℂ :=
  logDeriv χ.LFunction z + if χ = 1 then (z - 1)⁻¹ else 0
/-- The critical-line formulation of Dirichlet GRH implies nonvanishing to the right of that line away from poles. -/
theorem dirichletRightHalfNonvanishing (hGRH : DirichletLZerosOnLine) :
    DirichletLNonvanishingRightOfHalf := by
  intro q hq χ z hz hpole
  by_cases hstrip : z.re < 1
  · intro hzero
    have hre := hGRH q χ z (by linarith) hstrip hzero
    linarith
  · exact χ.LFunction_ne_zero_of_one_le_re hpole (le_of_not_gt hstrip)
/-- Under GRH the pole-removed L-function has no zeros in Re s > 1/2. -/
private theorem entireDirichletL_ne_zero_right (hGRH : DirichletLZerosOnLine)
    {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) {z : ℂ} (hz : 1 / 2 < z.re) :
    entireDirichletL χ z ≠ 0 := by
  by_cases hχ : χ = 1
  · by_cases hz₁ : z = 1
    · rw [hz₁, entireDirichletL, ite_eq_left hχ]
      exact DirichletCharacter.LFunctionTrivChar₁_apply_one_ne_zero q
    · rw [entireDirichletL_apply_of_ne_one χ hz₁, ite_eq_left hχ]
      exact mul_ne_zero (sub_ne_zero.mpr hz₁) (dirichletRightHalfNonvanishing hGRH q χ z hz (.inr hz₁))
  · rw [entireDirichletL, ite_eq_right hχ]
    exact dirichletRightHalfNonvanishing hGRH q χ z hz (.inl hχ)
/-- Identify the logarithmic derivative of the pole-removed function with the regularized logarithmic derivative. -/
private theorem entireDirichletL_logDeriv_eq {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    {z : ℂ} (hL : χ.LFunction z ≠ 0) (hz : χ ≠ 1 ∨ z ≠ 1) :
    logDeriv (entireDirichletL χ) z = regularLogDerivative χ z := by
  by_cases hχ : χ = 1
  · have hz₁ := hz.resolve_left (not_ne_iff.mpr hχ)
    subst χ
    rw [entireDirichletL, ite_eq_left rfl, logDeriv_apply,
      DirichletCharacter.deriv_LFunctionTrivChar₁_apply_of_ne_one _ hz₁]
    unfold DirichletCharacter.LFunctionTrivChar₁ regularLogDerivative
    rw [Function.update_of_ne hz₁, ite_eq_left rfl, logDeriv_apply]
    field_simp [sub_ne_zero.mpr hz₁, hL]
  · simp [entireDirichletL, regularLogDerivative, hχ]
/-- Choose a logarithm on a zero-free disk normalized to vanish at the origin. -/
private theorem exists_normalizedLog_zeroFreeDisk {f : ℂ → ℂ} {R : ℝ} (hR : 0 < R)
    (hf : DifferentiableOn ℂ f (Metric.ball 0 R)) (hnz : ∀ w ∈ Metric.ball (0 : ℂ) R, f w ≠ 0) :
    ∃ g : ℂ → ℂ, g 0 = 0 ∧
      (∀ w ∈ Metric.ball (0 : ℂ) R, HasDerivAt g (logDeriv f w) w) ∧
      ∀ w ∈ Metric.ball (0 : ℂ) R, f w = f 0 * Complex.exp (g w) := by
  have h0 := Metric.mem_ball_self (x := (0 : ℂ)) hR
  have hl : DifferentiableOn ℂ (logDeriv f) (Metric.ball 0 R) :=
    (hf.deriv Metric.isOpen_ball).div hf hnz
  obtain ⟨g, hg₀, hg⟩ := hl.isExactOn_ball.with_val_at 0 0
  have hD (w : ℂ) (hw : w ∈ Metric.ball (0 : ℂ) R) :
      HasDerivAt (fun x => f x * Complex.exp (-g x)) 0 w := by
    have h := ((hf.differentiableAt (Metric.isOpen_ball.mem_nhds hw)).hasDerivAt.mul
      (hg w hw).neg.cexp)
    apply h.congr_deriv
    rw [logDeriv_apply]
    field_simp [hnz w hw]
    ring
  refine ⟨g, hg₀, hg, ?_⟩
  intro w hw
  have h := Metric.isOpen_ball.is_const_of_deriv_eq_zero (convex_ball _ _).isPreconnected
    (fun v hv => (hD v hv).differentiableAt.differentiableWithinAt)
    (fun v hv => (hD v hv).deriv) hw h0
  have he : f w * Complex.exp (-g w) = f 0 := h.trans (by simp [hg₀])
  calc
    f w = (f w * Complex.exp (-g w)) * Complex.exp (g w) := by
      rw [mul_assoc, ← Complex.exp_add, neg_add_cancel, Complex.exp_zero, mul_one]
    _ = _ := congrArg (· * Complex.exp (g w)) he

/-- Cauchy's estimate applied to an analytic logarithm on a zero-free disk. -/
private theorem norm_logDeriv_of_zeroFree_ball {f : ℂ → ℂ} {R u M : ℝ} {z : ℂ}
    (hu : 0 < u) (hz : ‖z‖ + u ≤ R) (hf : DifferentiableOn ℂ f (Metric.ball 0 R))
    (hnz : ∀ w ∈ Metric.ball (0 : ℂ) R, f w ≠ 0)
    (hM : ∀ w ∈ Metric.ball (0 : ℂ) R, ‖f w‖ ≤ M) :
    ‖logDeriv f z‖ ≤ 8 * R * (1 + Real.log (M / ‖f 0‖)) / u ^ 2 := by
  have hR : 0 < R := by linarith [norm_nonneg z]
  have h0 := Metric.mem_ball_self (x := (0 : ℂ)) hR
  have hf₀ : 0 < ‖f 0‖ := norm_pos_iff.mpr (hnz 0 h0)
  have hM₀ : 0 < M := hf₀.trans_le (hM 0 h0)
  have hr : 0 < M / ‖f 0‖ := div_pos hM₀ hf₀
  let L := 1 + Real.log (M / ‖f 0‖)
  have hL : 0 < L := by
    have h := Real.log_nonneg ((le_div_iff₀ hf₀).mpr (by simpa using hM 0 h0))
    dsimp [L]
    linarith
  obtain ⟨g, hg₀, hg, hExp⟩ := exists_normalizedLog_zeroFreeDisk hR hf hnz
  have hRe : Set.MapsTo g (Metric.ball 0 R) {w : ℂ | w.re ≤ L} := by
    intro w hw
    have hnorm := hM w hw
    rw [hExp w hw, norm_mul, Complex.norm_exp] at hnorm
    have hlog : (g w).re ≤ Real.log (M / ‖f 0‖) := by
      apply Real.exp_le_exp.mp
      rw [Real.exp_log hr]
      exact (le_div_iff₀ hf₀).mpr (by simpa only [mul_comm] using hnorm)
    change (g w).re ≤ L
    dsimp [L]
    linarith
  have hgD : DifferentiableOn ℂ g (Metric.ball 0 R) :=
    fun w hw => (hg w hw).differentiableAt.differentiableWithinAt
  have hs (w : ℂ) (hw : w ∈ Metric.closedBall z (u / 2)) : ‖w‖ ≤ R - u / 2 := by
    have hw' := Metric.mem_closedBall.mp hw
    rw [dist_eq_norm] at hw'
    have h := norm_add_le (w - z) z
    rw [sub_add_cancel] at h
    linarith
  have hs' : Metric.closedBall z (u / 2) ⊆ Metric.ball 0 R :=
    fun w hw => by
      rw [Metric.mem_ball, dist_zero_right]
      linarith [hs w hw]
  have hB (w : ℂ) (hw : w ∈ Metric.sphere z (u / 2)) : ‖g w‖ ≤ 4 * R * L / u := by
    have hw' := Metric.sphere_subset_closedBall hw
    have h := Complex.borelCaratheodory_zero hL hgD hRe hR (hs' hw') hg₀
    refine h.trans ?_
    have hpos : 0 < R - ‖w‖ := by linarith [hs w hw']
    calc
      _ ≤ 2 * L * R / (u / 2) := div_le_div₀ (by positivity)
        (mul_le_mul_of_nonneg_left (by linarith [hs w hw']) (by positivity))
        (by positivity) (by linarith [hs w hw'])
      _ = _ := by field_simp; ring
  have hd := Complex.norm_deriv_le_of_forall_mem_sphere_norm_le (by positivity : 0 < u / 2)
    (hgD.diffContOnCl_ball hs') hB
  have hz' : z ∈ Metric.ball (0 : ℂ) R := by
    rw [Metric.mem_ball, dist_zero_right]
    linarith
  rw [(hg z hz').deriv] at hd
  exact hd.trans_eq (by dsimp [L]; field_simp; ring)
/-- Under GRH the regularized logarithmic derivative is bounded by a squared logarithm on a fixed right strip. -/
theorem logDerivative_rightStrip (hGRH : DirichletLZerosOnLine)
    (η : ℝ) (hη : 0 < η) :
    ∃ C : ℝ, 0 < C ∧ ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (z : ℂ),
      1 / 2 + η ≤ z.re → z.re ≤ 2 → (χ ≠ 1 ∨ z ≠ 1) →
      ‖regularLogDerivative χ z‖ ≤ C * Real.log (q * (|z.im| + 2)) ^ 2 := by
  obtain ⟨A, hA, hgrowth⟩ := norm_entireDirichletL_on_ball
  let B := Real.log (2 * A) / Real.log 2 + 7
  have h₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hB : 0 ≤ B := add_nonneg (div_nonneg (Real.log_nonneg (by linarith)) h₂.le) (by norm_num)
  let u := min η 1
  have hu : 0 < u := lt_min hη one_pos
  refine ⟨12 / u ^ 2 * ((1 / Real.log 2 + B) / Real.log 2), by positivity, ?_⟩
  intro q _ χ z hz₁ hz₂ hpole
  let c : ℂ := 2 + (z.im : ℂ) * Complex.I
  let Q := (q : ℝ) * (|z.im| + 2)
  let M := A * Q ^ (7 : ℕ)
  let f : ℂ → ℂ := fun w => entireDirichletL χ (c + w)
  have hQ : 2 ≤ Q := by
    have hq : (1 : ℝ) ≤ q := by exact_mod_cast NeZero.pos q
    exact (by linarith [abs_nonneg z.im] : 2 ≤ |z.im| + 2).trans
      (le_mul_of_one_le_left (by positivity) hq)
  have hcz : z - c = ((z.re - 2 : ℝ) : ℂ) := by
    apply Complex.ext <;> simp [c, Complex.sub_re, Complex.sub_im]
  have hzball : ‖z - c‖ + u ≤ 3 / 2 := by
    rw [hcz, Complex.norm_real, Real.norm_eq_abs, abs_of_nonpos (sub_nonpos.mpr hz₂)]
    linarith [min_le_left η (1 : ℝ)]
  have hfd : Differentiable ℂ f := (differentiable_entireDirichletL χ).comp
    (differentiable_id.const_add c)
  have hf₀ : (1 / 2 : ℝ) ≤ ‖f 0‖ := by
    simpa [f, c] using entireDirichletL_center_lower χ z.im
  have hnz (w : ℂ) (hw : w ∈ Metric.ball (0 : ℂ) (3 / 2)) : f w ≠ 0 := by
    apply entireDirichletL_ne_zero_right hGRH
    rw [Metric.mem_ball, dist_zero_right] at hw
    have hw' := (Complex.abs_re_le_norm w).trans_lt hw
    have hre : (c + w).re = 2 + w.re := by simp [c, Complex.add_re]
    rw [hre]
    linarith [neg_le_abs w.re]
  have hM (w : ℂ) (hw : w ∈ Metric.ball (0 : ℂ) (3 / 2)) : ‖f w‖ ≤ M := by
    apply hgrowth q χ z.im
    rw [Metric.mem_closedBall, dist_eq_norm, add_sub_cancel_left]
    rw [Metric.mem_ball, dist_zero_right] at hw
    exact hw.le.trans (by norm_num)
  have H := norm_logDeriv_of_zeroFree_ball (M := M) hu hzball hfd.differentiableOn hnz hM
  have hshift : logDeriv f (z - c) = logDeriv (entireDirichletL χ) z := by
    have h := logDeriv_fun_comp (f := entireDirichletL χ) (g := fun w : ℂ => c + w)
      (x := z - c) (differentiable_entireDirichletL χ _) (by fun_prop)
    have hadd : c + (z - c) = z := by ring
    have hd : deriv (fun w : ℂ => c + w) (z - c) = 1 :=
      ((hasDerivAt_id (z - c)).const_add c).deriv
    simpa only [f, hadd, hd, mul_one] using h
  rw [hshift, entireDirichletL_logDeriv_eq χ (dirichletRightHalfNonvanishing hGRH q χ z
    (by linarith) hpole) hpole] at H
  have hlog := log_polynomial_bound hA hQ hf₀
  have hlQ := Real.log_le_log (by norm_num : (0 : ℝ) < 2) hQ
  have hl₁ : 1 ≤ (1 / Real.log 2) * Real.log Q := by
    rw [one_div, inv_mul_eq_div, le_div_iff₀ h₂, one_mul]
    exact hlQ
  have hl₂ : Real.log Q ≤ Real.log Q ^ 2 / Real.log 2 := by
    apply (le_div_iff₀ h₂).mpr
    simpa only [pow_two] using mul_le_mul_of_nonneg_left hlQ (h₂.le.trans hlQ)
  calc
    _ ≤ 12 / u ^ 2 * (1 + Real.log (M / ‖f 0‖)) := H.trans_eq (by ring)
    _ ≤ 12 / u ^ 2 * ((1 / Real.log 2 + B) * Real.log Q) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      rw [add_mul]
      exact add_le_add hl₁ hlog
    _ ≤ 12 / u ^ 2 * ((1 / Real.log 2 + B) * (Real.log Q ^ 2 / Real.log 2)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hl₂ (by positivity)) (by positivity)
    _ = _ := by unfold Q; ring
/-- A point with positive real part avoids all gamma poles. -/
private theorem gamma_regular_of_re_pos {z : ℂ} (hz : 0 < z.re) (n : ℕ) :
    z ≠ -(n : ℂ) := by
  intro hh
  have he := congrArg Complex.re hh
  simp only [Complex.neg_re, Complex.natCast_re] at he
  linarith [Nat.cast_nonneg (α := ℝ) n]
/-- Give an exponential lower bound for gamma on Re s = 1/2. -/
private theorem gamma_half_lower {z : ℂ} (hz : z.re = 1 / 2) :
    Real.exp (-Real.pi * |z.im| / 2) ≤ ‖Complex.Gamma z‖ := by
  have hconj : 1 - z = (starRingEnd ℂ) z := by
    apply Complex.ext <;> norm_num [hz]
  have hsplit : z = ((1 / 2 : ℝ) : ℂ) + (z.im : ℂ) * Complex.I := by
    apply Complex.ext <;> simp [hz]
  have hsin : Complex.sin ((Real.pi : ℂ) * z) = (Real.cosh (Real.pi * z.im) : ℂ) := by
    have harg : (Real.pi : ℂ) * z = ((Real.pi * z.im : ℝ) : ℂ) * Complex.I + (Real.pi : ℂ) / 2 := by
      conv_lhs => rw [hsplit]
      push_cast
      ring
    rw [harg, Complex.sin_add_pi_div_two, Complex.cos_mul_I, ← Complex.ofReal_cosh]
  have h := Complex.Gamma_mul_Gamma_one_sub z
  rw [hconj, Complex.Gamma_conj, hsin, Complex.mul_conj', ← Complex.ofReal_div, ← Complex.ofReal_pow,
    Complex.ofReal_inj] at h
  have hcosh : Real.cosh (Real.pi * z.im) ≤ Real.exp (Real.pi * |z.im|) := by
    rw [show Real.cosh (Real.pi * z.im) = Real.cosh (Real.pi * |z.im|) by
      rcases le_or_gt 0 z.im with hy | hy
      · rw [abs_of_nonneg hy]
      · rw [abs_of_neg hy, mul_neg, Real.cosh_neg],
      Real.cosh_eq]
    have hl : Real.exp (-(Real.pi * |z.im|)) ≤ Real.exp (Real.pi * |z.im|) :=
      Real.exp_le_exp.mpr (by
        have hp := mul_nonneg Real.pi_pos.le (abs_nonneg z.im)
        linarith only [hp])
    linarith only [hl]
  apply (sq_le_sq₀ (Real.exp_pos _).le (norm_nonneg _)).mp
  calc
    Real.exp (-Real.pi * |z.im| / 2) ^ 2 = (Real.exp (Real.pi * |z.im|))⁻¹ := by
      rw [← Real.exp_nat_mul, show ((2 : ℕ) : ℝ) * (-Real.pi * |z.im| / 2) = -(Real.pi * |z.im|) by
        push_cast; ring, Real.exp_neg]
    _ ≤ (Real.cosh (Real.pi * z.im))⁻¹ :=
      (inv_le_inv₀ (Real.exp_pos _) (Real.cosh_pos _)).mpr hcosh
    _ ≤ Real.pi / Real.cosh (Real.pi * z.im) := by
      rw [← one_div]
      exact div_le_div_of_nonneg_right (by linarith [Real.pi_gt_three]) (Real.cosh_pos _).le
    _ = _ := h.symm
/-- Give an exponential lower bound for gamma on Re s = 3/2. -/
private theorem gamma_threeHalves_lower (t : ℝ) :
    (1 / 2 : ℝ) * Real.exp (-Real.pi * |t| / 2) ≤
      ‖Complex.Gamma ((3 / 2 : ℂ) + (t : ℂ) * Complex.I)‖ := by
  let z : ℂ := (1 / 2 : ℂ) + (t : ℂ) * Complex.I
  have hre : z.re = 1 / 2 := by simp [z]
  have him : z.im = t := by simp [z]
  have hne : z ≠ 0 := by
    intro he
    rw [he] at hre
    norm_num at hre
  have he : (3 / 2 : ℂ) + (t : ℂ) * Complex.I = z + 1 := by dsimp [z]; ring
  have hz : (1 / 2 : ℝ) ≤ ‖z‖ := by simpa only [hre] using Complex.re_le_norm z
  have ht := gamma_half_lower hre
  rw [him] at ht
  rw [he, Complex.Gamma_add_one z hne, norm_mul]
  exact mul_le_mul hz ht (Real.exp_pos _).le (norm_nonneg _)
/-- Bound gamma uniformly on a disk about 3/2+it at large absolute height. -/
private theorem gamma_on_largeDisk :
    ∃ A : ℝ, 1 ≤ A ∧ ∀ (t : ℝ), 3 ≤ |t| → ∀ (w : ℂ), ‖w‖ < 5 / 4 →
      ‖Complex.Gamma ((3 / 2 : ℂ) + (t : ℂ) * Complex.I + w)‖ ≤
        A * (|t| + 2) ^ (7 : ℕ) * Real.exp (-Real.pi * |t| / 2) := by
  obtain ⟨C, hC, hΓ⟩ := gamma_verticalStrip_bound (1 / 4) (11 / 4)
  let A := 1 + 8 * C * Real.exp (Real.pi * (5 / 4) / 2)
  refine ⟨A, by dsimp [A]; apply le_add_of_nonneg_right; positivity, ?_⟩
  intro t ht w hw
  let z := (3 / 2 : ℂ) + (t : ℂ) * Complex.I + w
  have hr : z.re = 3 / 2 + w.re := by simp [z]
  have hi : z.im = t + w.im := by simp [z]
  have hrAbs := (Complex.abs_re_le_norm w).trans hw.le
  have hiAbs := (Complex.abs_im_le_norm w).trans hw.le
  have hZ : z.re ∈ Set.Icc (1 / 4 : ℝ) (11 / 4) := by
    rw [hr, Set.mem_Icc]
    obtain ⟨lo, hi⟩ := abs_le.mp hrAbs
    exact ⟨by linarith only [lo], by linarith only [hi]⟩
  have hlow : |t| ≤ |z.im| + 5 / 4 := by
    have he := abs_add_le z.im (-w.im)
    have ht' : z.im + -w.im = t := by rw [hi]; ring
    rw [ht', abs_neg] at he
    linarith only [he, hiAbs]
  have hu : 1 + |z.im| ≤ 2 * (|t| + 2) := by
    rw [hi]
    linarith only [abs_add_le t w.im, hiAbs, abs_nonneg t]
  have hpow : (1 + |z.im|) ^ (z.re - 1 / 2) ≤ (2 * (|t| + 2)) ^ (3 : ℕ) := by
    have h₁ : 1 ≤ 1 + |z.im| := by linarith only [abs_nonneg z.im]
    rw [← Real.rpow_natCast]
    have h₃ : z.re - 1 / 2 ≤ (3 : ℕ) := by push_cast; linarith only [hZ.2]
    exact (Real.rpow_le_rpow_of_exponent_le h₁ h₃).trans
      (Real.rpow_le_rpow (by positivity) hu (Nat.cast_nonneg _))
  have hExp : Real.exp (-Real.pi * |z.im| / 2) ≤
      Real.exp (Real.pi * (5 / 4) / 2) * Real.exp (-Real.pi * |t| / 2) := by
    rw [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    have h := mul_le_mul_of_nonneg_left hlow (by positivity : 0 ≤ Real.pi / 2)
    linarith only [h]
  have hpow' : (|t| + 2) ^ (3 : ℕ) ≤ (|t| + 2) ^ (7 : ℕ) :=
    pow_le_pow_right₀ (by linarith only [abs_nonneg t]) (by decide)
  change ‖Complex.Gamma z‖ ≤ _
  calc
    _ ≤ C * (1 + |z.im|) ^ (z.re - 1 / 2) * Real.exp (-Real.pi * |z.im| / 2) :=
      hΓ z hZ (by linarith only [ht, hlow])
    _ ≤ C * (2 * (|t| + 2)) ^ (3 : ℕ) *
        (Real.exp (Real.pi * (5 / 4) / 2) * Real.exp (-Real.pi * |t| / 2)) :=
      mul_le_mul (mul_le_mul_of_nonneg_left hpow hC.le) hExp (Real.exp_pos _).le (by positivity)
    _ = (8 * C * Real.exp (Real.pi * (5 / 4) / 2)) * (|t| + 2) ^ (3 : ℕ) *
        Real.exp (-Real.pi * |t| / 2) := by ring
    _ ≤ A * (|t| + 2) ^ (7 : ℕ) * Real.exp (-Real.pi * |t| / 2) := by
      apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
      exact mul_le_mul (by dsimp only [A]; linarith)
        hpow' (by positivity) (by dsimp [A]; positivity)
/-- The digamma function grows at most like a squared logarithm on the specified positive strip. -/
private theorem digamma_fixedStrip :
    ∃ C : ℝ, 0 < C ∧ ∀ (z : ℂ), z.re ∈ Set.Icc (3 / 8 : ℝ) (3 / 2) →
      ‖Complex.digamma z‖ ≤ C * Real.log (|z.im| + 2) ^ 2 := by
  obtain ⟨A, hA, hgrowth⟩ := gamma_on_largeDisk
  let P := {w : ℂ | 0 < w.re}
  have hOpen : IsOpen P := isOpen_lt continuous_const Complex.continuous_re
  have hDiff : DifferentiableOn ℂ Complex.Gamma P := fun w hw =>
    (Complex.differentiableAt_Gamma _ (gamma_regular_of_re_pos hw)).differentiableWithinAt
  have hcont : ContinuousOn Complex.digamma P := by
    change ContinuousOn (deriv Complex.Gamma / Complex.Gamma) P
    exact (hDiff.deriv hOpen).continuousOn.div hDiff.continuousOn
      (fun w hw => Complex.Gamma_ne_zero (gamma_regular_of_re_pos hw))
  let K := {w : ℂ | (3 / 8 : ℝ) ≤ w.re} ∩ Metric.closedBall (0 : ℂ) 5
  have hK : IsCompact K := (isCompact_closedBall _ _).inter_left
    (isClosed_le continuous_const Complex.continuous_re)
  have hKP : K ⊆ P := fun _ hw => (by norm_num : (0 : ℝ) < 3 / 8).trans_le hw.1
  obtain ⟨B, hB⟩ := hK.exists_bound_of_continuousOn (hcont.mono hKP)
  let D := Real.log (2 * A) / Real.log 2 + 7
  let G := (8 * (5 / 4) / (1 / 8) ^ 2 : ℝ) * ((1 / Real.log 2 + D) / Real.log 2)
  have h₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hD : 0 ≤ D := add_nonneg (div_nonneg (Real.log_nonneg (by linarith only [hA])) h₂.le) (by norm_num)
  refine ⟨max 1 B / Real.log 2 ^ 2 + G, by dsimp [G]; positivity, ?_⟩
  intro z hz
  let T := |z.im| + 2
  have hT : 2 ≤ T := by dsimp only [T]; linarith only [abs_nonneg z.im]
  have htlog := Real.log_le_log (by norm_num : (0 : ℝ) < 2) hT
  by_cases ht : 3 ≤ |z.im|
  · let c : ℂ := (3 / 2 : ℂ) + (z.im : ℂ) * Complex.I
    let f : ℂ → ℂ := fun w => Complex.Gamma (c + w)
    let E := Real.exp (-Real.pi * |z.im| / 2)
    let M := A * T ^ (7 : ℕ) * E
    have hE : 0 < E := Real.exp_pos _
    have hcenter : (1 / 2 : ℝ) * E ≤ ‖f 0‖ := by
      simpa only [f, add_zero, c, E] using gamma_threeHalves_lower z.im
    have hcz : z - c = ((z.re - 3 / 2 : ℝ) : ℂ) := by
      apply Complex.ext <;> simp [c, Complex.sub_re, Complex.sub_im]
    have hzball : ‖z - c‖ + 1 / 8 ≤ (5 / 4 : ℝ) := by
      rw [hcz, Complex.norm_real, Real.norm_eq_abs, abs_of_nonpos (sub_nonpos.mpr hz.2)]
      linarith only [hz.1]
    have hpos (w : ℂ) (hw : w ∈ Metric.ball (0 : ℂ) (5 / 4)) : 0 < (c + w).re := by
      rw [Metric.mem_ball, dist_zero_right] at hw
      have h := (Complex.abs_re_le_norm w).trans_lt hw
      have he : (c + w).re = 3 / 2 + w.re := by simp [c]
      rw [he]
      linarith only [h, neg_le_abs w.re]
    have hderiv : DifferentiableOn ℂ f (Metric.ball (0 : ℂ) (5 / 4)) := fun w hw =>
      ((Complex.differentiableAt_Gamma _ (gamma_regular_of_re_pos (hpos w hw))).comp _
        (differentiableAt_id.const_add c)).differentiableWithinAt
    have H := norm_logDeriv_of_zeroFree_ball (M := M) (by norm_num : (0 : ℝ) < 1 / 8)
      hzball hderiv (fun w hw => Complex.Gamma_ne_zero (gamma_regular_of_re_pos (hpos w hw)))
      (fun w hw => hgrowth z.im ht w (by simpa only [Metric.mem_ball, dist_zero_right] using hw))
    have hshift : logDeriv f (z - c) = Complex.digamma z := by
      have hadd : c + (z - c) = z := by ring
      have hd : deriv (fun w : ℂ => c + w) (z - c) = 1 :=
        ((hasDerivAt_id (z - c)).const_add c).deriv
      have hcpos : 0 < (c + (z - c)).re := by rw [hadd]; linarith only [hz.1]
      simpa only [f, Complex.digamma_def, hadd, hd, mul_one] using
        logDeriv_fun_comp (f := Complex.Gamma) (g := fun w : ℂ => c + w)
          (x := z - c) (Complex.differentiableAt_Gamma _ (gamma_regular_of_re_pos hcpos)) (by fun_prop)
    rw [hshift] at H
    have hlog : Real.log (M / ‖f 0‖) ≤ D * Real.log T := by
      have he : M / ‖f 0‖ = A * T ^ (7 : ℕ) / (‖f 0‖ / E) := by
        dsimp only [M]
        rw [div_div_eq_mul_div]
      rw [he]
      exact log_polynomial_bound hA hT ((le_div_iff₀ hE).mpr hcenter)
    have hlo : 1 ≤ (1 / Real.log 2) * Real.log T := by
      rw [one_div, inv_mul_eq_div, le_div_iff₀ h₂, one_mul]
      exact htlog
    have hlsq : Real.log T ≤ Real.log T ^ 2 / Real.log 2 := by
      apply (le_div_iff₀ h₂).mpr
      simpa only [pow_two] using mul_le_mul_of_nonneg_left htlog (h₂.le.trans htlog)
    calc
      _ ≤ (8 * (5 / 4) / (1 / 8) ^ 2 : ℝ) * (1 + Real.log (M / ‖f 0‖)) :=
        H.trans_eq (by ring)
      _ ≤ (8 * (5 / 4) / (1 / 8) ^ 2 : ℝ) * ((1 / Real.log 2 + D) * Real.log T) := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        rw [add_mul]
        exact add_le_add hlo hlog
      _ ≤ (8 * (5 / 4) / (1 / 8) ^ 2 : ℝ) * ((1 / Real.log 2 + D) * (Real.log T ^ 2 / Real.log 2)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hlsq (by positivity)) (by positivity)
      _ = G * Real.log T ^ 2 := by dsimp [G]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_add_of_nonneg_left (by positivity)) (sq_nonneg _)
  · have hmem : z ∈ K := by
      refine ⟨hz.1, Metric.mem_closedBall.mpr ?_⟩
      rw [dist_zero_right]
      refine (Complex.norm_le_abs_re_add_abs_im _).trans ?_
      rw [abs_of_nonneg (by linarith only [hz.1] : 0 ≤ z.re)]
      linarith only [hz.2, le_of_lt (lt_of_not_ge ht : |z.im| < 3)]
    have hBs : B ≤ max 1 B := le_max_right _ _
    have hlogs : Real.log 2 ^ 2 ≤ Real.log T ^ 2 := pow_le_pow_left₀ h₂.le htlog 2
    calc
      _ ≤ B := hB z hmem
      _ ≤ max 1 B := hBs
      _ = (max 1 B / Real.log 2 ^ 2) * Real.log 2 ^ 2 := by
        rw [div_mul_cancel₀ _ (pow_ne_zero _ h₂.ne')]
      _ ≤ _ := mul_le_mul (le_add_of_nonneg_right (by dsimp [G]; positivity)) hlogs
        (sq_nonneg _) (by positivity)

/-- Compute the logarithmic derivative of a fixed nonzero base raised to a variable exponent. -/
private theorem logDeriv_fixedBase_cpow {u z d : ℂ} {f : ℂ → ℂ}
    (hu : u ≠ 0) (h : HasDerivAt f d z) :
    logDeriv (fun w => u ^ f w) z = Complex.log u * d := by
  have hn : u ^ f z ≠ 0 := Complex.cpow_ne_zero_iff.mpr (.inl hu)
  rw [logDeriv_apply, (h.const_cpow (c := u) (.inl hu)).deriv]
  change u ^ f z * Complex.log u * d / u ^ f z = _
  rw [mul_assoc, mul_comm (u ^ f z), mul_div_cancel_right₀ _ hn]
/-- Express the logarithmic derivative of the real gamma factor in terms of digamma. -/
private theorem gammaR_logDeriv_eq {z : ℂ} (hz : 0 < z.re) :
    DifferentiableAt ℂ Complex.Gammaℝ z ∧
      logDeriv Complex.Gammaℝ z =
        Complex.log (Real.pi : ℂ) * (-1 / 2 : ℂ) + (1 / 2 : ℂ) * Complex.digamma (z / 2) := by
  have hp : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_pos.ne'
  have hw : 0 < (z / 2).re := by rw [Complex.div_ofNat_re]; exact div_pos hz two_pos
  have ha : HasDerivAt (fun w : ℂ => -w / 2) (-1 / 2 : ℂ) z :=
    ((hasDerivAt_id' z).neg.div_const 2)
  have hb : HasDerivAt (fun w : ℂ => w / 2) (1 / 2 : ℂ) z :=
    (hasDerivAt_id' z).div_const 2
  have hpow := (ha.const_cpow (c := (Real.pi : ℂ)) (.inl hp)).differentiableAt
  have hΓ := (Complex.differentiableAt_Gamma _ (gamma_regular_of_re_pos hw)).comp z hb.differentiableAt
  refine ⟨hpow.mul hΓ, ?_⟩
  rw [show Complex.Gammaℝ = (fun w : ℂ => (Real.pi : ℂ) ^ (-w / 2) * Complex.Gamma (w / 2))
    from funext Complex.Gammaℝ_def]
  rw [logDeriv_fun_mul (f := fun w : ℂ => (Real.pi : ℂ) ^ (-w / 2))
    (g := fun w : ℂ => Complex.Gamma (w / 2)) z (Complex.cpow_ne_zero_iff.mpr (.inl hp))
    (Complex.Gamma_ne_zero_of_re_pos hw) hpow hΓ,
    logDeriv_fixedBase_cpow hp ha, hb.logDeriv_Gamma (gamma_regular_of_re_pos hw)]
/-- Bound the logarithmic derivative of the real gamma factor, including its behavior near zero. -/
private theorem gammaR_logDeriv_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ (z : ℂ), 0 < z.re → z.re ≤ 2 →
      ‖logDeriv Complex.Gammaℝ z‖ ≤ C * Real.log (|z.im| + 2) ^ 2 + ‖z‖⁻¹ := by
  obtain ⟨C, hC, h⟩ := digamma_fixedStrip
  have h₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
  let B := ‖Complex.log (Real.pi : ℂ)‖ / 2
  refine ⟨C / 2 + B / Real.log 2 ^ 2, by dsimp [B]; positivity, ?_⟩
  intro z hlo hhi
  let w := z / (2 : ℂ)
  let T := |z.im| + 2
  have hw : w.re = z.re / 2 := Complex.div_ofNat_re z 2
  have hi : |w.im| ≤ |z.im| := by
    rw [show w.im = z.im / 2 from Complex.div_ofNat_im z 2, abs_div, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
    linarith only [abs_nonneg z.im]
  have hw₀ : 0 < w.re := by rw [hw]; exact div_pos hlo two_pos
  have hw₁ : w.re ≤ 1 := by rw [hw]; linarith only [hhi]
  have hlog (u : ℝ) (hu : |u| ≤ |z.im|) : Real.log (|u| + 2) ^ 2 ≤ Real.log T ^ 2 := by
    have h2u : (2 : ℝ) ≤ |u| + 2 := by linarith only [abs_nonneg u]
    have h₁ : (1 : ℝ) ≤ |u| + 2 := by linarith only [h2u]
    exact pow_le_pow_left₀ (Real.log_nonneg h₁)
      (Real.log_le_log (by linarith only [h2u]) (by dsimp only [T]; linarith only [hu])) 2
  have hD : ‖Complex.digamma w‖ ≤ C * Real.log T ^ 2 + 2 * ‖z‖⁻¹ := by
    by_cases hlow : (3 / 8 : ℝ) ≤ w.re
    · exact (h w ⟨hlow, by linarith only [hw₁]⟩).trans
        ((mul_le_mul_of_nonneg_left (hlog _ hi) hC.le).trans
          (le_add_of_nonneg_right (by positivity)))
    · have hrew : Complex.digamma w = Complex.digamma (w + 1) - w⁻¹ :=
        eq_sub_of_add_eq (Complex.digamma_apply_add_one w (gamma_regular_of_re_pos hw₀)).symm
      have hw' : (w + 1).re ∈ Set.Icc (3 / 8 : ℝ) (3 / 2) := by
        simp only [Complex.add_re, Complex.one_re, Set.mem_Icc]
        exact ⟨by linarith only [hw₀], by linarith only [lt_of_not_ge hlow]⟩
      have hi' : |(w + 1).im| ≤ |z.im| := by simpa only [Complex.add_im, Complex.one_im, add_zero] using hi
      have hinv : ‖w⁻¹‖ = 2 * ‖z‖⁻¹ := by
        change ‖(z / (2 : ℂ))⁻¹‖ = _
        rw [norm_inv, norm_div, Complex.norm_ofNat, inv_div, div_eq_mul_inv]
      rw [hrew]
      exact (norm_sub_le _ _).trans (add_le_add
        ((h _ hw').trans (mul_le_mul_of_nonneg_left (hlog _ hi') hC.le)) hinv.le)
  have hB : B ≤ (B / Real.log 2 ^ 2) * Real.log T ^ 2 := by
    have ht : 2 ≤ T := by dsimp [T]; linarith only [abs_nonneg z.im]
    have hs := pow_le_pow_left₀ h₂.le (Real.log_le_log (by norm_num : (0 : ℝ) < 2) ht) 2
    calc
      B = (B / Real.log 2 ^ 2) * Real.log 2 ^ 2 := by field_simp [h₂.ne']
      _ ≤ _ := mul_le_mul_of_nonneg_left hs (by dsimp [B]; positivity)
  have hhalf : ‖(1 / 2 : ℂ)‖ = 1 / 2 := by norm_num [norm_div]
  have hneg : ‖(-1 / 2 : ℂ)‖ = 1 / 2 := by norm_num [norm_div]
  rw [(gammaR_logDeriv_eq hlo).2]
  calc
    _ ≤ B + (1 / 2 : ℝ) * ‖Complex.digamma w‖ := by
      refine (norm_add_le _ _).trans_eq ?_
      rw [norm_mul, norm_mul, hneg, hhalf]
      dsimp only [B, w]
      ring
    _ ≤ (B / Real.log 2 ^ 2) * Real.log T ^ 2 + (1 / 2 : ℝ) * (C * Real.log T ^ 2 + 2 * ‖z‖⁻¹) :=
      add_le_add hB (mul_le_mul_of_nonneg_left hD (by norm_num))
    _ = _ := by ring
/-- A character's gamma factor is differentiable and nonzero in the right half-plane. -/
private theorem gammaFactor_regular {q : ℕ} (χ : DirichletCharacter ℂ q) {z : ℂ}
    (hz : 0 < z.re) : χ.gammaFactor z ≠ 0 ∧ DifferentiableAt ℂ χ.gammaFactor z := by
  rcases χ.even_or_odd with he | ho
  · rw [show χ.gammaFactor = Complex.Gammaℝ from funext he.gammaFactor_def]
    exact ⟨Complex.Gammaℝ_ne_zero_of_re_pos hz, (gammaR_logDeriv_eq hz).1⟩
  · rw [show χ.gammaFactor = fun w => Complex.Gammaℝ (w + 1) from funext ho.gammaFactor_def]
    have hz' : 0 < (z + 1).re := by simp only [Complex.add_re, Complex.one_re]; linarith only [hz]
    refine ⟨Complex.Gammaℝ_ne_zero_of_re_pos hz', ?_⟩
    change DifferentiableAt ℂ (Complex.Gammaℝ ∘ fun w : ℂ => w + 1) z
    exact (gammaR_logDeriv_eq hz').1.comp z ((hasDerivAt_id' z).add_const (1 : ℂ)).differentiableAt
/-- Bound the character gamma factor's logarithmic derivative uniformly for 0 < Re s ≤ 1. -/
private theorem gammaFactor_logDeriv_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ (q : ℕ) (χ : DirichletCharacter ℂ q) (z : ℂ),
      0 < z.re → z.re ≤ 1 →
      ‖logDeriv χ.gammaFactor z‖ ≤ C * Real.log (|z.im| + 2) ^ 2 + ‖z‖⁻¹ := by
  obtain ⟨C, hC, h⟩ := gammaR_logDeriv_bound
  refine ⟨C, hC, ?_⟩
  intro q χ z hz₀ hz₁
  rcases χ.even_or_odd with he | ho
  · rw [show χ.gammaFactor = Complex.Gammaℝ from funext he.gammaFactor_def]
    exact h z hz₀ (hz₁.trans (by norm_num))
  · rw [show χ.gammaFactor = fun w => Complex.Gammaℝ (w + 1) from funext ho.gammaFactor_def]
    have hRe : (z + 1).re = z.re + 1 := by simp
    have hpos : 0 < (z + 1).re := by rw [hRe]; linarith only [hz₀]
    have hupper : (z + 1).re ≤ 2 := by rw [hRe]; linarith only [hz₁]
    have hd := (hasDerivAt_id' z).add_const (1 : ℂ)
    have hderiv : deriv (fun w : ℂ => w + 1) z = 1 := hd.deriv
    rw [logDeriv_fun_comp (f := Complex.Gammaℝ) (g := fun w : ℂ => w + 1) (x := z)
      (gammaR_logDeriv_eq hpos).1 hd.differentiableAt, hderiv, mul_one]
    have hB := h (z + 1) hpos hupper
    have hnorm : ‖z‖ ≤ ‖z + 1‖ := by
      apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
      simp only [Complex.sq_norm, Complex.normSq_apply, Complex.add_re, Complex.add_im,
        Complex.one_re, Complex.one_im, add_zero]
      nlinarith only [hz₀]
    have hz : z ≠ 0 := by intro he; simp [he] at hz₀
    have hz' : z + 1 ≠ 0 := by intro he; simp [he] at hpos
    exact (by simpa only [Complex.add_im, Complex.one_im, add_zero] using hB :
      ‖logDeriv Complex.Gammaℝ (z + 1)‖ ≤
        C * Real.log (|z.im| + 2) ^ 2 + ‖z + 1‖⁻¹).trans
          (by have hI := (inv_le_inv₀ (norm_pos_iff.mpr hz') (norm_pos_iff.mpr hz)).mpr hnorm
              linarith only [hI])


/-- The primitive functional equation differentiated away from the poles. -/
private theorem logDeriv_primitive_reflection (hGRH : DirichletLZerosOnLine)
    {q : ℕ} [NeZero q] {χ : DirichletCharacter ℂ q} (hχ : χ.IsPrimitive) {z : ℂ}
    (hz₀ : 0 < z.re) (hz₁ : z.re ≤ 1 / 4) :
    logDeriv χ.LFunction z =
      -Complex.log (q : ℂ) - logDeriv (χ⁻¹).LFunction (1 - z) -
        logDeriv (χ⁻¹).gammaFactor (1 - z) - logDeriv χ.gammaFactor z := by
  let p (w : ℂ) := (q : ℂ) ^ ((1 / 2 : ℂ) - w)
  let F (w : ℂ) := (χ⁻¹).LFunction (1 - w)
  let G (w : ℂ) := (χ⁻¹).gammaFactor (1 - w)
  let H := χ.gammaFactor
  let R (w : ℂ) := p w * χ.rootNumber
  let f (w : ℂ) := R w * (F w * G w) / H w
  have hq : (q : ℂ) ≠ 0 := by exact_mod_cast NeZero.ne q
  have hz' : (1 - z).re = 1 - z.re := by simp [Complex.sub_re]
  have hzp : 0 < (1 - z).re := by rw [hz']; linarith only [hz₁]
  have hzOne : 1 - z ≠ 1 := by
    intro h
    rw [h, Complex.one_re] at hz'
    linarith only [hz', hz₀]
  have he : χ.LFunction =ᶠ[nhds z] f := by
    have hz₂ : z.re < 1 := by linarith only [hz₁]
    filter_upwards [(isOpen_lt continuous_const Complex.continuous_re).mem_nhds hz₀,
      (isOpen_lt Complex.continuous_re continuous_const).mem_nhds hz₂] with w hw₀ hw₁
    have hwR : (1 - w).re = 1 - w.re := by simp [Complex.sub_re]
    have hwp : 0 < (1 - w).re := by rw [hwR]; linarith only [hw₁]
    have hwn : w ≠ 0 := by intro hh; rw [hh, Complex.zero_re] at hw₀; exact lt_irrefl _ hw₀
    have hwn' : 1 - w ≠ 0 := by intro hh; rw [hh, Complex.zero_re] at hwp; exact lt_irrefl _ hwp
    have hG := (gammaFactor_regular (χ⁻¹) hwp).1
    have hfun := hχ.completedLFunction_one_sub (1 - w)
    rw [show 1 - (1 - w) = w by ring, show 1 - w - (1 / 2 : ℂ) = 1 / 2 - w by ring] at hfun
    have hg : DirichletCharacter.completedLFunction (χ⁻¹) (1 - w) =
        (χ⁻¹).LFunction (1 - w) * (χ⁻¹).gammaFactor (1 - w) :=
      ((eq_div_iff hG).mp ((χ⁻¹).LFunction_eq_completed_div_gammaFactor _ (.inl hwn'))).symm
    change χ.LFunction w = f w
    rw [χ.LFunction_eq_completed_div_gammaFactor _ (.inl hwn), hfun, hg]
  have hnz : χ.LFunction z ≠ 0 := by
    intro hz
    have h := hGRH q χ z hz₀ (by linarith only [hz₁]) hz
    linarith only [h, hz₁]
  have hroot : χ.rootNumber ≠ 0 := by
    intro hz
    apply hnz
    rw [he.eq_of_nhds]
    simp only [f, R, hz, mul_zero, zero_mul, zero_div]
  have hPr : HasDerivAt (fun w : ℂ => (1 / 2 : ℂ) - w) (-1 : ℂ) z := by
    simpa only [Pi.sub_apply, zero_sub] using ((hasDerivAt_const z (1 / 2 : ℂ)).fun_sub (hasDerivAt_id' z))
  have hRef : HasDerivAt (fun w : ℂ => 1 - w) (-1 : ℂ) z := by
    simpa only [Pi.sub_apply, zero_sub] using ((hasDerivAt_const z (1 : ℂ)).fun_sub (hasDerivAt_id' z))
  have hDₚ : DifferentiableAt ℂ p z := (hPr.const_cpow (c := (q : ℂ)) (.inl hq)).differentiableAt
  have hDp : p z ≠ 0 := Complex.cpow_ne_zero_iff.mpr (.inl hq)
  have hD₁ : DifferentiableAt ℂ (χ⁻¹).LFunction (1 - z) :=
    (χ⁻¹).differentiableAt_LFunction _ (.inl hzOne)
  have hDF : DifferentiableAt ℂ F z := hD₁.comp z hRef.differentiableAt
  have hDG : DifferentiableAt ℂ G z :=
    (gammaFactor_regular (χ⁻¹) hzp).2.comp z hRef.differentiableAt
  have hDH : DifferentiableAt ℂ H z := (gammaFactor_regular χ hz₀).2
  have hF : F z ≠ 0 := dirichletRightHalfNonvanishing hGRH q (χ⁻¹) (1 - z)
    (by rw [hz']; linarith only [hz₁]) (.inr hzOne)
  have hG : G z ≠ 0 := (gammaFactor_regular (χ⁻¹) hzp).1
  have hH : H z ≠ 0 := (gammaFactor_regular χ hz₀).1
  have hR : R z ≠ 0 := mul_ne_zero hDp hroot
  have hDR : DifferentiableAt ℂ R z := hDₚ.mul_const _
  have h₁ : logDeriv R z = -(Complex.log (q : ℂ)) := by
    unfold R
    rw [logDeriv_mul_const _ _ hroot]
    change logDeriv (fun w : ℂ => (q : ℂ) ^ ((1 / 2 : ℂ) - w)) z = _
    rw [logDeriv_fixedBase_cpow hq hPr, mul_neg_one]
  have h₂ : logDeriv F z = -(logDeriv (χ⁻¹).LFunction (1 - z)) := by
    unfold F
    rw [logDeriv_fun_comp (f := (χ⁻¹).LFunction) (g := fun w : ℂ => 1 - w)
      hD₁ hRef.differentiableAt, hRef.deriv, mul_neg_one]
  have h₃ : logDeriv G z = -(logDeriv (χ⁻¹).gammaFactor (1 - z)) := by
    unfold G
    rw [logDeriv_fun_comp (f := (χ⁻¹).gammaFactor) (g := fun w : ℂ => 1 - w)
      (gammaFactor_regular (χ⁻¹) hzp).2 hRef.differentiableAt, hRef.deriv, mul_neg_one]
  calc
    logDeriv χ.LFunction z = logDeriv f z := (logDeriv_congr_nhds he).eq_of_nhds
    _ = logDeriv R z + (logDeriv F z + logDeriv G z) - logDeriv H z := by
      unfold f
      rw [logDeriv_fun_div (f := fun w => R w * (F w * G w)) (g := H) z
        (mul_ne_zero hR (mul_ne_zero hF hG)) hH (hDR.mul (hDF.mul hDG)) hDH,
        logDeriv_fun_mul (f := R) (g := fun w => F w * G w) z hR (mul_ne_zero hF hG) hDR (hDF.mul hDG),
        logDeriv_fun_mul z hF hG hDF hDG]
    _ = _ := by rw [h₁, h₂, h₃]; dsimp only [H]; ring

/-- Reflect a primitive L-function to the zero-free right strip and bound its Gamma factors. -/
theorem logDerivative_leftStrip (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, 0 < C ∧ ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (z : ℂ),
      χ.IsPrimitive → 0 < z.re → z.re ≤ 1 / 4 →
      ‖logDeriv χ.LFunction z‖ ≤ C * (Real.log (q * (|z.im| + 2)) ^ 2 + ‖z‖⁻¹) := by
  obtain ⟨R, hR, hRBound⟩ := logDerivative_rightStrip hGRH (1 / 4) (by norm_num)
  obtain ⟨G, hG, hGamma⟩ := gammaFactor_logDeriv_bound
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  let C := R + 2 * G + (Real.log 2)⁻¹ + 2 / Real.log 2 ^ 2
  refine ⟨C + 2, by dsimp [C]; positivity, ?_⟩
  intro q _ χ z hχ hz₀ hz₁
  let T := |z.im| + 2
  let Q := (q : ℝ) * T
  let L := Real.log Q ^ 2
  let W := ‖z‖⁻¹
  have hq : (1 : ℝ) ≤ q := by exact_mod_cast NeZero.pos q
  have hT : 2 ≤ T := by dsimp only [T]; linarith only [abs_nonneg z.im]
  have hTQ : T ≤ Q := le_mul_of_one_le_left (by linarith only [hT]) hq
  have hQ : 2 ≤ Q := hT.trans hTQ
  have hlogQ := Real.log_le_log (by norm_num : (0 : ℝ) < 2) hQ
  have hTLog : Real.log T ^ 2 ≤ L := pow_le_pow_left₀ (Real.log_nonneg (by linarith only [hT]))
    (Real.log_le_log (by linarith only [hT]) hTQ) 2
  have hL := sq_nonneg (Real.log Q)
  have hW : 0 ≤ W := inv_nonneg.mpr (norm_nonneg _)
  have hC : 0 ≤ C := by dsimp [C]; positivity
  have hQlog : ‖Complex.log (q : ℂ)‖ ≤ (Real.log 2)⁻¹ * L := by
    have hqQ : (q : ℝ) ≤ Q := le_mul_of_one_le_right (by linarith only [hq]) (by linarith only [hT])
    rw [← Complex.ofReal_natCast, ← Complex.ofReal_log (by linarith only [hq]), Complex.norm_real,
      Real.norm_eq_abs, abs_of_nonneg (Real.log_nonneg hq)]
    calc
      Real.log (q : ℝ) ≤ Real.log Q := Real.log_le_log (by linarith only [hq]) hqQ
      _ ≤ (Real.log 2)⁻¹ * L := by
        rw [inv_mul_eq_div]
        apply (le_div_iff₀ hlog2).mpr
        simpa only [L, pow_two] using mul_le_mul_of_nonneg_left hlogQ (hlog2.le.trans hlogQ)
  have htwo : (2 : ℝ) ≤ (2 / Real.log 2 ^ 2) * L := by
    have h := pow_le_pow_left₀ hlog2.le hlogQ 2
    calc
      _ = (2 / Real.log 2 ^ 2) * Real.log 2 ^ 2 := by field_simp [hlog2.ne']
      _ ≤ _ := mul_le_mul_of_nonneg_left h (by positivity)
  have hRe : (1 - z).re = 1 - z.re := by simp [Complex.sub_re]
  have hIm : (1 - z).im = -z.im := by simp [Complex.sub_im]
  have hpos : 0 < (1 - z).re := by rw [hRe]; linarith only [hz₁]
  have hOne : 1 - z ≠ 1 := by intro hr; rw [hr, Complex.one_re] at hRe; linarith only [hRe, hz₀]
  have hReg := hRBound q (χ⁻¹) (1 - z)
    (by rw [hRe]; linarith only [hz₁]) (by rw [hRe]; linarith only [hz₀]) (.inr hOne)
  rw [hIm, abs_neg] at hReg
  let E := if χ⁻¹ = 1 then ((1 - z) - 1)⁻¹ else 0
  have hE : ‖E‖ ≤ W := by
    unfold E
    split_ifs
    · rw [show (1 - z) - 1 = -z by ring, norm_inv, norm_neg]
    · simpa only [norm_zero] using hW
  have hRight : ‖logDeriv (χ⁻¹).LFunction (1 - z)‖ ≤ R * L + W := by
    have hEq : logDeriv (χ⁻¹).LFunction (1 - z) =
        regularLogDerivative (χ⁻¹) (1 - z) - E := by
      unfold regularLogDerivative E
      ring
    rw [hEq]
    exact (norm_sub_le _ _).trans (add_le_add hReg hE)
  have hGl : ‖logDeriv χ.gammaFactor z‖ ≤ G * L + W :=
    (hGamma q χ z hz₀ (by linarith only [hz₁])).trans
      (by have hh := mul_le_mul_of_nonneg_left hTLog hG.le; linarith only [hh])
  have hGr : ‖logDeriv (χ⁻¹).gammaFactor (1 - z)‖ ≤ G * L + 2 := by
    have hRi := hGamma q (χ⁻¹) (1 - z) hpos (by rw [hRe]; linarith only [hz₀])
    rw [hIm, abs_neg] at hRi
    have hn : (1 / 2 : ℝ) ≤ ‖1 - z‖ :=
      (by rw [hRe]; linarith only [hz₁] : (1 / 2 : ℝ) ≤ (1 - z).re).trans (Complex.re_le_norm _)
    have hinv : ‖1 - z‖⁻¹ ≤ (2 : ℝ) := by
      simpa using (inv_le_inv₀ (by linarith only [hn]) (by norm_num : (0 : ℝ) < 1 / 2)).mpr hn
    exact hRi.trans (add_le_add (mul_le_mul_of_nonneg_left hTLog hG.le) hinv)
  have htri : ‖logDeriv χ.LFunction z‖ ≤ ‖Complex.log (q : ℂ)‖ +
      ‖logDeriv (χ⁻¹).LFunction (1 - z)‖ + ‖logDeriv (χ⁻¹).gammaFactor (1 - z)‖ +
      ‖logDeriv χ.gammaFactor z‖ := by
    rw [logDeriv_primitive_reflection hGRH hχ hz₀ hz₁]
    have h₁ := norm_sub_le (-Complex.log (q : ℂ)) (logDeriv (χ⁻¹).LFunction (1 - z))
    have h₂ := norm_sub_le (-Complex.log (q : ℂ) - logDeriv (χ⁻¹).LFunction (1 - z))
      (logDeriv (χ⁻¹).gammaFactor (1 - z))
    have h₃ := norm_sub_le (-Complex.log (q : ℂ) - logDeriv (χ⁻¹).LFunction (1 - z) -
      logDeriv (χ⁻¹).gammaFactor (1 - z)) (logDeriv χ.gammaFactor z)
    rw [norm_neg] at h₁
    linarith only [h₁, h₂, h₃]
  change ‖logDeriv χ.LFunction z‖ ≤ (C + 2) * (L + W)
  calc
    _ ≤ (Real.log 2)⁻¹ * L + (R * L + W) + (G * L + 2) + (G * L + W) :=
      htri.trans (add_le_add (add_le_add (add_le_add hQlog hRight) hGr) hGl)
    _ ≤ (Real.log 2)⁻¹ * L + (R * L + W) +
        (G * L + (2 / Real.log 2 ^ 2) * L) + (G * L + W) := by linarith only [htwo]
    _ = C * L + 2 * W := by dsimp only [C]; ring
    _ ≤ _ := by nlinarith only [hL, mul_nonneg hC hW]
/-- The exponentially damped von Mangoldt sum twisted by a Dirichlet character at the arc offset β. -/
def twistedMangoldt {q : ℕ} [NeZero q] (x : Scale) (χ : DirichletCharacter ℂ q) (β : ℝ) : ℂ :=
  ∑' n : ℕ, (Λ n : ℂ) * χ (n : ZMod q) * Complex.exp (-laplaceZ x β * (n : ℂ))
/-- Contribution of a nontrivial zero to the Laplace explicit formula, including its multiplicity. -/
def laplaceZeroTerms {q : ℕ} [NeZero q] (x : Scale) (χ : DirichletCharacter ℂ q) (β : ℝ)
    (ρ : nontrivialZeros χ) : ℂ :=
  (analyticOrderNatAt χ.LFunction (ρ : ℂ) : ℂ) *
    Complex.Gamma (ρ : ℂ) * (laplaceZ x β) ^ (-(ρ : ℂ))
/-- The sum of the Laplace contributions of all nontrivial character zeros. -/
def laplaceZeroSum {q : ℕ} [NeZero q] (x : Scale) (χ : DirichletCharacter ℂ q) (β : ℝ) : ℂ :=
  ∑' ρ : nontrivialZeros χ, laplaceZeroTerms x χ β ρ
/-- The shifted vertical-line integral remaining in the Laplace explicit formula. -/
def laplaceRemainder {q : ℕ} [NeZero q] (x : Scale) (χ : DirichletCharacter ℂ q) (β : ℝ) : ℂ :=
  (1 / (2 * (Real.pi : ℂ))) *
    ∫ t : ℝ,
      let z : ℂ := (x.log⁻¹ : ℝ) + (t : ℂ) * Complex.I
      (-(logDeriv χ.LFunction z)) * Complex.Gamma z * (laplaceZ x β) ^ (-z)
/-- The real part of the Laplace parameter is the reciprocal dyadic scale. -/
private theorem laplaceZ_re (x : Scale) (β : ℝ) :
    (laplaceZ x β).re = x.X⁻¹ := by
  simp [laplaceZ, Complex.sub_re, Complex.mul_re, Complex.mul_im]
/-- The imaginary part of the Laplace parameter records the signed arc offset. -/
private theorem laplaceZ_im (x : Scale) (β : ℝ) :
    (laplaceZ x β).im = -(2 * Real.pi * β) := by
  simp [laplaceZ, Complex.sub_im, Complex.mul_re, Complex.mul_im]
/-- Compare the modulus of the Laplace parameter with the arc height divided by X. -/
private theorem laplaceZ_norm_bounds (x : Scale) (β : ℝ) :
    let H := 1 + x.X * |β|
    H / (2 * x.X) ≤ ‖laplaceZ x β‖ ∧ ‖laplaceZ x β‖ ≤ 8 * H / x.X := by
  let H := 1 + x.X * |β|
  let z := laplaceZ x β
  change H / (2 * x.X) ≤ ‖z‖ ∧ ‖z‖ ≤ 8 * H / x.X
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hre : z.re = x.X⁻¹ := laplaceZ_re x β
  have him : |z.im| = 2 * Real.pi * |β| := by
    dsimp only [z]
    rw [laplaceZ_im, abs_neg, abs_mul, abs_of_pos (by positivity : 0 < 2 * Real.pi)]
  constructor
  · have h₁ : x.X⁻¹ ≤ ‖z‖ := hre ▸ Complex.re_le_norm z
    have h₂ : |β| ≤ ‖z‖ := by
      refine le_trans ?_ (Complex.abs_im_le_norm z)
      rw [him]
      exact le_mul_of_one_le_left (abs_nonneg _) (by linarith only [Real.pi_gt_three])
    calc
      H / (2 * x.X) = (x.X⁻¹ + |β|) / 2 := by
        dsimp only [H]
        field_simp [hX.ne']
      _ ≤ ‖z‖ := by linarith only [h₁, h₂]
  · have htri : ‖z‖ ≤ |z.re| + |z.im| := by
      conv_lhs => rw [← Complex.re_add_im z]
      simpa only [norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs] using
        norm_add_le (z.re : ℂ) ((z.im : ℂ) * Complex.I)
    rw [hre, abs_of_pos (inv_pos.mpr hX), him] at htri
    calc
      _ ≤ x.X⁻¹ + 2 * Real.pi * |β| := htri
      _ ≤ 8 * (x.X⁻¹ + |β|) := by
        have hp := mul_le_mul_of_nonneg_right (by linarith only [Real.pi_lt_four] : 2 * Real.pi ≤ 8)
          (abs_nonneg β)
        linarith only [hp, inv_pos.mpr hX]
      _ = _ := by dsimp only [H]; field_simp [hX.ne']
/-- Quantify the gap between the absolute Laplace argument and π/2. -/
private theorem laplaceZ_arg_gap (x : Scale) (β : ℝ) :
    (8 * (1 + x.X * |β|))⁻¹ ≤ Real.pi / 2 - |(laplaceZ x β).arg| := by
  let H := 1 + x.X * |β|
  let z := laplaceZ x β
  change (8 * H)⁻¹ ≤ Real.pi / 2 - |z.arg|
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hH : 0 < H := by dsimp only [H]; positivity
  have hre : z.re = x.X⁻¹ := laplaceZ_re x β
  have hre₀ : 0 < z.re := hre ▸ inv_pos.mpr hX
  have hn : 0 < ‖z‖ := hre₀.trans_le (Complex.re_le_norm _)
  have hz : z ≠ 0 := norm_pos_iff.mp hn
  have harg := Complex.abs_arg_lt_pi_div_two_iff.mpr (.inl hre₀)
  calc
    _ ≤ z.re / ‖z‖ := by
      refine (le_div_iff₀ hn).mpr ?_
      calc
        _ ≤ (8 * H)⁻¹ * (8 * H / x.X) :=
          mul_le_mul_of_nonneg_left (laplaceZ_norm_bounds x β).2 (by positivity)
        _ = _ := by rw [hre]; field_simp [hH.ne', hX.ne']
    _ = Real.sin (Real.pi / 2 - |z.arg|) := by
      rw [Real.sin_pi_div_two_sub, Real.cos_abs, Complex.cos_arg hz]
    _ ≤ _ := Real.sin_le (sub_nonneg.mpr harg.le)
/-- The combined gamma and Laplace phase leaves exponential decay in the height. -/
private theorem laplacePhase_le (x : Scale) (β t : ℝ) :
    -Real.pi * |t| / 2 + (laplaceZ x β).arg * t ≤ -(8 * (1 + x.X * |β|))⁻¹ * |t| := by
  have hgap := laplaceZ_arg_gap x β
  have hprod := le_abs_self ((laplaceZ x β).arg * t)
  rw [abs_mul] at hprod
  have hgap' : |(laplaceZ x β).arg| ≤ Real.pi / 2 - (8 * (1 + x.X * |β|))⁻¹ :=
    by linarith only [hgap]
  have hm := mul_le_mul_of_nonneg_right hgap' (abs_nonneg t)
  linarith only [hprod, hm]
/-- Bound the conductor-height logarithm on the relevant arcs by the scale logarithm. -/
private theorem laplaceLog_bound (x : Scale) {q : ℕ} [NeZero q] (β : ℝ)
    (hq : (q : ℝ) ≤ 2 * x.X) (hβ : |β| ≤ 1) :
    Real.log ((q : ℝ) * (8 * (1 + x.X * |β|) + 2)) ≤ 4 * x.log := by
  let H := 1 + x.X * |β|
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hH : H ≤ 1 + x.X := by
    dsimp only [H]
    linarith only [mul_le_mul_of_nonneg_left hβ hX.le]
  have h₁ : 8 * H + 2 ≤ 13 * x.X := by linarith only [hH, x.two_le]
  have h₂ : (q : ℝ) * (8 * H + 2) ≤ (2 * x.X) ^ 4 := by
    calc
      _ ≤ (2 * x.X) * (13 * x.X) := mul_le_mul hq h₁ (by dsimp only [H]; positivity) (by positivity)
      _ ≤ _ := by
        have h34 : (2 : ℝ) ^ 2 ≤ x.X ^ 2 := pow_le_pow_left₀ (by norm_num) x.two_le 2
        nlinarith only [mul_nonneg (sq_nonneg x.X) (sub_nonneg.mpr h34)]
  have hq₀ : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  simpa only [Real.log_pow, Nat.cast_ofNat, Scale.log] using
    Real.log_le_log (by dsimp only [H]; positivity) h₂
/-- Under GRH, bound a zero's Laplace contribution using its multiplicity and exponential height decay. -/
private theorem norm_laplaceZeroTerms_le (hGRH : DirichletLZerosOnLine)
    {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (x : Scale) (β : ℝ)
    (ρ : nontrivialZeros χ) :
    let H := 1 + x.X * |β|
    ‖laplaceZeroTerms x χ β ρ‖ ≤
      (Real.sqrt (2 * Real.pi) * Real.sqrt ‖laplaceZ x β‖⁻¹) *
        ((analyticOrderNatAt χ.LFunction ρ : ℝ) * Real.exp (-(8 * H)⁻¹ * |(ρ : ℂ).im|)) := by
  let H := 1 + x.X * |β|
  let z := laplaceZ x β
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hz₀ : 0 < z.re := (laplaceZ_re x β) ▸ inv_pos.mpr hX
  have hz : z ≠ 0 := norm_pos_iff.mp (hz₀.trans_le (Complex.re_le_norm z))
  have hre : (ρ : ℂ).re = 1 / 2 := hGRH q χ ρ ρ.property.1 ρ.property.2.1 ρ.property.2.2
  have hpower : ‖z ^ (-(ρ : ℂ))‖ =
      Real.sqrt ‖z‖⁻¹ * Real.exp (z.arg * (ρ : ℂ).im) := by
    rw [Complex.norm_cpow_of_ne_zero hz, Complex.neg_re, Complex.neg_im, hre, mul_neg, Real.exp_neg,
      div_inv_eq_mul, Real.rpow_neg (norm_nonneg _), ← Real.sqrt_eq_rpow, Real.sqrt_inv]
  have hphase := laplacePhase_le x β (ρ : ℂ).im
  dsimp only
  rw [laplaceZeroTerms, norm_mul, norm_mul, Complex.norm_natCast, hpower]
  calc
    _ ≤ ((analyticOrderNatAt χ.LFunction ρ : ℝ) *
        (Real.sqrt (2 * Real.pi) * Real.exp (-Real.pi * |(ρ : ℂ).im| / 2))) *
        (Real.sqrt ‖z‖⁻¹ * Real.exp (z.arg * (ρ : ℂ).im)) := by
      gcongr
      exact gamma_half_line hre
    _ = (Real.sqrt (2 * Real.pi) * Real.sqrt ‖z‖⁻¹) *
        ((analyticOrderNatAt χ.LFunction ρ : ℝ) *
          Real.exp (-Real.pi * |(ρ : ℂ).im| / 2 + z.arg * (ρ : ℂ).im)) := by
      rw [Real.exp_add]
      ring
    _ ≤ _ := by gcongr

/-- Absolute convergence of the Laplace zero series and its pointwise square bound. -/
theorem laplaceZeroTerms_summable_and_pointwise (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (β : ℝ),
      (q : ℝ) ≤ 2 * x.X → |β| ≤ 1 →
      Summable (fun ρ => ‖laplaceZeroTerms x χ β ρ‖) ∧
      ‖laplaceZeroSum x χ β‖ ^ 2 ≤ C * x.X * (1 + x.X * |β|) * x.log ^ 2 := by
  obtain ⟨A, hA, hzeros⟩ := weightedZeroOrders_summable
  have hlog4 : 0 < Real.log 4 := Real.log_pos (by norm_num)
  let K := Real.sqrt (2 * Real.pi) * A * (4 + 2 / Real.log 4) * 8
  have hK : 0 < K := by dsimp only [K]; positivity
  refine ⟨2 * K ^ 2, by positivity, ?_⟩
  intro x q _ χ β hq hβ
  let H := 1 + x.X * |β|
  let d := (8 * H)⁻¹
  let z := laplaceZ x β
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hH : 1 ≤ H := by dsimp only [H]; linarith only [mul_nonneg hX.le (abs_nonneg β)]
  have hH₀ : 0 < H := zero_lt_one.trans_le hH
  have hd : 0 < d := by dsimp only [d]; positivity
  have hd₁ : d ≤ 1 := by
    dsimp only [d]
    rw [inv_le_one₀ (by positivity : 0 < 8 * H)]
    linarith only [hH]
  obtain ⟨hson, hsum⟩ := hzeros q χ d hd hd₁
  let w := fun ρ : nontrivialZeros χ =>
    (analyticOrderNatAt χ.LFunction ρ : ℝ) * Real.exp (-d * |(ρ : ℂ).im|)
  let G := Real.sqrt (2 * Real.pi) * Real.sqrt ‖z‖⁻¹
  have hw (ρ : nontrivialZeros χ) : ‖laplaceZeroTerms x χ β ρ‖ ≤ G * w ρ :=
    norm_laplaceZeroTerms_le hGRH χ x β ρ
  have hs : Summable (fun ρ => ‖laplaceZeroTerms x χ β ρ‖) :=
    (hson.mul_left G).of_nonneg_of_le (fun _ => norm_nonneg _) hw
  refine ⟨hs, ?_⟩
  have hL : Real.log 4 ≤ x.log := by
    change Real.log 4 ≤ Real.log (2 * x.X)
    exact Real.log_le_log (by norm_num) (by linarith only [x.two_le])
  have hL₀ : 0 < x.log := hlog4.trans_le hL
  have hlog : Real.log ((q : ℝ) * (d⁻¹ + 2)) ≤ 4 * x.log := by
    rw [show d⁻¹ = 8 * H by simp [d]]
    exact laplaceLog_bound x β hq hβ
  have hscale : Real.log ((q : ℝ) * (d⁻¹ + 2)) + 2 ≤ (4 + 2 / Real.log 4) * x.log := by
    have h₂ : 2 ≤ (2 / Real.log 4) * x.log := by
      calc
        _ = (2 / Real.log 4) * Real.log 4 := by field_simp [hlog4.ne']
        _ ≤ _ := mul_le_mul_of_nonneg_left hL (by positivity)
    linarith only [hlog, h₂]
  have hbound : ‖laplaceZeroSum x χ β‖ ≤ K * Real.sqrt ‖z‖⁻¹ * H * x.log := by
    unfold laplaceZeroSum
    calc
      _ ≤ ∑' ρ, ‖laplaceZeroTerms x χ β ρ‖ := norm_tsum_le_tsum_norm hs
      _ ≤ ∑' ρ, G * w ρ := hs.tsum_le_tsum hw (hson.mul_left G)
      _ = G * ∑' ρ, w ρ := tsum_mul_left
      _ ≤ G * (A * (Real.log ((q : ℝ) * (d⁻¹ + 2)) + 2) / d) :=
        mul_le_mul_of_nonneg_left hsum (by dsimp only [G]; positivity)
      _ ≤ G * (A * ((4 + 2 / Real.log 4) * x.log) / d) := by
        exact mul_le_mul_of_nonneg_left
          (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hscale hA.le) hd.le)
          (by dsimp only [G]; positivity)
      _ = _ := by dsimp only [K, G, d]; rw [div_inv_eq_mul]; ring
  have hnorminv : ‖z‖⁻¹ ≤ (2 * x.X) / H := by
    have hlo : 0 < H / (2 * x.X) := by positivity
    simpa only [inv_div] using inv_anti₀ hlo (laplaceZ_norm_bounds x β).1
  calc
    _ ≤ (K * Real.sqrt ‖z‖⁻¹ * H * x.log) ^ 2 :=
      pow_le_pow_left₀ (norm_nonneg _) hbound 2
    _ = K ^ 2 * ‖z‖⁻¹ * H ^ 2 * x.log ^ 2 := by
      rw [mul_pow, mul_pow, mul_pow, Real.sq_sqrt (by positivity)]
    _ ≤ K ^ 2 * (2 * x.X / H) * H ^ 2 * x.log ^ 2 := by gcongr
    _ = _ := by field_simp [hH₀.ne']; ring
/-- Real arc offsets with dyadic height H ≤ 1+X|β| < 2H and absolute value at most one. -/
def arcBand (x : Scale) (H : ℝ) : Set ℝ :=
  {β | |β| ≤ 1 ∧ H ≤ 1 + x.X * |β| ∧ 1 + x.X * |β| < 2 * H}
/-- Each dyadic arc band is measurable. -/
theorem measurableSet_arcBand (x : Scale) (H : ℝ) : MeasurableSet (arcBand x H) := by
  have h : Measurable (fun β : ℝ => 1 + x.X * |β|) := by fun_prop
  exact (measurableSet_le continuous_abs.measurable measurable_const).inter
    ((measurableSet_le measurable_const h).inter (measurableSet_lt h measurable_const))
/-- The scale logarithm is at least four for X ≥ 32. -/
private theorem four_le_scale_log (x : Scale) (hx : 32 ≤ x.X) : 4 ≤ x.log := by
  calc
    4 ≤ Real.log 64 := by
      rw [show (64 : ℝ) = 2 ^ (6 : ℕ) by norm_num, Real.log_pow]
      norm_num only [Nat.cast_ofNat]
      linarith only [Real.log_two_gt_d9]
    _ ≤ x.log := Real.log_le_log (by norm_num) (by linarith only [hx])
/-- Raising an integral power of 2X to the reciprocal scale logarithm gives an exponential constant. -/
private theorem rpow_scale_log_inv (x : Scale) (hL : 0 < x.log) (k : ℕ) :
    ((2 * x.X) ^ k) ^ x.log⁻¹ = Real.exp (k : ℝ) := by
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  rw [Real.rpow_def_of_pos (by positivity), Real.log_pow]
  congr 1
  change (k : ℝ) * x.log * x.log⁻¹ = (k : ℝ)
  rw [mul_assoc, mul_inv_cancel₀ hL.ne', mul_one]
/-- Bound the shifted explicit-formula integrand for a primitive character across the admissible offsets. -/
private theorem laplaceRemainder_integrand_bound (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, 0 < C ∧
      ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (β t : ℝ),
        32 ≤ x.X → (q : ℝ) ≤ 2 * x.X → χ.IsPrimitive → |β| ≤ 1 →
        let s : ℂ := (x.log⁻¹ : ℝ) + (t : ℂ) * Complex.I
        let d := (8 * (1 + x.X * |β|))⁻¹
        ‖(-(logDeriv χ.LFunction s)) * Complex.Gamma s * (laplaceZ x β) ^ (-s)‖ ≤
          C * x.log ^ 3 * (1 + |t|) ^ (-(1 / 2) : ℝ) * Real.exp (-(d / 4) * |t|) := by
  obtain ⟨A, hA, hderiv⟩ := logDerivative_leftStrip hGRH
  obtain ⟨G, hG, hgamma⟩ := gamma_nearZero_vertical_bound
  refine ⟨17 * A * G * Real.exp 2 * Real.exp 1, by positivity, ?_⟩
  intro x q _ χ β t hx hq hχ hβ
  let L := x.log
  let σ := L⁻¹
  let s : ℂ := (σ : ℝ) + (t : ℂ) * Complex.I
  let z := laplaceZ x β
  let H := 1 + x.X * |β|
  let M := 8 * H
  let d := M⁻¹
  let W := d * |t|
  let T := 1 + |t|
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hH : 1 ≤ H := by dsimp only [H]; linarith only [mul_nonneg hX.le (abs_nonneg β)]
  have hM : 0 < M := by dsimp only [M]; linarith only [hH]
  have hd : 0 < d := inv_pos.mpr hM
  have hW : 0 ≤ W := mul_nonneg hd.le (abs_nonneg t)
  have hT : 0 < T := by dsimp only [T]; positivity
  have hL₄ : 4 ≤ L := four_le_scale_log x hx
  have hL : 0 < L := (by norm_num : (0 : ℝ) < 4).trans_le hL₄
  have hL₁ : 1 ≤ L := (by norm_num : (1 : ℝ) ≤ 4).trans hL₄
  have hσ : 0 < σ := inv_pos.mpr hL
  have hσ₁ : σ ≤ 1 / 4 := by
    simpa only [σ, one_div] using inv_anti₀ (by norm_num : (0 : ℝ) < 4) hL₄
  have hRe : s.re = σ := by simp [s]
  have hIm : s.im = t := by simp [s]
  have hzre : z.re = x.X⁻¹ := laplaceZ_re x β
  have hzpos : 0 < ‖z‖ :=
    (inv_pos.mpr hX).trans_le (hzre ▸ Complex.re_le_norm z)
  have hz : z ≠ 0 := norm_pos_iff.mp hzpos
  have hnorminv : ‖s‖⁻¹ ≤ L := by
    have h₁ : σ ≤ ‖s‖ := hRe ▸ Complex.re_le_norm s
    simpa only [σ, inv_inv] using inv_anti₀ hσ h₁
  have hq₁ : (1 : ℝ) ≤ q := by exact_mod_cast NeZero.pos q
  have hlog₀ : 0 ≤ Real.log (q * (|t| + 2)) :=
    Real.log_nonneg (one_le_mul_of_one_le_of_one_le hq₁ (by linarith only [abs_nonneg t]))
  have hLog : Real.log (q * (|t| + 2)) ≤ 4 * L + W := by
    have h := log_height_le_add (q := q) hd (abs_nonneg t)
    rw [show d⁻¹ = 8 * (1 + x.X * |β|) by simp [d, M, H]] at h
    exact h.trans (add_le_add (laplaceLog_bound x β hq hβ) le_rfl)
  have hLogExp : Real.log (q * (|t| + 2)) ≤ (4 * L) * Real.exp (W / 4) := by
    have hexp : 1 + W / 4 ≤ Real.exp (W / 4) := by linarith only [Real.add_one_le_exp (W / 4)]
    exact hLog.trans ((by nlinarith only [mul_nonneg (sub_nonneg.mpr hL₁) hW] :
      4 * L + W ≤ (4 * L) * (1 + W / 4)).trans
        (mul_le_mul_of_nonneg_left hexp (by positivity)))
  have hlogDeriv : ‖logDeriv χ.LFunction s‖ ≤ 17 * A * L ^ 2 * Real.exp (W / 2) := by
    have h := hderiv q χ s hχ (hRe ▸ hσ) (hRe ▸ hσ₁)
    rw [hIm] at h
    have hqPow := pow_le_pow_left₀ hlog₀ hLogExp 2
    rw [mul_pow, ← Real.exp_nat_mul, show ((2 : ℕ) : ℝ) * (W / 4) = W / 2 by norm_num; ring] at hqPow
    have hLE : L ≤ L ^ 2 * Real.exp (W / 2) := by
      calc
        _ ≤ L ^ 2 := by nlinarith only [mul_nonneg hL.le (sub_nonneg.mpr hL₁)]
        _ ≤ _ := le_mul_of_one_le_right (sq_nonneg _) (Real.one_le_exp (by positivity))
    calc
      _ ≤ A * (Real.log (q * (|t| + 2)) ^ 2 + ‖s‖⁻¹) := h
      _ ≤ A * ((4 * L) ^ 2 * Real.exp (W / 2) + L ^ 2 * Real.exp (W / 2)) :=
        mul_le_mul_of_nonneg_left (add_le_add hqPow (hnorminv.trans hLE)) hA.le
      _ = _ := by ring
  have hMUpper : M ≤ (2 * x.X) ^ 2 := by
    have h₁ : H ≤ 1 + x.X := by
      dsimp only [H]
      linarith only [mul_le_mul_of_nonneg_left hβ hX.le]
    have h₂ : M ≤ 12 * x.X := by dsimp only [M]; linarith only [h₁, x.two_le]
    have h₃ := mul_le_mul_of_nonneg_left (by linarith only [hx] : 12 ≤ 4 * x.X) hX.le
    nlinarith only [h₂, h₃]
  have hTPow : T ^ σ ≤ Real.exp 2 * Real.exp (W / 4) := by
    have hBase : T ≤ M * (1 + W) := by
      dsimp only [T, W, d]
      rw [mul_add, mul_one, ← mul_assoc, mul_inv_cancel₀ hM.ne', one_mul]
      dsimp only [M]
      linarith only [hH]
    have hGreen : (1 + W) ^ σ ≤ Real.exp (W / 4) := by
      have hE : 1 + W ≤ Real.exp W := by linarith only [Real.add_one_le_exp W]
      calc
        _ ≤ (Real.exp W) ^ σ :=
          Real.rpow_le_rpow (by positivity) hE hσ.le
        _ = Real.exp (W * σ) := by rw [Real.rpow_def_of_pos (Real.exp_pos _), Real.log_exp]
        _ ≤ _ := Real.exp_le_exp.mpr (by nlinarith only [mul_le_mul_of_nonneg_left hσ₁ hW])
    calc
      _ ≤ (M * (1 + W)) ^ σ := Real.rpow_le_rpow hT.le hBase hσ.le
      _ = M ^ σ * (1 + W) ^ σ := Real.mul_rpow hM.le (by positivity)
      _ ≤ ((2 * x.X) ^ (2 : ℕ)) ^ σ * Real.exp (W / 4) :=
        mul_le_mul (Real.rpow_le_rpow hM.le hMUpper hσ.le) hGreen (by positivity) (by positivity)
      _ = _ := by rw [rpow_scale_log_inv x hL]; norm_num
  have hZPow : ‖z‖ ^ (-σ) ≤ Real.exp 1 := by
    have hznorm : x.X⁻¹ ≤ ‖z‖ := hzre ▸ Complex.re_le_norm z
    have hzinv : ‖z‖⁻¹ ≤ x.X := by
      simpa only [inv_inv] using inv_anti₀ (inv_pos.mpr hX) hznorm
    rw [Real.rpow_neg (norm_nonneg _), ← Real.inv_rpow (norm_nonneg _)]
    calc
      _ ≤ ((2 * x.X) ^ (1 : ℕ)) ^ σ := by
        apply Real.rpow_le_rpow (by positivity) _ hσ.le
        rw [pow_one]
        exact hzinv.trans (by linarith only [hX])
      _ = _ := by rw [rpow_scale_log_inv x hL]; norm_num
  have hg : ‖Complex.Gamma s‖ ≤
      G * L * (T ^ σ * T ^ (-(1 / 2) : ℝ)) * Real.exp (-Real.pi * |t| / 2) := by
    have h := hgamma s (hRe ▸ hσ) (hRe ▸ hσ₁)
    rw [hRe, hIm, show σ - 1 / 2 = σ + (-(1 / 2) : ℝ) by ring,
      Real.rpow_add hT, div_eq_mul_inv, show σ⁻¹ = L by simp [σ]] at h
    exact h
  have hp : ‖z ^ (-s)‖ ≤ Real.exp 1 * Real.exp (z.arg * t) := by
    rw [Complex.norm_cpow_of_ne_zero hz, Complex.neg_re, Complex.neg_im, hRe, hIm,
      mul_neg, Real.exp_neg, div_inv_eq_mul]
    exact mul_le_mul_of_nonneg_right hZPow (Real.exp_pos _).le
  have hPhase : Real.exp (-Real.pi * |t| / 2 + z.arg * t) ≤ Real.exp (-W) := by
    apply Real.exp_le_exp.mpr
    simpa only [z, W, d, M, H, neg_mul] using laplacePhase_le x β t
  rw [Real.exp_add] at hPhase
  change ‖(-(logDeriv χ.LFunction s)) * Complex.Gamma s * z ^ (-s)‖ ≤
    _ * L ^ 3 * T ^ (-(1 / 2) : ℝ) * Real.exp (-(d / 4) * |t|)
  rw [norm_mul, norm_mul, norm_neg]
  calc
    _ ≤ (17 * A * L ^ 2 * Real.exp (W / 2)) *
        (G * L * ((Real.exp 2 * Real.exp (W / 4)) * T ^ (-(1 / 2) : ℝ)) *
          Real.exp (-Real.pi * |t| / 2)) *
        (Real.exp 1 * Real.exp (z.arg * t)) := by
      gcongr
      exact hg.trans (by gcongr)
    _ = (17 * A * G * Real.exp 2 * Real.exp 1 * L ^ 3 * T ^ (-(1 / 2) : ℝ) *
          (Real.exp (W / 2) * Real.exp (W / 4))) *
        (Real.exp (-Real.pi * |t| / 2) * Real.exp (z.arg * t)) := by ring
    _ ≤ (17 * A * G * Real.exp 2 * Real.exp 1 * L ^ 3 * T ^ (-(1 / 2) : ℝ) *
          (Real.exp (W / 2) * Real.exp (W / 4))) * Real.exp (-W) :=
      mul_le_mul_of_nonneg_left hPhase (by positivity)
    _ = _ := by
      rw [mul_assoc (17 * A * G * Real.exp 2 * Real.exp 1 * L ^ 3 * T ^ (-(1 / 2) : ℝ)),
        ← Real.exp_add, ← Real.exp_add]
      congr 2
      dsimp only [W]
      ring
/-- Bound the integral of the real majorant used for the shifted Laplace contour. -/
private theorem laplaceMajorant_integral {a : ℝ} (ha : 0 < a) :
    let g := fun t : ℝ => |t| ^ (-(1 / 2) : ℝ) * Real.exp (-(a * |t|))
    Integrable g ∧
      (∫ t : ℝ, g t) = 2 * (1 / a) ^ (1 / 2 : ℝ) * Real.Gamma (1 / 2) := by
  let f := fun t : ℝ => t ^ (-(1 / 2) : ℝ) * Real.exp (-(a * t))
  let g := fun t : ℝ => f |t|
  change Integrable g ∧ _
  have hpos : IntegrableOn g (Ioi (0 : ℝ)) := by
    refine (integrableOn_rpow_mul_exp_neg_mul_rpow (s := -(1 / 2)) (p := 1)
      (by norm_num) one_pos ha).congr_fun (fun t ht => ?_) measurableSet_Ioi
    dsimp only [g, f]
    rw [abs_of_pos ht, Real.rpow_one, neg_mul]
  have hneg : IntegrableOn g (Iic (0 : ℝ)) := by
    rw [← Measure.map_neg_eq_self (volume : Measure ℝ)]
    let m : MeasurableEmbedding (fun t : ℝ => -t) := (Homeomorph.neg ℝ).measurableEmbedding
    rw [m.integrableOn_map_iff]
    simp_rw [Function.comp_def, g, abs_neg, neg_preimage, neg_Iic, neg_zero]
    exact Iff.mpr integrableOn_Ici_iff_integrableOn_Ioi hpos
  constructor
  · rw [← integrableOn_univ, ← Iic_union_Ioi (a := (0 : ℝ)), integrableOn_union]
    exact ⟨hneg, hpos⟩
  · change (∫ t : ℝ, f |t|) = _
    rw [integral_comp_abs]
    have hf := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := 1 / 2)
      (by norm_num : (0 : ℝ) < 1 / 2) ha
    rw [show (1 / 2 : ℝ) - 1 = -(1 / 2) by norm_num] at hf
    change (∫ t in Ioi (0 : ℝ), f t) = _ at hf
    rw [hf]
    ring

/-- On the left line of the explicit formula, the remainder has a uniform square-root bound. -/
theorem laplaceRemainder_bound (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, 0 < C ∧
      ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (β : ℝ),
        32 ≤ x.X → (q : ℝ) ≤ 2 * x.X → χ.IsPrimitive → |β| ≤ 1 →
        Integrable (fun t : ℝ =>
          let s : ℂ := (x.log⁻¹ : ℝ) + (t : ℂ) * Complex.I
          (-(logDeriv χ.LFunction s)) * Complex.Gamma s * (laplaceZ x β) ^ (-s)) ∧
        ‖laplaceRemainder x χ β‖ ≤ C * Real.sqrt (1 + x.X * |β|) * x.log ^ (3 : ℕ) := by
  obtain ⟨A, hA, hbound⟩ := laplaceRemainder_integrand_bound hGRH
  refine ⟨(1 / (2 * Real.pi)) * A * 2 * Real.sqrt 32 * Real.Gamma (1 / 2), by positivity, ?_⟩
  intro x q _ χ β hx hq hχ hβ
  let H := 1 + x.X * |β|
  let d := (8 * H)⁻¹
  let L := x.log
  let s (t : ℝ) : ℂ := (L⁻¹ : ℝ) + (t : ℂ) * Complex.I
  let z := laplaceZ x β
  let F (t : ℝ) := (-(logDeriv χ.LFunction (s t))) * Complex.Gamma (s t) * z ^ (-s t)
  let g (t : ℝ) := |t| ^ (-(1 / 2) : ℝ) * Real.exp (-((d / 4) * |t|))
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hH : 0 < H := by dsimp only [H]; positivity
  have hd : 0 < d := by dsimp only [d]; positivity
  have hL₄ : 4 ≤ L := four_le_scale_log x hx
  have hL : 0 < L := (by norm_num : (0 : ℝ) < 4).trans_le hL₄
  have hσ : 0 < L⁻¹ := inv_pos.mpr hL
  have hσ₁ : L⁻¹ ≤ (1 / 4 : ℝ) :=
    by simpa only [one_div] using inv_anti₀ (by norm_num : (0 : ℝ) < 4) hL₄
  obtain ⟨hg, hgInt⟩ := laplaceMajorant_integral (by positivity : 0 < d / 4)
  change Integrable g at hg
  change (∫ t, g t) = _ at hgInt
  have ht₀ : ∀ᵐ t : ℝ, t ≠ (0 : ℝ) := by simp [ae_iff, measure_singleton]
  have hnorm : ∀ᵐ t : ℝ, ‖F t‖ ≤ (A * L ^ 3) * g t := by
    filter_upwards [ht₀] with t ht
    calc
      _ ≤ A * L ^ 3 * (1 + |t|) ^ (-(1 / 2) : ℝ) * Real.exp (-(d / 4) * |t|) :=
        hbound x q χ β t hx hq hχ hβ
      _ ≤ A * L ^ 3 * |t| ^ (-(1 / 2) : ℝ) * Real.exp (-(d / 4) * |t|) := by
        have hp : (1 + |t|) ^ (-(1 / 2) : ℝ) ≤ |t| ^ (-(1 / 2) : ℝ) :=
          Real.rpow_le_rpow_of_nonpos (abs_pos.mpr ht) (by linarith) (by norm_num)
        exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hp (by positivity)) (by positivity)
      _ = _ := by dsimp only [g]; rw [neg_mul, mul_assoc]
  have hmajorant := hg.const_mul (A * L ^ 3)
  have hcont : Continuous s := by unfold s; fun_prop
  have hRe (t : ℝ) : (s t).re = L⁻¹ := by simp [s]
  have hAnalytic (t : ℝ) : AnalyticAt ℂ χ.LFunction (s t) := by
    have hs : s t ≠ 1 := by
      intro h
      have he := congrArg Complex.re h
      rw [hRe, Complex.one_re] at he
      linarith only [he, hσ₁]
    apply Complex.analyticAt_iff_eventually_differentiableAt.mpr
    filter_upwards [isOpen_ne.mem_nhds hs] with a ha
    exact χ.differentiableAt_LFunction a (.inl ha)
  have hLfun : Continuous (fun t => χ.LFunction (s t)) :=
    continuous_iff_continuousAt.mpr fun t => (hAnalytic t).continuousAt.comp hcont.continuousAt
  have hDeriv : Continuous (fun t => deriv χ.LFunction (s t)) :=
    continuous_iff_continuousAt.mpr fun t => (hAnalytic t).deriv.continuousAt.comp hcont.continuousAt
  have hGamma : Continuous (fun t => Complex.Gamma (s t)) := by
    refine continuous_iff_continuousAt.mpr fun t => (Complex.continuousAt_Gamma _ ?_).comp hcont.continuousAt
    intro n hn
    have he := congrArg Complex.re hn
    rw [hRe, Complex.neg_re, Complex.natCast_re] at he
    linarith only [hσ, he, Nat.cast_nonneg (α := ℝ) n]
  have hPow : Continuous (fun t => z ^ (-s t)) := by
    have hz : z ≠ 0 := by
      intro hz
      have he := congrArg Complex.re hz
      change (laplaceZ x β).re = 0 at he
      rw [laplaceZ_re] at he
      exact (inv_pos.mpr hX).ne' he
    simp_rw [Complex.cpow_def_of_ne_zero hz]
    fun_prop
  have hF : Measurable F := by
    simp only [F, logDeriv_apply]
    exact ((hDeriv.measurable.div hLfun.measurable).neg.mul hGamma.measurable).mul hPow.measurable
  refine ⟨hmajorant.mono' hF.aestronglyMeasurable hnorm, ?_⟩
  have hIntegral := norm_integral_le_of_norm_le hmajorant hnorm
  have hsqrt : (1 / (d / 4)) ^ (1 / 2 : ℝ) = Real.sqrt 32 * Real.sqrt H := by
    rw [← Real.sqrt_eq_rpow, show 1 / (d / 4) = 32 * H by dsimp only [d]; field_simp [hH.ne']; ring,
      Real.sqrt_mul (by norm_num : 0 ≤ (32 : ℝ))]
  have hπ : ‖(1 / (2 * (Real.pi : ℂ)))‖ = 1 / (2 * Real.pi) := by
    rw [norm_div, norm_one, norm_mul]
    simp [Real.norm_eq_abs, abs_of_pos Real.pi_pos]
  change ‖(1 / (2 * (Real.pi : ℂ))) * (∫ t, F t)‖ ≤ _
  rw [norm_mul, hπ]
  calc
    _ ≤ (1 / (2 * Real.pi)) * (∫ t : ℝ, (A * L ^ 3) * g t) :=
      mul_le_mul_of_nonneg_left hIntegral (by positivity)
    _ = _ := by rw [integral_const_mul, hgInt, hsqrt]; ring

section

open Complex Filter Topology

/-- Counterclockwise integration on the rectangle with corners `a + c I` and `b + d I`. -/
def rectangleIntegral (f : ℂ → ℂ) (a b c d : ℝ) : ℂ :=
  (∫ t : ℝ in a..b, f (t + c * I)) - (∫ t : ℝ in a..b, f (t + d * I)) +
    I * (∫ t : ℝ in c..d, f (b + t * I)) - I * (∫ t : ℝ in c..d, f (a + t * I))
/-- Evaluate the integral of a reciprocal linear function along a segment by endpoint logarithms. -/
private theorem integral_line_inv_eq_log_sub (w v η p : ℂ) (a b : ℝ) (hη : η ≠ 0)
    (hS : ∀ t ∈ uIcc a b, η * (w + (t : ℂ) * v - p) ∈ slitPlane) :
    v * (∫ t : ℝ in a..b, (w + (t : ℂ) * v - p)⁻¹) =
      Complex.log (η * (w + (b : ℂ) * v - p)) - Complex.log (η * (w + (a : ℂ) * v - p)) := by
  let Z (t : ℝ) := w + (t : ℂ) * v - p
  have hz (t : ℝ) (ht : t ∈ uIcc a b) : Z t ≠ 0 := (mul_ne_zero_iff.mp (slitPlane_ne_zero (hS t ht))).2
  have hZ : Continuous Z := by unfold Z; fun_prop
  have hD (t : ℝ) (ht : t ∈ uIcc a b) :
      HasDerivAt (fun u => Complex.log (η * Z u)) (v * (Z t)⁻¹) t := by
    have h := (((Complex.ofRealCLM.hasDerivAt (x := t)).mul_const v).const_add w).sub_const p
    have h' : HasDerivAt Z v t := by simpa [Z] using h
    refine ((h'.const_mul η).clog_real (hS t ht)).congr_deriv ?_
    rw [div_eq_mul_inv, mul_inv]
    field_simp [hη]
  have hInt : IntervalIntegrable (fun t : ℝ => v * (Z t)⁻¹) volume a b :=
    (continuousOn_const.mul (hZ.continuousOn.inv₀ hz)).intervalIntegrable
  rw [← intervalIntegral.integral_const_mul]
  exact intervalIntegral.integral_eq_sub_of_hasDerivAt hD hInt
/-- The rectangular contour integral of a simple interior pole of residue one is 2πi. -/
private theorem rectangleIntegral_inv {a b c d : ℝ} {p : ℂ}
    (ha : a < p.re) (hb : p.re < b) (hc : c < p.im) (hd : p.im < d) :
    rectangleIntegral (fun z => (z - p)⁻¹) a b c d = 2 * Real.pi * I := by
  have hh (y : ℝ) (hy : y ≠ p.im) :
      (∫ t : ℝ in a..b, (t + (y : ℂ) * I - p)⁻¹) =
        Complex.log ((b : ℂ) + y * I - p) - Complex.log ((a : ℂ) + y * I - p) := by
    have h := integral_line_inv_eq_log_sub ((y : ℂ) * I) 1 1 p a b one_ne_zero (by
      intro t _
      apply Complex.mem_slitPlane_iff.mpr
      right
      simpa [Complex.sub_im, Complex.add_im, Complex.mul_im] using sub_ne_zero.mpr hy)
    simpa only [one_mul, mul_one, add_comm ((y : ℂ) * I)] using h
  have hvb : I * (∫ t : ℝ in c..d, ((b : ℂ) + t * I - p)⁻¹) =
      Complex.log ((b : ℂ) + d * I - p) - Complex.log ((b : ℂ) + c * I - p) := by
    have h := integral_line_inv_eq_log_sub (b : ℂ) I 1 p c d one_ne_zero (by
      intro t _
      apply Complex.mem_slitPlane_iff.mpr
      left
      simpa [Complex.sub_re, Complex.add_re, Complex.mul_re] using sub_pos.mpr hb)
    simpa only [one_mul] using h
  have hva : I * (∫ t : ℝ in c..d, ((a : ℂ) + t * I - p)⁻¹) =
      Complex.log (-((a : ℂ) + d * I - p)) - Complex.log (-((a : ℂ) + c * I - p)) := by
    have h := integral_line_inv_eq_log_sub (a : ℂ) I (-1) p c d (by norm_num) (by
      intro t _
      apply Complex.mem_slitPlane_iff.mpr
      left
      simpa [Complex.sub_re, Complex.add_re, Complex.mul_re] using sub_neg.mpr ha)
    simpa only [neg_mul, one_mul] using h
  have hlogD : Complex.log (-((a : ℂ) + d * I - p)) =
      Complex.log ((a : ℂ) + d * I - p) - Real.pi * I := by
    have hi : 0 < ((a : ℂ) + d * I - p).im := by simpa [Complex.sub_im, Complex.mul_im] using sub_pos.mpr hd
    rw [Complex.log, Complex.log, norm_neg, Complex.arg_neg_eq_arg_sub_pi_of_im_pos hi]
    push_cast
    ring
  have hlogC : Complex.log (-((a : ℂ) + c * I - p)) =
      Complex.log ((a : ℂ) + c * I - p) + Real.pi * I := by
    have hi : ((a : ℂ) + c * I - p).im < 0 := by simpa [Complex.sub_im, Complex.mul_im] using sub_neg.mpr hc
    rw [Complex.log, Complex.log, norm_neg, Complex.arg_neg_eq_arg_add_pi_of_im_neg hi]
    push_cast
    ring
  rw [rectangleIntegral, hh c hc.ne, hh d hd.ne', hvb, hva, hlogD, hlogC]
  ring

/-- The rectangle formula for a holomorphic function with finitely many simple principal parts. -/
theorem rectangleIntegral_eq_sum_simple_residues {f : ℂ → ℂ} {a b c d : ℝ}
    (hab : a < b) (hcd : c < d) (S : Finset ℂ) (r : ℂ → ℂ)
    (hS : ∀ p ∈ S, a < p.re ∧ p.re < b ∧ c < p.im ∧ p.im < d)
    (hF : ∀ s ∈ Icc a b ×ℂ Icc c d, s ∉ S → AnalyticAt ℂ f s)
    (hP : ∀ p ∈ S, ∃ g : ℂ → ℂ, AnalyticAt ℂ g p ∧
      ∀ᶠ s in 𝓝[≠] p, f s = r p / (s - p) + g s) :
    rectangleIntegral f a b c d = 2 * Real.pi * I * ∑ p ∈ S, r p := by
  classical
  choose! g hg hfe using hP
  let R := Icc a b ×ℂ Icc c d
  let P (p z : ℂ) := r p / (z - p)
  let G (z : ℂ) := if z ∈ S then g z z - ∑ p ∈ S.erase z, P p z else f z - ∑ p ∈ S, P p z
  have hpA (p z : ℂ) (h : z ≠ p) : AnalyticAt ℂ (P p) z :=
    analyticAt_const.div (analyticAt_id.sub analyticAt_const) (sub_ne_zero.mpr h)
  have hsumA (T : Finset ℂ) (z : ℂ) (hz : z ∉ T) : AnalyticAt ℂ (fun y => ∑ p ∈ T, P p y) z :=
    Finset.analyticAt_fun_sum _ (fun p hp => hpA p z (fun h => hz (h ▸ hp)))
  have hOutside (z : ℂ) (hz : z ∉ S) : f z = G z + ∑ p ∈ S, P p z := by simp [G, hz]
  have hG : ∀ z ∈ R, AnalyticAt ℂ G z := by
    intro z hz
    by_cases hzS : z ∈ S
    · let A (s : ℂ) := g z s - ∑ p ∈ S.erase z, P p s
      have hA : AnalyticAt ℂ A z := (hg z hzS).sub (hsumA _ _ (Finset.notMem_erase _ _))
      refine hA.congr ?_
      have hAvoid : ∀ᶠ s in 𝓝 z, s ∉ S.erase z :=
        (S.erase z).finite_toSet.isClosed.isOpen_compl.mem_nhds (Finset.notMem_erase _ _)
      filter_upwards [eventually_nhdsWithin_iff.mp (hfe z hzS), hAvoid] with s hs hsAvoid
      by_cases hsz : s = z
      · subst s; simp [A, G, hzS]
      · have hsS : s ∉ S := fun hm => hsAvoid (Finset.mem_erase.mpr ⟨hsz, hm⟩)
        simp only [G, A, ite_eq_right hsS]
        rw [hs hsz, ← Finset.add_sum_erase S _ hzS]
        dsimp only [P]
        ring
    · have hA : AnalyticAt ℂ (fun z => f z - ∑ p ∈ S, P p z) z := (hF z hz hzS).sub (hsumA S z hzS)
      refine hA.congr ?_
      filter_upwards [S.finite_toSet.isClosed.isOpen_compl.mem_nhds hzS] with s hs
      simp only [G, ite_eq_right (show s ∉ S from hs)]
  have hCauchy : rectangleIntegral G a b c d = 0 := by
    have hDiff : DifferentiableOn ℂ G (uIcc a b ×ℂ uIcc c d) := by
      rw [uIcc_of_le hab.le, uIcc_of_le hcd.le]
      exact fun z hz => (hG z hz).differentiableAt.differentiableWithinAt
    simpa only [Complex.ofReal_re, rectangleIntegral, smul_eq_mul] using
      integral_boundary_rect_eq_zero_of_differentiableOn G (⟨a, c⟩ : ℂ) (⟨b, d⟩ : ℂ) hDiff
  have hLine {x y : ℝ} {l : ℝ → ℂ} (hl : Continuous l)
      (hm : ∀ t ∈ uIcc x y, l t ∈ R ∧ l t ∉ S) :
      (∫ t in x..y, f (l t)) = (∫ t in x..y, G (l t)) +
        ∑ p ∈ S, r p * ∫ t in x..y, (l t - p)⁻¹ := by
    have hEq (t : ℝ) (ht : t ∈ uIcc x y) := hOutside (l t) (hm t ht).2
    have hIntG : IntervalIntegrable (fun t => G (l t)) volume x y :=
      (continuousOn_of_forall_continuousAt (fun t ht => (hG _ (hm t ht).1).continuousAt.comp hl.continuousAt)).intervalIntegrable
    have hContP (p : ℂ) (hp : p ∈ S) : ContinuousOn (fun t => P p (l t)) (uIcc x y) :=
      continuousOn_of_forall_continuousAt (fun t ht =>
        (hpA p (l t) (fun he => (hm t ht).2 (he ▸ hp))).continuousAt.comp hl.continuousAt)
    have hIntP (p : ℂ) (hp : p ∈ S) : IntervalIntegrable (fun t => P p (l t)) volume x y :=
      (hContP p hp).intervalIntegrable
    have hIntSum : IntervalIntegrable (fun t => ∑ p ∈ S, P p (l t)) volume x y :=
      (continuousOn_finsetSum _ hContP).intervalIntegrable
    rw [intervalIntegral.integral_congr hEq, intervalIntegral.integral_add hIntG hIntSum,
      intervalIntegral.integral_finsetSum hIntP]
    simp_rw [P, div_eq_mul_inv, intervalIntegral.integral_const_mul]
  have hlo (t : ℝ) (ht : t ∈ uIcc a b) : (t : ℂ) + c * I ∈ R ∧ (t : ℂ) + c * I ∉ S := by
    rw [uIcc_of_le hab.le] at ht
    exact ⟨by simp [R, Complex.mem_reProdIm, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
      ht.1, ht.2, hcd.le], fun hp => by simpa [Complex.add_im, Complex.mul_im] using (hS _ hp).2.2.1⟩
  have hhi (t : ℝ) (ht : t ∈ uIcc a b) : (t : ℂ) + d * I ∈ R ∧ (t : ℂ) + d * I ∉ S := by
    rw [uIcc_of_le hab.le] at ht
    exact ⟨by simp [R, Complex.mem_reProdIm, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
      ht.1, ht.2, hcd.le], fun hp => by simpa [Complex.add_im, Complex.mul_im] using (hS _ hp).2.2.2⟩
  have hright (t : ℝ) (ht : t ∈ uIcc c d) : (b : ℂ) + t * I ∈ R ∧ (b : ℂ) + t * I ∉ S := by
    rw [uIcc_of_le hcd.le] at ht
    exact ⟨by simp [R, Complex.mem_reProdIm, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
      ht.1, ht.2, hab.le], fun hp => by simpa [Complex.add_re, Complex.mul_re] using (hS _ hp).2.1⟩
  have hleft (t : ℝ) (ht : t ∈ uIcc c d) : (a : ℂ) + t * I ∈ R ∧ (a : ℂ) + t * I ∉ S := by
    rw [uIcc_of_le hcd.le] at ht
    exact ⟨by simp [R, Complex.mem_reProdIm, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
      ht.1, ht.2, hab.le], fun hp => by simpa [Complex.add_re, Complex.mul_re] using (hS _ hp).1⟩
  have hExpand : rectangleIntegral f a b c d = rectangleIntegral G a b c d +
      ∑ p ∈ S, r p * rectangleIntegral (fun z => (z - p)⁻¹) a b c d := by
    unfold rectangleIntegral
    rw [hLine (by fun_prop) hlo, hLine (by fun_prop) hhi, hLine (by fun_prop) hright, hLine (by fun_prop) hleft]
    have h (p : ℂ) : r p * ((∫ t : ℝ in a..b, (t + c * I - p)⁻¹) -
        (∫ t : ℝ in a..b, (t + d * I - p)⁻¹) + I * (∫ t : ℝ in c..d, (b + t * I - p)⁻¹) -
        I * (∫ t : ℝ in c..d, (a + t * I - p)⁻¹)) =
        r p * (∫ t : ℝ in a..b, (t + c * I - p)⁻¹) - r p * (∫ t : ℝ in a..b, (t + d * I - p)⁻¹) +
        I * (r p * ∫ t : ℝ in c..d, (b + t * I - p)⁻¹) - I * (r p * ∫ t : ℝ in c..d, (a + t * I - p)⁻¹) := by ring
    simp only [h, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum]
    ring
  rw [hExpand, hCauchy, zero_add, Finset.mul_sum]
  refine Finset.sum_congr rfl fun p hp => ?_
  obtain ⟨h₁, h₂, h₃, h₄⟩ := hS p hp
  rw [rectangleIntegral_inv h₁ h₂ h₃ h₄]
  ring
/-- Split the local logarithmic derivative into its zero-order pole and an analytic remainder. -/
private theorem local_logDerivative_dirichletOrder {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (p : ℂ) :
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g p ∧
      ∀ᶠ s in 𝓝[≠] p, entireDirichletL χ s ≠ 0 ∧
        logDeriv (entireDirichletL χ) s = (analyticOrderNatAt (entireDirichletL χ) p : ℂ) / (s - p) + g s := by
  let L := entireDirichletL χ
  let n := analyticOrderNatAt L p
  have hL : AnalyticAt ℂ L p := New.analyticAt_entireL χ p
  have hn : analyticOrderAt L p ≠ ⊤ := New.analyticOrderAt_entireL_ne_top χ p
  obtain ⟨g, hg, hgn, hL_eq⟩ := hL.analyticOrderAt_ne_top.mp hn
  have hEq : L =ᶠ[𝓝 p] (fun s => (s - p) ^ n * g s) := by
    simpa only [smul_eq_mul] using hL_eq
  refine ⟨logDeriv g, hg.deriv.div hg hgn, ?_⟩
  filter_upwards [nhdsWithin_le_nhds hEq, nhdsWithin_le_nhds hEq.deriv,
    nhdsWithin_le_nhds (hg.continuousAt.eventually_ne hgn),
    nhdsWithin_le_nhds hg.eventually_analyticAt, self_mem_nhdsWithin] with s he hde hg' hga (hsp : s ≠ p)
  have hnz := sub_ne_zero.mpr hsp
  have hnz' : ((fun t : ℂ => (t - p) ^ n) s) ≠ 0 := pow_ne_zero _ hnz
  refine ⟨?_, ?_⟩
  · change L s ≠ 0
    rw [he]
    exact mul_ne_zero hnz' hg'
  change logDeriv L s = _
  rw [logDeriv_apply]
  rw [hde, he]
  rw [← logDeriv_apply, logDeriv_fun_mul (f := fun t : ℂ => (t - p) ^ n) s hnz' hg'
    ((differentiableAt_id.sub_const p).pow _) hga.differentiableAt,
    logDeriv_fun_pow (f := fun t : ℂ => t - p) (differentiableAt_id.sub_const p)]
  simp [logDeriv_apply, L, n, div_eq_mul_inv]
/-- Describe the pole of the negative logarithmic derivative, allowing for the principal character at one. -/
private theorem negative_logDerivative_dirichlet_pole {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (p : ℂ) :
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g p ∧
      ∀ᶠ s in 𝓝[≠] p, -(logDeriv χ.LFunction s) =
        (((if χ = 1 ∧ p = 1 then 1 else 0) : ℂ) - (analyticOrderNatAt (entireDirichletL χ) p : ℂ)) /
          (s - p) + g s := by
  obtain ⟨g, hg, h⟩ := local_logDerivative_dirichletOrder χ p
  let a : ℂ := if χ = 1 then 1 else 0
  have hs₁ : ∀ᶠ s in 𝓝[≠] p, s ≠ 1 := by
    by_cases hp₁ : p = 1
    · subst p; exact self_mem_nhdsWithin
    · exact nhdsWithin_le_nhds (isOpen_ne.mem_nhds hp₁)
  have hL : ∀ᶠ s in 𝓝[≠] p, a / (s - 1) - logDeriv (entireDirichletL χ) s = -logDeriv χ.LFunction s := by
    filter_upwards [h, hs₁] with s hs h₁
    have hsL : χ.LFunction s ≠ 0 := by
      intro hz
      exact hs.1 (by rw [entireDirichletL_apply_of_ne_one χ h₁, hz, mul_zero])
    rw [entireDirichletL_logDeriv_eq χ hsL (.inr h₁), regularLogDerivative]
    by_cases hχ : χ = 1 <;> simp [a, hχ, sub_eq_add_neg]
  by_cases hp₁ : p = 1
  · subst p
    refine ⟨-g, hg.neg, ?_⟩
    filter_upwards [h, hL] with s hs he
    rw [← he, hs.2, sub_div]
    simp only [and_true, Pi.neg_apply, a]
    ring
  · let G : ℂ → ℂ := fun s => a / (s - 1) - g s
    have hG : AnalyticAt ℂ G p := (analyticAt_const.div (analyticAt_id.sub analyticAt_const) (sub_ne_zero.mpr hp₁)).sub hg
    refine ⟨G, hG, ?_⟩
    filter_upwards [h, hL] with s hs he
    rw [← he, hs.2]
    simp only [G, hp₁, and_false, ite_false, zero_sub, neg_div]
    ring
/-- The Mellin kernel Γ(s) z^(−s) for Laplace inversion. -/
private def laplaceKernel (z s : ℂ) : ℂ := Complex.Gamma s * z ^ (-s)
/-- The Laplace kernel is analytic in the spectral variable in the right half-plane. -/
private theorem laplaceKernel_analyticAt {z p : ℂ} (hz : z ≠ 0) (hp : 0 < p.re) :
    AnalyticAt ℂ (laplaceKernel z) p := by
  have hg : AnalyticAt ℂ Complex.Gamma p := by
    apply Complex.analyticAt_iff_eventually_differentiableAt.mpr
    filter_upwards [(Complex.isOpen_re_gt 0).mem_nhds hp] with s hs
    apply Complex.differentiableAt_Gamma
    intro n h
    have h' := congrArg Complex.re h
    simp only [Complex.neg_re, Complex.natCast_re] at h'
    exact (not_le_of_gt hs) (h' ▸ neg_nonpos.mpr (Nat.cast_nonneg _))
  unfold laplaceKernel
  simp_rw [Complex.cpow_def_of_ne_zero hz]
  exact hg.mul ((analyticAt_const.mul analyticAt_id.neg).cexp)

/-- The residue of the full Dirichlet Laplace integrand, with the principal pole included. -/
theorem dirichletLaplace_local_pole {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) {z p : ℂ}
    (hz : z ≠ 0) (hp : 0 < p.re) :
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g p ∧
      ∀ᶠ s in 𝓝[≠] p, -(logDeriv χ.LFunction s) * Complex.Gamma s * z ^ (-s) =
        (((if χ = 1 ∧ p = 1 then 1 else 0) : ℂ) - (analyticOrderNatAt (entireDirichletL χ) p : ℂ)) *
          Complex.Gamma p * z ^ (-p) / (s - p) + g s := by
  obtain ⟨g, hg, h⟩ := negative_logDerivative_dirichlet_pole χ p
  let c : ℂ := (if χ = 1 ∧ p = 1 then 1 else 0) - (analyticOrderNatAt (entireDirichletL χ) p : ℂ)
  let W := laplaceKernel z
  have hW : AnalyticAt ℂ W p := laplaceKernel_analyticAt hz hp
  let G : ℂ → ℂ := fun s => c * dslope W p s + g s * W s
  have hSlope : AnalyticAt ℂ (dslope W p) p := by
    obtain ⟨w, hw⟩ := hW
    exact ⟨_, hw.has_fpower_series_dslope_fslope⟩
  refine ⟨G, (analyticAt_const.mul hSlope).add (hg.mul hW), ?_⟩
  filter_upwards [h, self_mem_nhdsWithin] with s hs (hsp : s ≠ p)
  change -(logDeriv χ.LFunction s) * Complex.Gamma s * z ^ (-s) =
    c * Complex.Gamma p * z ^ (-p) / (s - p) + G s
  have hsp' := sub_ne_zero.mpr hsp
  rw [show -(logDeriv χ.LFunction s) * Complex.Gamma s * z ^ (-s) =
    -(logDeriv χ.LFunction s) * W s by simp [W, laplaceKernel, mul_assoc]]
  dsimp only [G]
  rw [hs, dslope_of_ne _ hsp, slope_def_field]
  change _ = c * Complex.Gamma p * z ^ (-p) / (s - p) + _
  have hWp : W p = Complex.Gamma p * z ^ (-p) := rfl
  rw [mul_assoc c, ← hWp]
  field_simp [hsp']
  ring
/-- The Dirichlet Laplace integrand is analytic away from zeros and the principal pole. -/
private theorem dirichletLaplace_analyticAt {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) {z p : ℂ}
    (hz : z ≠ 0) (hp : 0 < p.re) (hL : entireDirichletL χ p ≠ 0) (hpole : χ ≠ 1 ∨ p ≠ 1) :
    AnalyticAt ℂ (fun s => -(logDeriv χ.LFunction s) * Complex.Gamma s * z ^ (-s)) p := by
  have hLana : AnalyticAt ℂ χ.LFunction p := by
    rcases hpole with hχ | hp₁
    · exact (χ.differentiable_LFunction hχ).analyticAt p
    · apply Complex.analyticAt_iff_eventually_differentiableAt.mpr
      filter_upwards [isOpen_ne.mem_nhds hp₁] with s hs
      exact χ.differentiableAt_LFunction s (.inl hs)
  have hLne : χ.LFunction p ≠ 0 := by
    intro hf
    apply hL
    rcases hpole with hχ | hp₁
    · simpa [entireDirichletL, hχ] using hf
    · simp [entireDirichletL_apply_of_ne_one χ hp₁, hf]
  have h := ((hLana.deriv.div hLana hLne).neg).mul (laplaceKernel_analyticAt hz hp)
  have he : (-(deriv χ.LFunction / χ.LFunction) * laplaceKernel z) =
      (fun s => -(logDeriv χ.LFunction s) * Complex.Gamma s * z ^ (-s)) := by
    funext s
    simp [logDeriv_apply, laplaceKernel, mul_assoc]
  exact he ▸ h

/-- Finite contour shift for the Dirichlet Laplace weight. The rectangle contains only the points
listed in `S` at which the entire (L)-function vanishes or the principal pole is present. -/
theorem dirichletLaplace_rectangle {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) {z : ℂ}
    (hz : z ≠ 0) {a b c d : ℝ} (ha : 0 < a) (hab : a < b) (hcd : c < d) (S : Finset ℂ)
    (hS : ∀ p ∈ S, a < p.re ∧ p.re < b ∧ c < p.im ∧ p.im < d)
    (hOff : ∀ p ∈ Icc a b ×ℂ Icc c d, p ∉ S → entireDirichletL χ p ≠ 0 ∧ (χ ≠ 1 ∨ p ≠ 1)) :
    rectangleIntegral (fun s => -(logDeriv χ.LFunction s) * Complex.Gamma s * z ^ (-s)) a b c d =
      2 * Real.pi * Complex.I * ∑ p ∈ S,
        (((if χ = 1 ∧ p = 1 then 1 else 0) : ℂ) - (analyticOrderNatAt (entireDirichletL χ) p : ℂ)) *
          Complex.Gamma p * z ^ (-p) := by
  apply rectangleIntegral_eq_sum_simple_residues hab hcd S _ hS
  · intro p hp hpS
    have hRe := (Complex.mem_reProdIm.mp hp).1.1
    obtain ⟨hL, hpole⟩ := hOff p hp hpS
    exact dirichletLaplace_analyticAt χ hz (ha.trans_le hRe) hL hpole
  · exact fun p hp => dirichletLaplace_local_pole χ hz (ha.trans (hS p hp).1)
/-- Removing the principal pole preserves the multiplicity of a nontrivial zero. -/
private theorem entireDirichletL_order_nontrivial {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    (ρ : nontrivialZeros χ) :
    analyticOrderNatAt (entireDirichletL χ) ρ = analyticOrderNatAt χ.LFunction ρ := by
  have hne : (ρ : ℂ) ≠ 1 := by
    intro he
    have h := ρ.property.2.1
    rw [he, Complex.one_re] at h
    exact (lt_irrefl _) h
  by_cases hχ : χ = 1
  · have hA : AnalyticAt ℂ χ.LFunction ρ := by
      apply Complex.analyticAt_iff_eventually_differentiableAt.mpr
      filter_upwards [isOpen_ne.mem_nhds hne] with s hs
      exact χ.differentiableAt_LFunction s (.inl hs)
    have hEq : entireDirichletL χ =ᶠ[𝓝 (ρ : ℂ)] (fun s => s - 1) * χ.LFunction := by
      filter_upwards [isOpen_ne.mem_nhds hne] with s hs
      simpa [hχ] using entireDirichletL_apply_of_ne_one χ hs
    have hFac : AnalyticAt ℂ (fun s : ℂ => s - 1) (ρ : ℂ) := analyticAt_id.sub analyticAt_const
    unfold analyticOrderNatAt
    rw [analyticOrderAt_congr hEq, analyticOrderAt_mul hFac hA,
      hFac.analyticOrderAt_eq_zero.mpr (sub_ne_zero.mpr hne), zero_add]
  · simp [entireDirichletL, hχ]

/-- The finite shifted rectangle for the Laplace weight, with its actual zero sum. -/
theorem twistedMangoldt_truncatedContour (hGRH : DirichletLZerosOnLine) (x : Scale)
    (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (β : ℝ) {σ c d : ℝ}
    (hσ₀ : 0 < σ) (hσ : σ < 1 / 2) (hc : c < 0) (hd : 0 < d)
    (hBoundary : ∀ ρ : nontrivialZeros χ, (ρ : ℂ).im ≠ c ∧ (ρ : ℂ).im ≠ d)
    (S : Finset (nontrivialZeros χ))
    (hMem : ∀ ρ : nontrivialZeros χ, ρ ∈ S ↔ c < (ρ : ℂ).im ∧ (ρ : ℂ).im < d) :
    rectangleIntegral (fun s => -(logDeriv χ.LFunction s) * Complex.Gamma s * (laplaceZ x β) ^ (-s))
        σ 2 c d =
      2 * Real.pi * Complex.I * ((if χ = 1 then (laplaceZ x β)⁻¹ else 0) -
        ∑ ρ ∈ S, laplaceZeroTerms x χ β ρ) := by
  classical
  let z := laplaceZ x β
  have hz : z ≠ 0 := by
    intro h
    have hZ : z.re = x.X⁻¹ := laplaceZ_re x β
    rw [h, Complex.zero_re] at hZ
    exact (inv_ne_zero (zero_lt_two.trans_le x.two_le).ne') hZ.symm
  let E : nontrivialZeros χ ↪ ℂ := ⟨Subtype.val, Subtype.val_injective⟩
  let Q := S.map E
  let P := if χ = 1 then insert (1 : ℂ) Q else Q
  have hOne : (1 : ℂ) ∉ Q := by
    intro hm
    obtain ⟨ρ, _, he⟩ := Finset.mem_map.mp hm
    have h := ρ.property.2.1
    change (ρ : ℂ) = 1 at he
    rw [he, Complex.one_re] at h
    exact (lt_irrefl _) h
  have hQ (s : ℂ) (hs : s ∈ Q) : σ < s.re ∧ s.re < 2 ∧ c < s.im ∧ s.im < d := by
    obtain ⟨ρ, hρ, rfl⟩ := Finset.mem_map.mp hs
    have he : (ρ : ℂ).re = 1 / 2 := hGRH q χ ρ ρ.property.1 ρ.property.2.1 ρ.property.2.2
    have ⟨h₁, h₂⟩ := (hMem ρ).mp hρ
    change σ < (ρ : ℂ).re ∧ (ρ : ℂ).re < 2 ∧ c < (ρ : ℂ).im ∧ (ρ : ℂ).im < d
    rw [he]
    exact ⟨hσ, by norm_num, h₁, h₂⟩
  have hP (s : ℂ) (hs : s ∈ P) : σ < s.re ∧ s.re < 2 ∧ c < s.im ∧ s.im < d := by
    by_cases hχ : χ = 1
    · have hs' : s ∈ insert 1 Q := by simpa [P, hχ] using hs
      rcases Finset.mem_insert.mp hs' with rfl | hmem
      · simp only [Complex.one_re, Complex.one_im]
        exact ⟨hσ.trans (by norm_num), by norm_num, hc, hd⟩
      · exact hQ _ hmem
    · exact hQ s (by simpa [P, hχ] using hs)
  have hOff (s : ℂ) (hs : s ∈ Icc σ 2 ×ℂ Icc c d) (hsP : s ∉ P) :
      entireDirichletL χ s ≠ 0 ∧ (χ ≠ 1 ∨ s ≠ 1) := by
    have hsQ : s ∉ Q := by
      intro hz
      apply hsP
      by_cases hχ : χ = 1
      · simp [P, hχ, hz]
      · simp [P, hχ, hz]
    have hS := Complex.mem_reProdIm.mp hs
    constructor
    · by_cases hRe : 1 ≤ s.re
      · exact New.entireL_ne_zero χ hRe
      · have hRe' : s.re < 1 := lt_of_not_ge hRe
        have hs₁ : s ≠ 1 := by
          intro h
          rw [h, Complex.one_re] at hRe'
          exact (lt_irrefl _) hRe'
        intro hVan
        rw [entireDirichletL_apply_of_ne_one χ hs₁, mul_eq_zero] at hVan
        have hFactor : (if χ = 1 then s - 1 else 1) ≠ 0 := by
          split_ifs <;> simp_all [sub_ne_zero]
        have hz0 := hVan.resolve_left hFactor
        let ρ : nontrivialZeros χ := ⟨s, hσ₀.trans_le hS.1.1, hRe', hz0⟩
        have hIm := hBoundary ρ
        have hm : ρ ∈ S := (hMem ρ).mpr
          ⟨lt_of_le_of_ne hS.2.1 hIm.1.symm, lt_of_le_of_ne hS.2.2 hIm.2⟩
        exact hsQ (Finset.mem_map.mpr ⟨ρ, hm, rfl⟩)
    · by_cases hχ : χ = 1
      · right
        intro h
        apply hsP
        simp [P, hχ, h]
      · exact Or.inl hχ
  obtain h := dirichletLaplace_rectangle χ hz hσ₀ (hσ.trans (by norm_num)) (hc.trans hd) P hP hOff
  change rectangleIntegral (fun s => -(logDeriv χ.LFunction s) * Complex.Gamma s * z ^ (-s)) σ 2 c d = _
  rw [h]
  let r (p : ℂ) := (((if χ = 1 ∧ p = 1 then 1 else 0) : ℂ) -
    (analyticOrderNatAt (entireDirichletL χ) p : ℂ)) * Complex.Gamma p * z ^ (-p)
  have hS' : (∑ p ∈ Q, r p) = -∑ ρ ∈ S, laplaceZeroTerms x χ β ρ := by
    rw [Finset.sum_map, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun ρ hρ => ?_
    have hne : (ρ : ℂ) ≠ 1 := fun hs => hOne (Finset.mem_map.mpr ⟨ρ, hρ, hs⟩)
    change r (ρ : ℂ) = -laplaceZeroTerms x χ β ρ
    simp [r, hne, entireDirichletL_order_nontrivial χ ρ, laplaceZeroTerms, z]
  have hr1 : χ = 1 → r 1 = z⁻¹ := by
    intro hχ
    have h0 : analyticOrderNatAt (entireDirichletL χ) 1 = 0 :=
      (New.analyticOrderNatAt_entireL_eq_zero_iff χ 1).mpr (New.entireL_ne_zero χ (by simp))
    dsimp only [r]
    rw [ite_eq_left ⟨hχ, rfl⟩, h0]
    simp [Complex.Gamma_one, Complex.cpow_neg_one]
  change _ * (∑ p ∈ P, r p) = _
  by_cases hχ : χ = 1
  · simp only [P, hχ, ite_true, Finset.sum_insert hOne, hr1 hχ, hS', sub_eq_add_neg, z]
  · simp only [P, hχ, ite_false, hS', zero_sub]

end

section

open Filter Topology Metric
/-- There are finitely many nontrivial zeros below any given absolute height. -/
private theorem finite_zeros_height {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (T : ℝ) : {ρ : nontrivialZeros χ | |(ρ : ℂ).im| ≤ T}.Finite := by
  let N := (⌈T⌉ : ℤ)
  let B := Finset.Icc (-N - 1) N
  have hC : (⋃ k ∈ (B : Set ℤ), ((Subtype.val : nontrivialZeros χ → ℂ) ⁻¹' zeroWindow χ (k : ℝ))).Finite :=
    Set.Finite.biUnion (Finset.finite_toSet B) fun k _ =>
      (zeroWindow_finite χ k).preimage Subtype.val_injective.injOn
  apply hC.subset
  intro ρ hρ
  have hρ' : |(ρ : ℂ).im| ≤ T := hρ
  let k := ⌊(ρ : ℂ).im⌋
  have hTr : T ≤ (N : ℝ) := Int.le_ceil T
  have h₁ := Int.floor_le (ρ : ℂ).im
  have h₂ := Int.lt_floor_add_one (ρ : ℂ).im
  have hk : k ∈ B := by
    obtain ⟨hl, hu⟩ := abs_le.mp hρ'
    apply Finset.mem_Icc.mpr
    constructor
    · have h : ((-N - 1 : ℤ) : ℝ) ≤ (k : ℝ) := by
        push_cast
        linarith only [hTr, h₂, hl]
      exact_mod_cast h
    · exact_mod_cast h₁.trans (hu.trans hTr)
  exact Set.mem_iUnion.mpr ⟨k, Set.mem_iUnion.mpr ⟨hk, ρ.property,
    abs_le.mpr ⟨by linarith only [h₁], by linarith only [h₂]⟩⟩⟩
/-- Parameterization of the right Mellin integration line Re s = 2. -/
private def rightMellinLine (t : ℝ) : ℂ := 2 + (t : ℂ) * Complex.I
/-- The right Mellin line has constant real part two. -/
@[simp] private theorem rightMellinLine_re (t : ℝ) : (rightMellinLine t).re = 2 := by
  norm_num [rightMellinLine, Complex.add_re, Complex.mul_re]
/-- The parameter on the right Mellin line is its imaginary part. -/
@[simp] private theorem rightMellinLine_im (t : ℝ) : (rightMellinLine t).im = t := by
  norm_num [rightMellinLine, Complex.add_im, Complex.mul_im]
/-- Gamma varies continuously along the right Mellin line. -/
private theorem continuous_gamma_rightMellinLine : Continuous (fun t => Complex.Gamma (rightMellinLine t)) := by
  have hLine : Continuous rightMellinLine := by unfold rightMellinLine; fun_prop
  refine continuous_iff_continuousAt.mpr fun t => ((Complex.differentiableAt_Gamma _ ?_).continuousAt.comp
    hLine.continuousAt)
  intro n h
  have he := congrArg Complex.re h
  simp only [rightMellinLine_re, Complex.neg_re, Complex.natCast_re] at he
  have hn := Nat.cast_nonneg (α := ℝ) n
  linarith only [he, hn]
/-- Bound gamma on the right Mellin line by a polynomial times an exponentially decreasing function. -/
private theorem gamma_rightMellinLine_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ t : ℝ,
      ‖Complex.Gamma (rightMellinLine t)‖ ≤
        C * (1 + |t|) ^ 2 * Real.exp (-Real.pi * |t| / 2) := by
  obtain ⟨A, hA, hA'⟩ := gamma_verticalStrip_bound 2 2
  obtain ⟨B, hB⟩ := isCompact_Icc.exists_bound_of_continuousOn
    continuous_gamma_rightMellinLine.continuousOn (s := Icc (-1 : ℝ) 1)
  let C := max A (max 0 B * Real.exp (Real.pi / 2))
  refine ⟨C, hA.trans_le (le_max_left _ _), ?_⟩
  intro t
  by_cases ht : 1 ≤ |t|
  · have hPow : (1 + |t|) ^ (2 - 1 / 2 : ℝ) ≤ (1 + |t|) ^ (2 : ℕ) := by
      rw [← Real.rpow_natCast]
      exact Real.rpow_le_rpow_of_exponent_le (by linarith only [abs_nonneg t]) (by norm_num)
    have h := hA' (rightMellinLine t) (by simp) (by simpa using ht)
    simp only [rightMellinLine_re, rightMellinLine_im] at h
    exact h.trans (mul_le_mul_of_nonneg_right (mul_le_mul (le_max_left _ _) hPow (by positivity) (by positivity))
      (Real.exp_pos _).le)
  · have ht' : |t| ≤ 1 := (lt_of_not_ge ht).le
    have h := hB t (abs_le.mp ht')
    have hP : 1 ≤ (1 + |t|) ^ (2 : ℕ) := one_le_pow₀ (by linarith only [abs_nonneg t])
    have hE : 1 ≤ Real.exp (Real.pi / 2) * Real.exp (-Real.pi * |t| / 2) := by
      rw [← Real.exp_add]
      apply Real.one_le_exp_iff.mpr
      nlinarith only [mul_le_mul_of_nonneg_left ht' Real.pi_pos.le]
    calc
      _ ≤ max 0 B := h.trans (le_max_right _ _)
      _ ≤ max 0 B * ((1 + |t|) ^ 2 * (Real.exp (Real.pi / 2) * Real.exp (-Real.pi * |t| / 2))) :=
        le_mul_of_one_le_right (le_max_left _ _) (one_le_mul_of_one_le_of_one_le hP hE)
      _ = (max 0 B * Real.exp (Real.pi / 2)) * (1 + |t|) ^ 2 * Real.exp (-Real.pi * |t| / 2) := by ring
      _ ≤ _ := by gcongr; exact le_max_right _ _
/-- A fixed polynomial weight times exponential decay in the absolute height is integrable. -/
private theorem integrable_poly_exp_neg_abs (k : ℕ) {d : ℝ} (hd : 0 < d) :
    Integrable (fun t : ℝ => (1 + |t|) ^ k * Real.exp (-d * |t|)) := by
  let δ := d / 2
  have hδ : 0 < δ := by dsimp only [δ]; positivity
  let g (t : ℝ) := Real.exp (-δ * |t|)
  have hpos : IntegrableOn g (Ioi 0) := (integrableOn_exp_mul_Ioi (show -δ < 0 from neg_neg_of_pos hδ) 0).congr_fun
    (fun t ht => by simp [g, abs_of_pos (mem_Ioi.mp ht)]) measurableSet_Ioi
  have hneg : IntegrableOn g (Iic 0) := (integrableOn_exp_mul_Iic hδ 0).congr_fun
    (fun t ht => by simp [g, abs_of_nonpos (mem_Iic.mp ht)]) measurableSet_Iic
  have hg : Integrable g := by
    have h := hneg.union hpos
    rw [Iic_union_Ioi, integrableOn_univ] at h
    exact h
  let C : ℝ := (k.factorial : ℝ) / δ ^ k * Real.exp δ
  refine (hg.const_mul C).mono' (by fun_prop) (Eventually.of_forall fun t => ?_)
  rw [Real.norm_of_nonneg (by positivity)]
  have hu₀ : 0 ≤ δ * (1 + |t|) := by positivity
  have hE := Real.pow_div_factorial_le_exp (δ * (1 + |t|)) hu₀ k
  rw [mul_pow, div_le_iff₀ (by exact_mod_cast Nat.factorial_pos k)] at hE
  have hPow : (1 + |t|) ^ k ≤ (k.factorial : ℝ) / δ ^ k * Real.exp (δ * (1 + |t|)) := by
    have he : (k.factorial : ℝ) / δ ^ k * Real.exp (δ * (1 + |t|)) =
        (Real.exp (δ * (1 + |t|)) * (k.factorial : ℝ)) / δ ^ k := by ring
    rw [he]
    exact (le_div_iff₀ (pow_pos hδ k)).mpr (by simpa [mul_comm] using hE)
  calc
    _ ≤ ((k.factorial : ℝ) / δ ^ k * Real.exp (δ * (1 + |t|))) * Real.exp (-d * |t|) :=
      mul_le_mul_of_nonneg_right hPow (Real.exp_pos _).le
    _ = C * g t := by
      dsimp only [C, g]
      rw [mul_assoc, ← Real.exp_add, mul_assoc, ← Real.exp_add]
      congr 2
      dsimp only [δ]
      ring
/-- Gamma kernel on Re s = 2 in the logarithmic Laplace variable w. -/
private def gammaLogKernel (w : ℂ) (t : ℝ) : ℂ :=
  Complex.Gamma (rightMellinLine t) * Complex.exp (-(rightMellinLine t) * w)
/-- The logarithmic gamma kernel is continuous in the height. -/
private theorem continuous_gammaLogKernel (w : ℂ) : Continuous (gammaLogKernel w) :=
  continuous_gamma_rightMellinLine.mul (by unfold rightMellinLine; fun_prop)
/-- Bound the logarithmic gamma kernel with decay rate π/2 − |Im w|. -/
private theorem norm_gammaLogKernel_le {C : ℝ}
    (hC : ∀ t : ℝ, ‖Complex.Gamma (rightMellinLine t)‖ ≤
      C * (1 + |t|) ^ 2 * Real.exp (-Real.pi * |t| / 2)) (w : ℂ) (t : ℝ) :
    ‖gammaLogKernel w t‖ ≤ C * Real.exp (-2 * w.re) *
      ((1 + |t|) ^ 2 * Real.exp (-(Real.pi / 2 - |w.im|) * |t|)) := by
  have he : ‖Complex.exp (-(rightMellinLine t) * w)‖ = Real.exp (-2 * w.re + t * w.im) := by
    rw [Complex.norm_exp]
    simp [rightMellinLine, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im, sub_eq_add_neg]
  have hu : t * w.im ≤ |w.im| * |t| := by
    simpa only [abs_mul, mul_comm] using le_abs_self (t * w.im)
  have hE : Real.exp (-2 * w.re + t * w.im) ≤ Real.exp (-2 * w.re + |w.im| * |t|) := by
    exact Real.exp_le_exp.mpr (add_le_add_right hu _)
  have hh : 0 ≤ C * (1 + |t|) ^ 2 * Real.exp (-Real.pi * |t| / 2) :=
    (norm_nonneg _).trans (hC t)
  rw [gammaLogKernel, norm_mul, he]
  calc
    _ ≤ (C * (1 + |t|) ^ 2 * Real.exp (-Real.pi * |t| / 2)) *
        Real.exp (-2 * w.re + |w.im| * |t|) := mul_le_mul (hC _) hE (by positivity) hh
    _ = _ := by
      rw [Real.exp_add, mul_assoc, mul_left_comm (Real.exp (-Real.pi * |t| / 2)), ← mul_assoc,
        ← Real.exp_add]
      have h : -Real.pi * |t| / 2 + |w.im| * |t| = -(Real.pi / 2 - |w.im|) * |t| := by ring
      rw [h]
      ring
/-- The logarithmic gamma kernel is integrable inside the strip |Im w| < π/2. -/
private theorem integrable_gammaLogKernel (w : ℂ) (hw : |w.im| < Real.pi / 2) : Integrable (gammaLogKernel w) := by
  obtain ⟨C, _, hC⟩ := gamma_rightMellinLine_bound
  exact ((integrable_poly_exp_neg_abs 2 (sub_pos.mpr hw)).const_mul (C * Real.exp (-2 * w.re))).mono'
    (continuous_gammaLogKernel w).aestronglyMeasurable (Eventually.of_forall (norm_gammaLogKernel_le hC w))
/-- The logarithmic gamma integral is analytic on the strip |Im w| < π/2. -/
private theorem analyticOnNhd_gammaLogIntegral :
    AnalyticOnNhd ℂ (fun w => ∫ t : ℝ, gammaLogKernel w t) {w | |w.im| < Real.pi / 2} := by
  let U : Set ℂ := {w | |w.im| < Real.pi / 2}
  have hU : IsOpen U := isOpen_lt Complex.continuous_im.abs continuous_const
  apply DifferentiableOn.analyticOnNhd _ hU
  intro w hw
  apply DifferentiableAt.differentiableWithinAt
  have hw' : |w.im| < Real.pi / 2 := hw
  obtain ⟨C, hC, hΓ⟩ := gamma_rightMellinLine_bound
  let δ := (Real.pi / 2 - |w.im|) / 2
  have hδ : 0 < δ := by dsimp only [δ]; positivity
  let D (v : ℂ) (t : ℝ) := gammaLogKernel v t * (-(rightMellinLine t))
  let E (t : ℝ) := (2 * C * Real.exp (-2 * (w.re - δ))) *
    ((1 + |t|) ^ 3 * Real.exp (-δ * |t|))
  have hE : Integrable E := (integrable_poly_exp_neg_abs 3 hδ).const_mul _
  have hm : ∀ v, AEStronglyMeasurable (gammaLogKernel v) volume := fun v =>
    (continuous_gammaLogKernel v).aestronglyMeasurable
  have hm' : AEStronglyMeasurable (D w) volume :=
    ((continuous_gammaLogKernel w).mul (show Continuous rightMellinLine by unfold rightMellinLine; fun_prop).neg).aestronglyMeasurable
  have hDeriv (t : ℝ) (v : ℂ) : HasDerivAt (fun u => gammaLogKernel u t) (D v t) v := by
    have h := ((hasDerivAt_id' v).const_mul (-(rightMellinLine t))).cexp.const_mul
      (Complex.Gamma (rightMellinLine t))
    simpa only [gammaLogKernel, D, mul_assoc, mul_one] using h
  have hBound (t : ℝ) (v : ℂ) (hv : v ∈ Metric.ball w δ) : ‖D v t‖ ≤ E t := by
    have hDist : ‖v - w‖ < δ := by simpa only [Metric.mem_ball, dist_eq_norm] using hv
    have hIm : |v.im| ≤ |w.im| + δ := by
      have h := (Complex.abs_im_le_norm (v - w)).trans hDist.le
      rw [Complex.sub_im] at h
      linarith only [h, abs_sub_abs_le_abs_sub v.im w.im]
    have hRe : w.re - δ ≤ v.re := by
      have h := (Complex.abs_re_le_norm (v - w)).trans hDist.le
      rw [Complex.sub_re] at h
      linarith only [(abs_le.mp h).1]
    have hGap : δ ≤ Real.pi / 2 - |v.im| := by dsimp only [δ] at *; linarith only [hIm]
    have hs : ‖-(rightMellinLine t)‖ ≤ 2 * (1 + |t|) := by
      rw [norm_neg]
      have h := Complex.norm_le_abs_re_add_abs_im (rightMellinLine t)
      simp [rightMellinLine, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im] at h
      dsimp only [rightMellinLine]
      linarith only [h, abs_nonneg t]
    have hkernel := norm_gammaLogKernel_le hΓ v t
    have hker' : ‖gammaLogKernel v t‖ ≤ C * Real.exp (-2 * (w.re - δ)) *
        ((1 + |t|) ^ 2 * Real.exp (-δ * |t|)) := by
      have hre : Real.exp (-2 * v.re) ≤ Real.exp (-2 * (w.re - δ)) :=
        Real.exp_le_exp.mpr (by linarith only [hRe])
      have him : Real.exp (-(Real.pi / 2 - |v.im|) * |t|) ≤ Real.exp (-δ * |t|) :=
        Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (neg_le_neg hGap) (abs_nonneg t))
      exact hkernel.trans (mul_le_mul (mul_le_mul_of_nonneg_left hre hC.le)
        (mul_le_mul_of_nonneg_left him (sq_nonneg _)) (by positivity) (by positivity))
    dsimp only [D]
    rw [norm_mul]
    exact (mul_le_mul hker' hs (norm_nonneg _) (by positivity)).trans_eq (by dsimp only [E]; ring)
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (Metric.ball_mem_nhds _ hδ)
    (Eventually.of_forall hm) (integrable_gammaLogKernel w hw') hm'
    (Eventually.of_forall hBound) hE (Eventually.of_forall fun t v _ => hDeriv t v)).2.differentiableAt
/-- On real logarithmic arguments the normalized gamma integral gives exp(−exp r). -/
private theorem gammaLogIntegral_real (r : ℝ) :
    (1 / (2 * (Real.pi : ℂ))) * (∫ t : ℝ, gammaLogKernel (r : ℂ) t) = Complex.exp (-Complex.exp (r : ℂ)) := by
  let f (y : ℝ) : ℂ := (Real.exp (-y) : ℂ)
  have hF (t : ℝ) : mellin f (rightMellinLine t) = Complex.Gamma (rightMellinLine t) := by
    rw [Complex.Gamma_eq_integral (by simp),
      Complex.GammaIntegral_eq_mellin]
  have hf : MellinConvergent f (2 : ℂ) := by
    simpa [MellinConvergent, f, Complex.GammaIntegral, smul_eq_mul, mul_comm] using
      Complex.GammaIntegral_convergent (s := (2 : ℂ)) (by norm_num)
  have hVert : Complex.VerticalIntegrable (mellin f) 2 volume := by
    change Integrable (fun t => mellin f (rightMellinLine t))
    simp_rw [hF]
    have h := integrable_gammaLogKernel 0 (by simpa using Real.pi_pos)
    change Integrable (fun t => gammaLogKernel (0 : ℂ) t) at h
    simpa only [gammaLogKernel, mul_zero, Complex.exp_zero, mul_one] using h
  have hInv := mellinInv_mellin_eq 2 f (Real.exp_pos r) hf hVert (by unfold f; fun_prop)
  unfold mellinInv at hInv
  change (1 / (2 * Real.pi)) • (∫ t : ℝ, ((Real.exp r : ℝ) : ℂ) ^ (-(rightMellinLine t)) •
    mellin f (rightMellinLine t)) = _ at hInv
  simp_rw [hF, smul_eq_mul, Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr (Real.exp_pos r).ne'),
    ← Complex.ofReal_log (Real.exp_pos r).le, Real.log_exp] at hInv
  have hInt : (∫ t : ℝ, gammaLogKernel (r : ℂ) t) =
      ∫ t : ℝ, Complex.exp ((r : ℂ) * -rightMellinLine t) * Complex.Gamma (rightMellinLine t) := by
    congr 1
    funext t
    simp only [gammaLogKernel, mul_comm (Complex.Gamma (rightMellinLine t)), mul_comm (r : ℂ)]
  rw [hInt]
  calc
    _ = (1 / (2 * Real.pi)) • (∫ t : ℝ,
        Complex.exp ((r : ℂ) * -rightMellinLine t) * Complex.Gamma (rightMellinLine t)) := by
      rw [Complex.real_smul]
      push_cast
      rfl
    _ = f (Real.exp r) := hInv
    _ = _ := by simp [f, Complex.ofReal_exp]

/-- Mellin inversion of the Laplace kernel on the vertical line of real part two. -/
private theorem gammaLogIntegral_eq_exp {w : ℂ} (hw : |w.im| < Real.pi / 2) :
    (1 / (2 * (Real.pi : ℂ))) * (∫ t : ℝ, gammaLogKernel w t) = Complex.exp (-Complex.exp w) := by
  let U : Set ℂ := {w | |w.im| < Real.pi / 2}
  have hU : IsPreconnected U := by
    have he : U = {w : ℂ | -(Real.pi / 2) < w.im} ∩ {w : ℂ | w.im < Real.pi / 2} := by
      ext v
      show |v.im| < Real.pi / 2 ↔ -(Real.pi / 2) < v.im ∧ v.im < Real.pi / 2
      exact abs_lt
    rw [he]
    have hlin : IsLinearMap ℝ Complex.im := Complex.imCLM.toLinearMap.isLinear
    exact ((convex_halfSpace_gt hlin (-(Real.pi / 2))).inter
      (convex_halfSpace_lt hlin (Real.pi / 2))).isPreconnected
  have hA : AnalyticOnNhd ℂ (fun w => (1 / (2 * (Real.pi : ℂ))) * ∫ t : ℝ, gammaLogKernel w t) U :=
    analyticOnNhd_const.mul analyticOnNhd_gammaLogIntegral
  have hB : AnalyticOnNhd ℂ (fun w => Complex.exp (-Complex.exp w)) U :=
    fun z _ => ((analyticAt_id (𝕜 := ℂ) (z := z)).cexp.neg).cexp
  let u (n : ℕ) : ℂ := (1 / ((n : ℝ) + 1) : ℝ)
  have hu : Tendsto u atTop (𝓝[≠] (0 : ℂ)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, Eventually.of_forall fun n => ?_⟩
    · simpa [u, Function.comp_def] using
        (Complex.continuous_ofReal.tendsto (0 : ℝ)).comp
          (tendsto_one_div_add_atTop_nhds_zero_nat : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0))
    · change u n ≠ 0
      exact Complex.ofReal_ne_zero.mpr (by positivity)
  have hFreq : ∃ᶠ z : ℂ in 𝓝[≠] (0 : ℂ),
      (1 / (2 * (Real.pi : ℂ))) * (∫ t : ℝ, gammaLogKernel z t) = Complex.exp (-Complex.exp z) :=
    hu.frequently (Eventually.of_forall fun n : ℕ => gammaLogIntegral_real (1 / ((n : ℝ) + 1))).frequently
  have h0 : (0 : ℂ) ∈ U := by simpa [U] using Real.pi_pos
  exact hA.eqOn_of_preconnected_of_frequently_eq hB hU h0 hFreq hw
/-- At the principal logarithm of z the logarithmic gamma kernel equals Γ(s)z^(−s). -/
private theorem gammaLogKernel_eq (z : ℂ) (hz : z ≠ 0) (t : ℝ) :
    gammaLogKernel (Complex.log z) t = Complex.Gamma (rightMellinLine t) * z ^ (-(rightMellinLine t)) := by
  rw [gammaLogKernel, Complex.cpow_def_of_ne_zero hz, mul_comm (Complex.log z)]
/-- A positive integer dilation of the Laplace argument inserts the factor n^(−s). -/
private theorem gammaLogKernel_add_ofReal_log (z : ℂ) {n : ℕ} (hn : 0 < n) (t : ℝ) :
    gammaLogKernel (Complex.log z + ((Real.log n : ℝ) : ℂ)) t =
      gammaLogKernel (Complex.log z) t * (n : ℂ) ^ (-(rightMellinLine t)) := by
  have hn₀ : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [gammaLogKernel, gammaLogKernel, mul_add, Complex.exp_add,
    Complex.cpow_def_of_ne_zero hn₀]
  rw [show Complex.log (n : ℂ) = ↑(Real.log n) by
    simp only [← Complex.ofReal_natCast, ← Complex.ofReal_log (Nat.cast_nonneg n)]]
  ring_nf
/-- Express the exponentially damped character twist as an integral on the right Mellin line. -/
private theorem raw_twistedMangoldt_mellin_kernel {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    {z : ℂ} (hz : 0 < z.re) :
    let J (t : ℝ) := -(logDeriv χ.LFunction (rightMellinLine t)) * Complex.Gamma (rightMellinLine t) *
      z ^ (-(rightMellinLine t))
    Integrable J ∧ (1 / (2 * (Real.pi : ℂ))) * (∫ t : ℝ, J t) =
      ∑' n : ℕ, (ArithmeticFunction.vonMangoldt n : ℂ) * χ (n : ZMod q) * Complex.exp (-z * (n : ℂ)) := by
  let a (n : ℕ) : ℂ := χ (n : ZMod q) * (ArithmeticFunction.vonMangoldt n : ℂ)
  let K := gammaLogKernel (Complex.log z)
  let f (n : ℕ) (t : ℝ) : ℂ := LSeries.term a (rightMellinLine t) n * K t
  let c := 1 / (2 * (Real.pi : ℂ))
  have hz₀ : z ≠ 0 := by
    intro he
    have h := congrArg Complex.re he
    exact hz.ne' (by simpa using h)
  have hIm : |(Complex.log z).im| < Real.pi / 2 := by
    rw [Complex.log_im]
    exact Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl hz)
  have hK : Integrable K := integrable_gammaLogKernel _ hIm
  have ha₀ : a 0 = 0 := by simp [a]
  have hnorm (n : ℕ) (t : ℝ) : ‖f n t‖ = ‖LSeries.term a (2 : ℂ) n‖ * ‖K t‖ := by
    dsimp only [f]
    rw [norm_mul]
    simp only [LSeries.norm_term_eq, rightMellinLine_re]
    norm_num
  have hC (n : ℕ) : Continuous (f n) := by
    apply Continuous.mul _ (continuous_gammaLogKernel _)
    simp_rw [LSeries.term_def₀ ha₀]
    by_cases hn : n = 0
    · simpa [hn, ha₀] using (continuous_const : Continuous fun _ : ℝ => (0 : ℂ))
    · simp_rw [Complex.cpow_def_of_ne_zero (by exact_mod_cast hn : (n : ℂ) ≠ 0)]
      unfold rightMellinLine
      fun_prop
  have hF (n : ℕ) : Integrable (f n) :=
    (hK.norm.const_mul ‖LSeries.term a (2 : ℂ) n‖).mono' (hC n).aestronglyMeasurable
      (Eventually.of_forall fun t => (hnorm n t).le)
  have hS : Summable (fun n => ‖LSeries.term a (2 : ℂ) n‖) :=
    ((New.LSeriesHasSum_mul_vonMangoldt χ (s := (2 : ℂ)) (by norm_num)).LSeriesSummable).norm
  have hfsum : Summable (fun n => ∫ t : ℝ, ‖f n t‖) := by
    simp_rw [hnorm, integral_const_mul]
    exact hS.mul_right _
  have hDirichlet (t : ℝ) : (∑' n, LSeries.term a (rightMellinLine t) n) =
      -(logDeriv χ.LFunction (rightMellinLine t)) := by
    let s := rightMellinLine t
    have hs : 1 < s.re := by simp [s]
    have hs₁ : s ≠ 1 := fun h => by rw [h, Complex.one_re] at hs; exact (lt_irrefl _) hs
    have hL : χ.LFunction s ≠ 0 := χ.LFunction_ne_zero_of_one_le_re (.inr hs₁) hs.le
    have hSum := (New.LSeriesHasSum_mul_vonMangoldt χ hs).tsum_eq
    change (∑' n, LSeries.term a (rightMellinLine t) n) = _ at hSum
    have hreg := entireDirichletL_logDeriv_eq χ hL (.inr hs₁)
    change logDeriv (New.entireL χ) s = _ at hreg
    rw [hSum, hreg, regularLogDerivative]
    by_cases hχ : χ = 1 <;> simp [hχ, sub_eq_add_neg, s]
  have hJ (t : ℝ) : (∑' n, f n t) = -(logDeriv χ.LFunction (rightMellinLine t)) *
      Complex.Gamma (rightMellinLine t) * z ^ (-(rightMellinLine t)) := by
    dsimp only [f]
    rw [tsum_mul_right, hDirichlet]
    dsimp only [K]
    rw [gammaLogKernel_eq z hz₀]
    ring
  have hMeas : Measurable (fun t => ∑' n, f n t) := Measurable.tsum (fun n => (hC n).measurable)
  have hIntegrableJ : Integrable (fun t => ∑' n, f n t) :=
    (hK.norm.const_mul (∑' n, ‖LSeries.term a (2 : ℂ) n‖)).mono' hMeas.aestronglyMeasurable
      (Eventually.of_forall fun t => by
        have h : Summable (fun n => ‖f n t‖) := by
          simp_rw [hnorm]
          exact hS.mul_right _
        exact (norm_tsum_le_tsum_norm h).trans_eq (by simp_rw [hnorm]; rw [tsum_mul_right]))
  have hI (n : ℕ) : c * (∫ t : ℝ, f n t) = a n * Complex.exp (-z * (n : ℂ)) := by
    by_cases hn : n = 0
    · simp [hn, ha₀, f]
    · have hIm' : |(Complex.log z + ((Real.log n : ℝ) : ℂ)).im| < Real.pi / 2 := by
        rw [Complex.add_im, Complex.ofReal_im, add_zero]
        exact hIm
      have hInv := gammaLogIntegral_eq_exp hIm'
      have he (t : ℝ) : f n t = a n * gammaLogKernel (Complex.log z + ((Real.log n : ℝ) : ℂ)) t := by
        rw [gammaLogKernel_add_ofReal_log z (Nat.pos_of_ne_zero hn) t]
        dsimp only [f, K]
        rw [LSeries.term_def₀ ha₀]
        ring
      simp_rw [he, integral_const_mul]
      change c * (a n * (∫ t : ℝ, gammaLogKernel (Complex.log z + ((Real.log n : ℝ) : ℂ)) t)) = _
      rw [mul_left_comm, hInv, Complex.exp_add, Complex.exp_log hz₀,
        ← Complex.ofReal_exp, Real.exp_log (by exact_mod_cast Nat.pos_of_ne_zero hn)]
      push_cast
      ring_nf
  constructor
  · simpa only [hJ] using hIntegrableJ
  · calc
      _ = c * (∫ t : ℝ, ∑' n, f n t) := by simp_rw [hJ]; rfl
      _ = c * ∑' n, ∫ t : ℝ, f n t := by rw [integral_tsum_of_summable_integral_norm hF hfsum]
      _ = ∑' n, c * (∫ t : ℝ, f n t) := by rw [tsum_mul_left]
      _ = _ := tsum_congr fun n => (hI n).trans (by simp [a, mul_comm (χ (n : ZMod q))])

/-- The twisted Mangoldt sum is the absolutely integrable right-hand Mellin line. -/
theorem twistedMangoldt_rightMellin {q : ℕ} [NeZero q] (x : Scale) (χ : DirichletCharacter ℂ q)
    (β : ℝ) :
    let J (t : ℝ) := -(logDeriv χ.LFunction (2 + (t : ℂ) * Complex.I)) *
        Complex.Gamma (2 + (t : ℂ) * Complex.I) * (laplaceZ x β) ^ (-(2 + (t : ℂ) * Complex.I))
    Integrable J ∧ twistedMangoldt x χ β = (1 / (2 * (Real.pi : ℂ))) * (∫ t : ℝ, J t) := by
  have hz : 0 < (laplaceZ x β).re := by
    rw [laplaceZ_re]
    exact inv_pos.mpr (zero_lt_two.trans_le x.two_le)
  obtain ⟨hInt, he⟩ := raw_twistedMangoldt_mellin_kernel χ hz
  exact ⟨hInt, he.symm⟩
/-- Compare the logarithmic size deficit of a zero-free analytic function on a half-disk to its deficit at the centre. -/
private theorem zeroFreeDisk_logRatio_le {f : ℂ → ℂ} {R M : ℝ} {z : ℂ}
    (hR : 0 < R) (hz : ‖z‖ ≤ R / 2) (hf : DifferentiableOn ℂ f (Metric.ball 0 R))
    (hnz : ∀ w ∈ Metric.ball (0 : ℂ) R, f w ≠ 0)
    (hM : ∀ w ∈ Metric.ball (0 : ℂ) R, ‖f w‖ ≤ M) :
    1 + Real.log (M / ‖f z‖) ≤ 3 * (1 + Real.log (M / ‖f 0‖)) := by
  have h0 := Metric.mem_ball_self (x := (0 : ℂ)) hR
  have hf₀ : 0 < ‖f 0‖ := norm_pos_iff.mpr (hnz 0 h0)
  have hM₀ : 0 < M := hf₀.trans_le (hM 0 h0)
  have hr : 0 < M / ‖f 0‖ := div_pos hM₀ hf₀
  let L := 1 + Real.log (M / ‖f 0‖)
  have hL : 0 < L := by
    have h := Real.log_nonneg ((le_div_iff₀ hf₀).mpr (by simpa using hM 0 h0))
    dsimp [L]
    linarith
  obtain ⟨g, hg₀, hg, hExp⟩ := exists_normalizedLog_zeroFreeDisk hR hf hnz
  have hRe : Set.MapsTo g (Metric.ball 0 R) {w : ℂ | w.re ≤ L} := by
    intro w hw
    have h := hM w hw
    rw [hExp w hw, norm_mul, Complex.norm_exp] at h
    have hlog : (g w).re ≤ Real.log (M / ‖f 0‖) := by
      apply Real.exp_le_exp.mp
      rw [Real.exp_log hr]
      exact (le_div_iff₀ hf₀).mpr (by simpa only [mul_comm] using h)
    change (g w).re ≤ L
    dsimp [L]
    linarith
  have hgD : DifferentiableOn ℂ g (Metric.ball 0 R) :=
    fun w hw => (hg w hw).differentiableAt.differentiableWithinAt
  have hz' : z ∈ Metric.ball (0 : ℂ) R := by
    rw [Metric.mem_ball, dist_zero_right]
    linarith only [hz, hR]
  have hCar := Complex.borelCaratheodory_zero hL hgD hRe hR hz' hg₀
  have hgb : ‖g z‖ ≤ 2 * L := hCar.trans ((div_le_iff₀ (by linarith only [hz, hR])).2 (by
    have h := mul_le_mul_of_nonneg_left (show ‖z‖ ≤ R - ‖z‖ by linarith only [hz]) (by positivity : 0 ≤ 2 * L)
    linarith only [h]))
  have he : Real.log (M / ‖f z‖) = Real.log (M / ‖f 0‖) - (g z).re := by
    rw [hExp z hz', norm_mul, Complex.norm_exp, ← div_div,
      Real.log_div hr.ne' (Real.exp_pos _).ne', Real.log_exp]
  rw [he]
  have hgRe := (Complex.abs_re_le_norm (g z)).trans hgb
  have hgRe' := (abs_le.mp hgRe).1
  change _ ≤ 3 * L
  dsimp only [L] at *
  linarith only [hgRe']

/-- In each unit height interval one can stay uniformly clear of all zero ordinates. -/
private theorem exists_zeroOrdinateGapHeight :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (T σ : ℝ),
      0 < σ → σ ≤ 1 → ∃ v ∈ Icc T (T + 1), ∀ ρ : nontrivialZeros χ,
        σ / (16 * (C * Real.log ((q : ℝ) * (|T| + 4)) + 1)) ≤ |(ρ : ℂ).im - v| := by
  classical
  obtain ⟨C₀, hC₀, hCount⟩ := zeroWindow_count
  let C := max 1 C₀
  refine ⟨C, le_max_left _ _, ?_⟩
  intro q _ χ T σ hσ₀ hσ₁
  let U := (q : ℝ) * (|T| + 4)
  let δ := σ / (16 * (C * Real.log U + 1))
  let S := (zeroWindow_finite χ (T + 1 / 2)).toFinset
  have hq : (1 : ℝ) ≤ q := by exact_mod_cast NeZero.pos q
  have hU : 4 ≤ U := by
    dsimp only [U]
    exact (by linarith only [abs_nonneg T] : (4 : ℝ) ≤ |T| + 4).trans
      (le_mul_of_one_le_left (by positivity) hq)
  have hC : 0 < C := zero_lt_one.trans_le (le_max_left _ _)
  have hL : 0 ≤ Real.log U := Real.log_nonneg (by linarith only [hU])
  have hδ : 0 < δ := by dsimp only [δ]; positivity
  have hδ₁ : δ ≤ 1 / 16 := by
    dsimp only [δ]
    apply (div_le_iff₀ (by positivity)).mpr
    have hh : 0 ≤ C * Real.log U := mul_nonneg hC.le hL
    linarith only [hh, hσ₁]
  have hcard : (S.card : ℝ) ≤ C * Real.log U := by
    have hL' : Real.log ((q : ℝ) * (|T + 1 / 2| + 2)) ≤ Real.log U := by
      apply Real.log_le_log (by positivity)
      dsimp only [U]
      have h := abs_add_le T (1 / 2)
      rw [abs_of_pos (by norm_num : (0 : ℝ) < 1 / 2)] at h
      exact mul_le_mul_of_nonneg_left (by linarith only [h]) (Nat.cast_nonneg q)
    have hs (s : ℂ) (hs : s ∈ S) : (1 : ℝ) ≤ (analyticOrderNatAt χ.LFunction s : ℕ) := by
      have hs' := ((zeroWindow_finite χ (T + 1 / 2)).mem_toFinset.mp hs).1
      let ρ : nontrivialZeros χ := ⟨s, hs'⟩
      have hne : s ≠ 1 := by
        intro h
        have hhi := hs'.2.1
        rw [h, Complex.one_re] at hhi
        exact (lt_irrefl _) hhi
      have hzero : entireDirichletL χ s = 0 := by rw [entireDirichletL_apply_of_ne_one χ hne, hs'.2.2, mul_zero]
      have hn : analyticOrderNatAt (entireDirichletL χ) s ≠ 0 := fun he =>
        ((New.analyticOrderNatAt_entireL_eq_zero_iff χ s).mp he) hzero
      have hn' : 0 < analyticOrderNatAt χ.LFunction s := by
        have he := entireDirichletL_order_nontrivial χ ρ
        change analyticOrderNatAt (entireDirichletL χ) s = analyticOrderNatAt χ.LFunction s at he
        omega
      exact_mod_cast hn'
    calc
      _ = ∑ s ∈ S, (1 : ℝ) := by simp
      _ ≤ ∑ s ∈ S, (analyticOrderNatAt χ.LFunction s : ℝ) := Finset.sum_le_sum hs
      _ ≤ C₀ * Real.log ((q : ℝ) * (|T + 1 / 2| + 2)) := by
        convert (hCount q χ (T + 1 / 2)).2 using 1
        rw [finsum_mem_eq_finite_toFinset_sum _ (zeroWindow_finite χ (T + 1 / 2))]
      _ ≤ _ := (mul_le_mul_of_nonneg_left hL' hC₀.le).trans
        (mul_le_mul_of_nonneg_right (le_max_right _ _) hL)
  let B (s : ℂ) := Ioo (s.im - δ) (s.im + δ)
  by_contra! h
  have hCover : Icc T (T + 1) ⊆ ⋃ s ∈ (S : Set ℂ), B s := by
    intro v hv
    obtain ⟨ρ, hr⟩ := h v hv
    have hW : (ρ : ℂ) ∈ zeroWindow χ (T + 1 / 2) := by
      refine ⟨ρ.property, ?_⟩
      have h0 : |v - (T + 1 / 2)| ≤ 1 / 2 := abs_le.mpr
        ⟨by have := hv.1; linarith, by have := hv.2; linarith⟩
      exact (abs_sub_le (ρ : ℂ).im v (T + 1 / 2)).trans (by linarith only [hr, h0, hδ₁])
    have hS := (zeroWindow_finite χ (T + 1 / 2)).mem_toFinset.mpr hW
    have hR := abs_lt.mp hr
    exact Set.mem_iUnion₂.mpr ⟨(ρ : ℂ), hS, ⟨by linarith only [hR.2], by linarith only [hR.1]⟩⟩
  have hMono : volume (Icc T (T + 1)) ≤ volume (⋃ s ∈ (S : Set ℂ), B s) := measure_mono hCover
  have hVol := hMono.trans (measure_biUnion_finset_le S B)
  simp only [Real.volume_Icc, add_sub_cancel_left, ENNReal.ofReal_one] at hVol
  have hv (s : ℂ) : volume (B s) = ENNReal.ofReal (2 * δ) := by
    dsimp only [B]
    rw [Real.volume_Ioo]
    congr 1
    ring
  simp_rw [hv, Finset.sum_const, nsmul_eq_mul] at hVol
  have hProd : (S.card : ℝ) * (2 * δ) < 1 := by
    have he : C * Real.log U * (2 * δ) =
      (2 * σ * (C * Real.log U)) / (16 * (C * Real.log U + 1)) := by dsimp only [δ]; ring
    refine (mul_le_mul_of_nonneg_right hcard (by positivity)).trans_lt ?_
    rw [he]
    apply (div_lt_one (by positivity)).mpr
    have hh := mul_le_mul_of_nonneg_right hσ₁ (mul_nonneg hC.le hL)
    nlinarith only [hh, mul_nonneg hC.le hL]
  have hFalse : (1 : ℝ≥0∞) < 1 := hVol.trans_lt (by
    rw [← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (Nat.cast_nonneg S.card), ← ENNReal.ofReal_one]
    exact (ENNReal.ofReal_lt_ofReal_iff (by norm_num : (0 : ℝ) < 1)).mpr hProd)
  exact (lt_irrefl _) hFalse
/-- Select a horizontal contour within one unit of a given height with controlled logarithmic derivative. -/
private theorem exists_horizontal_logDerivative_bound (σ : ℝ) (hσ₀ : 0 < σ) (hσ₁ : σ ≤ 1) :
    ∃ B P : ℝ, 0 < B ∧ 0 ≤ P ∧ ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (T : ℝ),
      ∃ v ∈ Icc T (T + 1), (∀ ρ : nontrivialZeros χ, (ρ : ℂ).im ≠ v) ∧
        ∀ u ∈ Icc σ 2, ‖logDeriv (entireDirichletL χ) ((u : ℂ) + (v : ℂ) * Complex.I)‖ ≤
          B * ((q : ℝ) * (|T| + 4)) ^ P := by
  obtain ⟨C, hC, hHeight⟩ := exists_zeroOrdinateGapHeight
  obtain ⟨A, hA, hGrowth⟩ := norm_entireDirichletL_on_ball
  let D : ℝ := 16 * (C + 1) / σ
  let G := Real.log (2 * A) / Real.log 2 + 8
  let P := (4 * D + 1) * Real.log 3
  have hD : 0 < D := by dsimp only [D]; positivity
  have hG : 0 < G := by
    have h := Real.log_nonneg (show 1 ≤ 2 * A by linarith only [hA])
    dsimp only [G]
    positivity
  have hP : 0 ≤ P := by dsimp only [P]; positivity
  refine ⟨8 * D * G, P + 2, by positivity, by positivity, ?_⟩
  intro q _ χ T
  obtain ⟨v, hv, hGap⟩ := hHeight q χ T σ hσ₀ hσ₁
  let Q := (q : ℝ) * (|T| + 4)
  let L := Real.log Q
  let δ := σ / (16 * (C * L + 1))
  let F := entireDirichletL χ
  let w (u : ℝ) : ℂ := (u : ℂ) + (v : ℂ) * Complex.I
  let M := A * Q ^ 7
  let R (u : ℝ) := 1 + Real.log (M / ‖F (w u)‖)
  have hq₁ : (1 : ℝ) ≤ q := by exact_mod_cast NeZero.pos q
  have hQ : 4 ≤ Q := by
    dsimp only [Q]
    exact (by linarith only [abs_nonneg T] : (4 : ℝ) ≤ |T| + 4).trans
      (le_mul_of_one_le_left (by positivity) hq₁)
  have hQ₀ : 0 < Q := by linarith only [hQ]
  have hL : 1 ≤ L := by
    calc
      1 ≤ Real.log 4 := by
        rw [show (4 : ℝ) = 2 ^ (2 : ℕ) by norm_num, Real.log_pow]
        norm_num only [Nat.cast_ofNat]
        linarith only [Real.log_two_gt_d9]
      _ ≤ _ := Real.log_le_log (by norm_num) hQ
  have hδ : 0 < δ := by dsimp only [δ]; positivity
  have hδσ : δ ≤ σ / 16 := by
    dsimp only [δ]
    apply (div_le_iff₀ (by positivity)).2
    have h := mul_nonneg hσ₀.le (mul_nonneg (zero_le_one.trans hC) (zero_le_one.trans hL))
    nlinarith only [h]
  have hδ' : δ⁻¹ ≤ D * L := by
    dsimp only [δ, D]
    rw [inv_div]
    apply (div_le_iff₀ hσ₀).mpr
    rw [div_mul_eq_mul_div, div_mul_cancel₀ _ hσ₀.ne']
    nlinarith only [hL]
  refine ⟨v, hv, ?_, ?_⟩
  · intro ρ h
    have h' : δ ≤ |(ρ : ℂ).im - v| := hGap ρ
    rw [h, sub_self, abs_zero] at h'
    exact (not_le_of_gt hδ) h'
  have hDiff (u : ℝ) : DifferentiableOn ℂ (fun s => F (w u + s)) (Metric.ball 0 δ) := by
    exact ((differentiable_entireDirichletL χ).comp (differentiable_id.const_add (w u))).differentiableOn
  have hNoZero (u : ℝ) (hu : u ∈ Icc σ 2) (s : ℂ) (hs : s ∈ Metric.ball (0 : ℂ) δ) : F (w u + s) ≠ 0 := by
    let z := w u + s
    have hs' : ‖s‖ < δ := by simpa only [Metric.mem_ball, dist_zero_right] using hs
    have hRe : z.re = u + s.re := by simp [z, w, Complex.add_re, Complex.mul_re]
    have hIm : z.im = v + s.im := by simp [z, w, Complex.add_im, Complex.mul_im]
    have hz : 0 < z.re := by
      have h := (abs_le.mp (Complex.abs_re_le_norm s)).1
      rw [hRe]
      linarith only [hu.1, h, hδσ, hσ₀, hs']
    by_cases hZ₁ : 1 ≤ z.re
    · exact New.entireL_ne_zero χ hZ₁
    · have hZ₁' := lt_of_not_ge hZ₁
      have hne : z ≠ 1 := fun h => by rw [h, Complex.one_re] at hZ₁'; exact (lt_irrefl _) hZ₁'
      intro hF
      change entireDirichletL χ z = 0 at hF
      rw [entireDirichletL_apply_of_ne_one χ hne, mul_eq_zero] at hF
      have hFactor : (if χ = 1 then z - 1 else 1) ≠ 0 := by split_ifs <;> simp_all [sub_ne_zero]
      let ρ : nontrivialZeros χ := ⟨z, hz, hZ₁', hF.resolve_left hFactor⟩
      have h := hGap ρ
      change δ ≤ |z.im - v| at h
      rw [hIm, add_sub_cancel_left] at h
      exact (not_le_of_gt ((Complex.abs_im_le_norm s).trans_lt hs')) h
  have hAz (u : ℝ) (hu : u ∈ Icc σ 2) (s : ℂ) (hs : s ∈ Metric.ball (0 : ℂ) δ) : ‖F (w u + s)‖ ≤ M := by
    have hs' : ‖s‖ < δ := by simpa only [Metric.mem_ball, dist_zero_right] using hs
    have hw : w u + s - (2 + (v : ℂ) * Complex.I) = ((u - 2 : ℝ) : ℂ) + s := by
      dsimp only [w]
      push_cast
      ring
    have hm : w u + s ∈ Metric.closedBall (2 + (v : ℂ) * Complex.I) (11 / 4) := by
      rw [Metric.mem_closedBall, dist_eq_norm, hw]
      refine (norm_add_le _ _).trans ?_
      rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonpos (sub_nonpos.mpr hu.2)]
      linarith only [hu.1, hσ₀, hσ₁, hδσ, hs']
    refine (hGrowth q χ v (w u + s) hm).trans ?_
    have hV : |v| ≤ |T| + 1 := abs_le.mpr ⟨by linarith only [hv.1, neg_le_abs T],
      by linarith only [hv.2, le_abs_self T]⟩
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity)
      (mul_le_mul_of_nonneg_left (by linarith only [hV] : |v| + 2 ≤ |T| + 4) (Nat.cast_nonneg _)) 7)
      (zero_le_one.trans hA)
  have hR₂ : R 2 ≤ G * L := by
    have hv₂ : (1 / 2 : ℝ) ≤ ‖F (w 2)‖ := entireDirichletL_center_lower χ v
    have hr := log_polynomial_bound hA ((by norm_num : (2 : ℝ) ≤ 4).trans hQ) hv₂
    dsimp only [R, G, L, M]
    nlinarith only [hr, hL]
  intro u hu
  let N := ⌈4 / δ⌉₊
  let h := (2 - u) / (N : ℝ)
  let x (j : ℕ) := 2 - (j : ℝ) * h
  have hN₀ : (0 : ℝ) < N := (div_pos (by norm_num) hδ).trans_le (Nat.le_ceil _)
  have hN : (N : ℝ) ≤ (4 * D + 1) * L := by
    have h₁ := Nat.ceil_lt_add_one (show 0 ≤ 4 / δ by positivity)
    have h₂ : 4 / δ ≤ 4 * (D * L) := by rw [div_eq_mul_inv]; gcongr
    linarith only [h₁, h₂, hL]
  have hh : 0 ≤ h := div_nonneg (sub_nonneg.mpr hu.2) hN₀.le
  have hNprod : (N : ℝ) * h = 2 - u := by dsimp only [h]; field_simp [hN₀.ne']
  have hstep : h ≤ δ / 2 := by
    have hn := (div_le_iff₀ hδ).mp (Nat.le_ceil (4 / δ))
    apply (div_le_iff₀ hN₀).mpr
    linarith only [hn, hu.1, hσ₀]
  have hX (j : ℕ) (hj : j ≤ N) : x j ∈ Icc σ 2 := by
    have hm := mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hj : (j : ℝ) ≤ N) hh
    rw [hNprod] at hm
    have hnon := mul_nonneg (Nat.cast_nonneg j) hh
    dsimp only [x]
    exact ⟨by linarith only [hm, hu.1], by linarith only [hnon]⟩
  have hX0 : x 0 = 2 := by simp [x]
  have hXN : x N = u := by dsimp only [x]; rw [hNprod]; ring
  have hChain : ∀ j : ℕ, j ≤ N → R (x j) ≤ 3 ^ j * R 2 := by
    intro j
    induction j with
    | zero => simp [hX0]
    | succ j ih =>
      intro hj
      have hj' : j ≤ N := Nat.le_of_succ_le hj
      have h₁ : -(h : ℂ) + w (x j) = w (x (j + 1)) := by
        dsimp only [w, x]
        push_cast
        ring
      have hsmall : ‖-(h : ℂ)‖ ≤ δ / 2 := by
        simpa only [norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hh] using hstep
      have he := zeroFreeDisk_logRatio_le hδ hsmall (hDiff (x j))
        (hNoZero (x j) (hX j hj')) (hAz (x j) (hX j hj'))
      have hs : R (x (j + 1)) ≤ 3 * R (x j) := by
        dsimp only [R]
        rwa [add_zero, add_comm (w (x j)), h₁] at he
      exact hs.trans ((mul_le_mul_of_nonneg_left (ih hj') (by norm_num)).trans_eq (by rw [pow_succ]; ring))
  have hR : R u ≤ (3 : ℝ) ^ N * (G * L) := by
    have h := hChain N le_rfl
    rw [hXN] at h
    exact h.trans (mul_le_mul_of_nonneg_left hR₂ (by positivity))
  have hThree : (3 : ℝ) ^ N ≤ Q ^ P := by
    rw [← Real.rpow_natCast, Real.rpow_def_of_pos (by norm_num), Real.rpow_def_of_pos hQ₀]
    apply Real.exp_le_exp.mpr
    dsimp only [P, L] at *
    nlinarith only [mul_le_mul_of_nonneg_left hN (Real.log_nonneg (by norm_num : (1 : ℝ) ≤ 3))]
  have hNorm := norm_logDeriv_of_zeroFree_ball (f := fun s => F (w u + s)) (z := 0) hδ
    (by simp) (hDiff u) (hNoZero u hu) (hAz u hu)
  have hShift : logDeriv (fun s => F (w u + s)) 0 = logDeriv F (w u) := by
    have h := logDeriv_fun_comp (f := F) (g := fun s : ℂ => w u + s) (x := 0)
      (differentiable_entireDirichletL χ _) (by fun_prop)
    have hd : deriv (fun s : ℂ => w u + s) 0 = 1 := ((hasDerivAt_id (0 : ℂ)).const_add (w u)).deriv
    simpa only [hd, add_zero, mul_one] using h
  rw [hShift, add_zero] at hNorm
  have hLQ : L ≤ Q := by dsimp only [L]; linarith only [Real.log_le_sub_one_of_pos hQ₀]
  have hR₀ : 0 ≤ R u := by
    have hz := hNoZero u hu 0 (Metric.mem_ball_self hδ)
    have hM := hAz u hu 0 (Metric.mem_ball_self hδ)
    simp only [add_zero] at hz hM
    have hlog := Real.log_nonneg ((le_div_iff₀ (norm_pos_iff.mpr hz)).mpr (by simpa using hM))
    dsimp only [R]
    linarith only [hlog]
  calc
    _ ≤ 8 * δ⁻¹ * R u := hNorm.trans_eq (by dsimp only [R]; field_simp [hδ.ne'])
    _ ≤ 8 * (D * L) * ((3 : ℝ) ^ N * (G * L)) :=
      mul_le_mul (mul_le_mul_of_nonneg_left hδ' (by norm_num)) hR
        hR₀ (by positivity)
    _ ≤ 8 * (D * Q) * (Q ^ P * (G * Q)) := by gcongr
    _ = _ := by
      rw [Real.rpow_add hQ₀, Real.rpow_two]
      ring
/-- Integrand for the Mellin representation of the character-twisted von Mangoldt sum. -/
private def dirichletLaplaceIntegrand {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (z s : ℂ) : ℂ :=
  -(logDeriv χ.LFunction s) * Complex.Gamma s * z ^ (-s)
/-- The gamma-power part decays exponentially along high horizontal contour segments. -/
private theorem norm_gamma_cpow_horizontal {z : ℂ} (hz : 0 < z.re) (σ : ℝ) :
    ∃ C a : ℝ, 0 < C ∧ 0 < a ∧ ∀ u ∈ Icc σ 2, ∀ t : ℝ, 1 ≤ |t| →
      let s := (u : ℂ) + (t : ℂ) * Complex.I
      ‖Complex.Gamma s * z ^ (-s)‖ ≤ C * (1 + |t|) ^ 2 * Real.exp (-a * |t|) := by
  obtain ⟨D, hD, hΓ⟩ := gamma_verticalStrip_bound σ 2
  let a := Real.pi / 2 - |z.arg|
  let K := max (‖z‖ ^ (-σ)) (‖z‖ ^ (-2 : ℝ))
  have hzn : 0 < ‖z‖ := hz.trans_le (Complex.re_le_norm z)
  have hza : |z.arg| < Real.pi / 2 := Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl hz)
  have ha : 0 < a := sub_pos.mpr hza
  have hz₀ : z ≠ 0 := norm_pos_iff.mp hzn
  have hK : 0 < K := (Real.rpow_pos_of_pos hzn _).trans_le (le_max_left _ _)
  refine ⟨D * K, a, by positivity, ha, ?_⟩
  intro u hu t ht
  let s := (u : ℂ) + (t : ℂ) * Complex.I
  have hRe : s.re = u := by simp [s, Complex.add_re, Complex.mul_re]
  have hIm : s.im = t := by simp [s, Complex.add_im, Complex.mul_im]
  have hPow : ‖z‖ ^ (-u) ≤ K := by
    by_cases h : 1 ≤ ‖z‖
    · exact (Real.rpow_le_rpow_of_exponent_le h (neg_le_neg hu.1)).trans (le_max_left _ _)
    · exact (Real.rpow_le_rpow_of_exponent_ge hzn (lt_of_not_ge h).le (neg_le_neg hu.2)).trans
        (le_max_right _ _)
  have hG : ‖Complex.Gamma s‖ ≤ D * (1 + |t|) ^ 2 * Real.exp (-Real.pi * |t| / 2) := by
    have h := hΓ s (hRe ▸ hu) (hIm ▸ ht)
    rw [hRe, hIm] at h
    have hP : (1 + |t|) ^ (u - 1 / 2 : ℝ) ≤ (1 + |t|) ^ (2 : ℕ) := by
      rw [← Real.rpow_two]
      exact Real.rpow_le_rpow_of_exponent_le (by linarith only [abs_nonneg t]) (by linarith only [hu.2])
    exact h.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hP hD.le) (by positivity))
  have hE : Real.exp (z.arg * t) ≤ Real.exp (|z.arg| * |t|) := by
    refine Real.exp_le_exp.mpr ?_
    simpa only [abs_mul] using le_abs_self (z.arg * t)
  have hZ : ‖z ^ (-s)‖ ≤ K * Real.exp (|z.arg| * |t|) := by
    rw [Complex.norm_cpow_of_ne_zero hz₀, Complex.neg_re, Complex.neg_im, hRe, hIm,
      mul_neg, Real.exp_neg, div_inv_eq_mul]
    exact mul_le_mul hPow hE (by positivity) hK.le
  change ‖Complex.Gamma s * z ^ (-s)‖ ≤ _
  rw [norm_mul]
  calc
    _ ≤ (D * (1 + |t|) ^ 2 * Real.exp (-Real.pi * |t| / 2)) * (K * Real.exp (|z.arg| * |t|)) :=
      mul_le_mul hG hZ (norm_nonneg _) (by positivity)
    _ = (D * K) * (1 + |t|) ^ 2 *
        (Real.exp (-Real.pi * |t| / 2) * Real.exp (|z.arg| * |t|)) := by ring
    _ = _ := by
      rw [← Real.exp_add]
      congr 2
      dsimp only [a]
      ring
/-- Away from zero ordinates the negative logarithmic derivative is controlled by its pole-removed counterpart. -/
private theorem norm_negative_logDerivative_horizontal {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    {s : ℂ} (hs : 0 < s.re) (hv : 1 ≤ |s.im|)
    (hAvoid : ∀ ρ : nontrivialZeros χ, (ρ : ℂ).im ≠ s.im) :
    ‖-(logDeriv χ.LFunction s)‖ ≤ ‖logDeriv (entireDirichletL χ) s‖ + 1 := by
  have hs₁ : s ≠ 1 := by
    intro he
    rw [he, Complex.one_im, abs_zero] at hv
    norm_num at hv
  have hL : χ.LFunction s ≠ 0 := by
    by_cases h : 1 ≤ s.re
    · exact χ.LFunction_ne_zero_of_one_le_re (.inr hs₁) h
    · intro he
      let ρ : nontrivialZeros χ := ⟨s, hs, lt_of_not_ge h, he⟩
      exact hAvoid ρ rfl
  have he : -(logDeriv χ.LFunction s) = (if χ = 1 then 1 else 0 : ℂ) / (s - 1) -
      logDeriv (entireDirichletL χ) s := by
    rw [entireDirichletL_logDeriv_eq χ hL (.inr hs₁), regularLogDerivative]
    by_cases hχ : χ = 1 <;> simp [hχ, sub_eq_add_neg]
  have hPole : ‖(if χ = 1 then 1 else 0 : ℂ) / (s - 1)‖ ≤ 1 := by
    have hs' : (1 : ℝ) ≤ ‖s - 1‖ := by
      have h := Complex.abs_im_le_norm (s - 1)
      exact hv.trans (by simpa [Complex.sub_im] using h)
    have hNorm : ‖(if χ = 1 then 1 else 0 : ℂ)‖ ≤ 1 := by split_ifs <;> simp
    rw [norm_div]
    exact (div_le_one (zero_lt_one.trans_le hs')).mpr (hNorm.trans hs')
  rw [he]
  exact (norm_sub_le _ _).trans (by linarith only [hPole])
/-- The integrals along admissible horizontal contour segments vanish in the limit. -/
private theorem horizontalIntegral_tendsto_zero {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    {z : ℂ} (hz : 0 < z.re) {σ B P : ℝ} (hσ : 0 < σ) (hσ' : σ ≤ 1) (hB : 0 < B) (hP : 0 ≤ P)
    (v T : ℕ → ℝ) (hLower : ∀ n : ℕ, (n : ℝ) + 1 ≤ |v n|) (hUpper : ∀ n, |v n| ≤ (n : ℝ) + 2)
    (hT : ∀ n, |T n| ≤ (n : ℝ) + 2)
    (hAvoid : ∀ n (ρ : nontrivialZeros χ), (ρ : ℂ).im ≠ v n)
    (hLD : ∀ n u, u ∈ Icc σ 2 →
      ‖logDeriv (entireDirichletL χ) ((u : ℂ) + (v n : ℂ) * Complex.I)‖ ≤
        B * ((q : ℝ) * (|T n| + 4)) ^ P) :
    Tendsto (fun n => ∫ u in σ..2, dirichletLaplaceIntegrand χ z ((u : ℂ) + (v n : ℂ) * Complex.I))
      atTop (𝓝 0) := by
  obtain ⟨C, a, hC, ha, hGa⟩ := norm_gamma_cpow_horizontal hz σ
  let R (n : ℕ) := (n : ℝ) + 6
  let K := (B * (q : ℝ) ^ P + 1) * C * Real.exp (5 * a)
  have hK : 0 < K := by dsimp only [K]; positivity
  have hR (n : ℕ) : 1 ≤ R n := by dsimp only [R]; linarith only [Nat.cast_nonneg (α := ℝ) n]
  have hPoint (n : ℕ) (u : ℝ) (hu : u ∈ Icc σ 2) :
      ‖dirichletLaplaceIntegrand χ z ((u : ℂ) + (v n : ℂ) * Complex.I)‖ ≤
        K * (R n) ^ (P + 2) * Real.exp (-a * R n) := by
    let s : ℂ := (u : ℂ) + (v n : ℂ) * Complex.I
    have hRe : s.re = u := by simp [s, Complex.add_re, Complex.mul_re]
    have hIm : s.im = v n := by simp [s, Complex.add_im, Complex.mul_im]
    have ht : 1 ≤ |v n| := by linarith only [hLower n, Nat.cast_nonneg (α := ℝ) n]
    have hs : 0 < s.re := hRe ▸ hσ.trans_le hu.1
    have hs₁ : 1 ≤ |s.im| := hIm ▸ ht
    have hL := (norm_negative_logDerivative_horizontal χ hs hs₁ (by simpa only [hIm] using hAvoid n)).trans
      (add_le_add_left (hLD n u hu) 1)
    have hGL := hGa u hu (v n) ht
    dsimp only at hGL
    have hP₁ : 1 ≤ (R n) ^ P := Real.one_le_rpow (hR n) hP
    have hPoly : B * ((q : ℝ) * (|T n| + 4)) ^ P + 1 ≤ (B * (q : ℝ) ^ P + 1) * (R n) ^ P := by
      have hq : (0 : ℝ) ≤ q := Nat.cast_nonneg q
      have hR' : |T n| + 4 ≤ R n := by dsimp only [R]; linarith only [hT n]
      have hPow := Real.rpow_le_rpow (show 0 ≤ (q : ℝ) * (|T n| + 4) by positivity)
        (mul_le_mul_of_nonneg_left hR' hq) hP
      rw [Real.mul_rpow hq (zero_le_one.trans (hR n))] at hPow
      calc
        _ ≤ B * ((q : ℝ) ^ P * (R n) ^ P) + (R n) ^ P :=
          add_le_add (mul_le_mul_of_nonneg_left hPow hB.le) hP₁
        _ = _ := by ring
    have hPow : (1 + |v n|) ^ 2 ≤ (R n) ^ 2 :=
      pow_le_pow_left₀ (by positivity) (by dsimp only [R]; linarith only [hUpper n]) 2
    have hExp : Real.exp (-a * |v n|) ≤ Real.exp (5 * a) * Real.exp (-a * R n) := by
      rw [← Real.exp_add]
      apply Real.exp_le_exp.mpr
      dsimp only [R]
      linarith only [mul_le_mul_of_nonneg_left (hLower n) ha.le]
    have hProduct : ‖Complex.Gamma s * z ^ (-s)‖ ≤
        C * (R n) ^ 2 * (Real.exp (5 * a) * Real.exp (-a * R n)) := by
      exact hGL.trans (mul_le_mul (mul_le_mul_of_nonneg_left hPow hC.le) hExp (by positivity) (by positivity))
    change ‖-(logDeriv χ.LFunction s) * Complex.Gamma s * z ^ (-s)‖ ≤ _
    rw [mul_assoc, norm_mul]
    calc
      _ ≤ ((B * (q : ℝ) ^ P + 1) * (R n) ^ P) *
          (C * (R n) ^ 2 * (Real.exp (5 * a) * Real.exp (-a * R n))) :=
        mul_le_mul (hL.trans hPoly) hProduct (norm_nonneg _) (by positivity)
      _ = _ := by
        rw [Real.rpow_add (by positivity : 0 < R n), Real.rpow_two]
        dsimp only [K]
        ring
  have hInt (n : ℕ) :
      ‖∫ u in σ..2, dirichletLaplaceIntegrand χ z ((u : ℂ) + (v n : ℂ) * Complex.I)‖ ≤
        2 * K * ((R n) ^ (P + 2) * Real.exp (-a * R n)) := by
    have hσ₂ : σ ≤ 2 := hσ'.trans (by norm_num)
    refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := K * (R n) ^ (P + 2) *
      Real.exp (-a * R n)) ?_).trans ?_
    · intro u hu
      exact hPoint n u ((uIcc_of_le hσ₂ ▸ uIoc_subset_uIcc) hu)
    · rw [abs_of_nonneg (sub_nonneg.mpr hσ₂)]
      have h := mul_le_mul_of_nonneg_left (by linarith only [hσ] : 2 - σ ≤ 2)
        (by positivity : 0 ≤ K * (R n) ^ (P + 2) * Real.exp (-a * R n))
      exact h.trans_eq (by ring)
  have hRt : Tendsto R atTop atTop := by
    apply Filter.tendsto_atTop.mpr
    intro t
    filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually_ge_atTop t] with n hn
    dsimp only [R]
    linarith only [hn]
  have hTendsto := ((tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (P + 2) a ha).comp hRt).const_mul (2 * K)
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  exact squeeze_zero (fun n => norm_nonneg _) hInt (by simpa [Function.comp_def] using hTendsto)

/-- Horizontal edges can be sent to both ends of the strip while avoiding every zero ordinate. -/
private theorem dirichletLaplace_horizontalSequences {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    {z : ℂ} (hz : 0 < z.re) {σ : ℝ} (hσ₀ : 0 < σ) (hσ₁ : σ < 1 / 2) :
    ∃ c d : ℕ → ℝ, (∀ n, c n < 0 ∧ 0 < d n) ∧
      (∀ n (ρ : nontrivialZeros χ), (ρ : ℂ).im ≠ c n ∧ (ρ : ℂ).im ≠ d n) ∧
      Tendsto c atTop atBot ∧ Tendsto d atTop atTop ∧
      Tendsto (fun n => ∫ u in σ..2, dirichletLaplaceIntegrand χ z ((u : ℂ) + (c n : ℂ) * Complex.I))
        atTop (𝓝 0) ∧
      Tendsto (fun n => ∫ u in σ..2, dirichletLaplaceIntegrand χ z ((u : ℂ) + (d n : ℂ) * Complex.I))
        atTop (𝓝 0) := by
  have hσ : σ ≤ 1 := hσ₁.le.trans (by norm_num)
  obtain ⟨B, P, hB, hP, hG⟩ := exists_horizontal_logDerivative_bound σ hσ₀ hσ
  let lowerStart (n : ℕ) := -(n : ℝ) - 2
  let upperStart (n : ℕ) := (n : ℝ) + 1
  choose c hc hcA hcL using fun n => hG q χ (lowerStart n)
  choose d hd hdA hdL using fun n => hG q χ (upperStart n)
  have hcb (n : ℕ) : -(n : ℝ) - 2 ≤ c n ∧ c n ≤ -(n : ℝ) - 1 := by
    have h := (hc n).2
    dsimp only [lowerStart] at h
    exact ⟨(hc n).1, by linarith only [h]⟩
  have hdb (n : ℕ) : (n : ℝ) + 1 ≤ d n ∧ d n ≤ (n : ℝ) + 2 := by
    have h := (hd n).2
    dsimp only [upperStart] at h
    exact ⟨(hd n).1, by linarith only [h]⟩
  have hcn (n : ℕ) : c n < 0 := by linarith only [(hcb n).2, Nat.cast_nonneg (α := ℝ) n]
  have hdp (n : ℕ) : 0 < d n := by linarith only [(hdb n).1, Nat.cast_nonneg (α := ℝ) n]
  have hcBot : Tendsto c atTop atBot := by
    apply Filter.tendsto_atBot.mpr
    intro t
    filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually_ge_atTop (-t)] with n hn
    linarith only [(hcb n).2, hn]
  have hdTop : Tendsto d atTop atTop := by
    apply Filter.tendsto_atTop.mpr
    intro t
    filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually_ge_atTop t] with n hn
    linarith only [(hdb n).1, hn]
  refine ⟨c, d, fun n => ⟨hcn n, hdp n⟩, (fun n ρ => ⟨hcA n ρ, hdA n ρ⟩), hcBot, hdTop, ?_, ?_⟩
  · refine horizontalIntegral_tendsto_zero χ hz hσ₀ hσ hB hP c lowerStart ?_ ?_ ?_ hcA hcL
    · intro n
      rw [abs_of_neg (hcn n)]
      linarith only [(hcb n).2]
    · intro n
      rw [abs_of_neg (hcn n)]
      linarith only [(hcb n).1]
    · intro n
      dsimp only [lowerStart]
      rw [abs_of_neg (by linarith only [Nat.cast_nonneg (α := ℝ) n])]
      linarith
  · refine horizontalIntegral_tendsto_zero χ hz hσ₀ hσ hB hP d upperStart ?_ ?_ ?_ hdA hdL
    · exact fun n => (hdb n).1.trans (le_abs_self _)
    · intro n
      rw [abs_of_pos (hdp n)]
      exact (hdb n).2
    · intro n
      dsimp only [upperStart]
      rw [abs_of_pos (by positivity)]
      linarith

/-- The residue identity for the shift to the line of real part (1/\log(2X)). -/
theorem twistedMangoldt_contourShift (hGRH : DirichletLZerosOnLine)
    (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (β : ℝ)
    (hx : 32 ≤ x.X) (hq : (q : ℝ) ≤ 2 * x.X) (hχ : χ.IsPrimitive) (hβ : |β| ≤ 1) :
    twistedMangoldt x χ β =
      (if χ = 1 then (laplaceZ x β)⁻¹ else 0) -
        laplaceZeroSum x χ β + laplaceRemainder x χ β := by
  classical
  let z := laplaceZ x β
  let F := dirichletLaplaceIntegrand χ z
  let σ := x.log⁻¹
  let J₁ (t : ℝ) := F (2 + (t : ℂ) * Complex.I)
  let J₀ (t : ℝ) := F ((σ : ℂ) + (t : ℂ) * Complex.I)
  let p := if χ = 1 then z⁻¹ else 0
  let Z := laplaceZeroSum x χ β
  let a := 1 / (2 * (Real.pi : ℂ))
  have hσ₀ : 0 < σ := inv_pos.mpr ((by norm_num : (0 : ℝ) < 4).trans_le (four_le_scale_log x hx))
  have hσ₁ : σ < 1 / 2 := by
    refine lt_of_le_of_lt ?_ (by norm_num : (1 / 4 : ℝ) < 1 / 2)
    simpa only [one_div] using (inv_anti₀ (by norm_num : (0 : ℝ) < 4) (four_le_scale_log x hx))
  have hz : 0 < z.re := by
    dsimp only [z]
    rw [laplaceZ_re]
    exact inv_pos.mpr (zero_lt_two.trans_le x.two_le)
  obtain ⟨c, d, hcd, hBoundary, hc, hd, hBottom, hTop⟩ := dirichletLaplace_horizontalSequences χ hz hσ₀ hσ₁
  obtain ⟨hRightInt, hRight⟩ := twistedMangoldt_rightMellin x χ β
  change Integrable J₁ at hRightInt
  change twistedMangoldt x χ β = a * ∫ t : ℝ, J₁ t at hRight
  obtain ⟨_, _, hRem⟩ := laplaceRemainder_bound hGRH
  have hLeftInt : Integrable J₀ := (hRem x q χ β hx hq hχ hβ).1
  obtain ⟨_, _, hZero⟩ := laplaceZeroTerms_summable_and_pointwise hGRH
  have hSum : Summable (laplaceZeroTerms x χ β) := (hZero x q χ β hq hβ).1.of_norm
  let S (n : ℕ) := ((finite_zeros_height χ (max |c n| |d n|)).toFinset).filter
    (fun ρ : nontrivialZeros χ => c n < (ρ : ℂ).im ∧ (ρ : ℂ).im < d n)
  have hS (n : ℕ) (ρ : nontrivialZeros χ) : ρ ∈ S n ↔ c n < (ρ : ℂ).im ∧ (ρ : ℂ).im < d n := by
    dsimp only [S]
    rw [Finset.mem_filter, Set.Finite.mem_toFinset]
    refine and_iff_right_of_imp fun h => ?_
    change |(ρ : ℂ).im| ≤ max |c n| |d n|
    apply abs_le.mpr
    constructor
    · exact ((neg_le_neg (le_max_left |c n| |d n|)).trans (neg_abs_le (c n))).trans h.1.le
    · exact h.2.le.trans ((le_abs_self (d n)).trans (le_max_right _ _))
  have hSTop : Tendsto S atTop atTop := by
    apply Filter.tendsto_atTop.mpr
    intro T
    have hAll : ∀ᶠ n in atTop, ∀ ρ ∈ T, ρ ∈ S n := by
      apply (Filter.eventually_all_finset T).mpr
      intro ρ _
      filter_upwards [hc.eventually (eventually_lt_atBot (ρ : ℂ).im),
        hd.eventually (eventually_gt_atTop (ρ : ℂ).im)] with n hlo hhi
      exact (hS n ρ).mpr ⟨hlo, hhi⟩
    exact hAll
  have hZeroLimit : Tendsto (fun n => ∑ ρ ∈ S n, laplaceZeroTerms x χ β ρ) atTop (𝓝 Z) :=
    hSum.hasSum.comp hSTop
  have hRectFormula (n : ℕ) : rectangleIntegral F σ 2 (c n) (d n) =
      2 * (Real.pi : ℂ) * Complex.I * (p - ∑ ρ ∈ S n, laplaceZeroTerms x χ β ρ) :=
    twistedMangoldt_truncatedContour hGRH x q χ β hσ₀ hσ₁ (hcd n).1 (hcd n).2 (hBoundary n) (S n) (hS n)
  have hResidues : Tendsto (fun n => rectangleIntegral F σ 2 (c n) (d n)) atTop
      (𝓝 (2 * (Real.pi : ℂ) * Complex.I * (p - Z))) :=
    ((tendsto_const_nhds.sub hZeroLimit).const_mul (2 * (Real.pi : ℂ) * Complex.I)).congr (fun n => (hRectFormula n).symm)
  have hV₁ := intervalIntegral_tendsto_integral hRightInt hc hd
  have hV₀ := intervalIntegral_tendsto_integral hLeftInt hc hd
  have hRectLimit : Tendsto (fun n => rectangleIntegral F σ 2 (c n) (d n)) atTop
      (𝓝 (Complex.I * (∫ t : ℝ, J₁ t) - Complex.I * ∫ t : ℝ, J₀ t)) := by
    simpa only [rectangleIntegral, F, J₁, J₀, Complex.ofReal_ofNat, zero_sub, neg_zero, zero_add] using
      ((hBottom.sub hTop).add (hV₁.const_mul Complex.I)).sub (hV₀.const_mul Complex.I)
  have h := tendsto_nhds_unique hRectLimit hResidues
  have hEq : (∫ t : ℝ, J₁ t) - (∫ t : ℝ, J₀ t) = 2 * (Real.pi : ℂ) * (p - Z) := by
    apply mul_left_cancel₀ Complex.I_ne_zero
    rw [mul_sub, h]
    ring
  have hcπ : (2 * (Real.pi : ℂ)) ≠ 0 := mul_ne_zero (by norm_num) (Complex.ofReal_ne_zero.mpr Real.pi_pos.ne')
  change twistedMangoldt x χ β = p - Z + a * ∫ t : ℝ, J₀ t
  calc
    _ = a * ∫ t : ℝ, J₁ t := hRight
    _ = a * ((∫ t : ℝ, J₁ t) - ∫ t : ℝ, J₀ t) + a * ∫ t : ℝ, J₀ t := by ring
    _ = _ := by rw [hEq]; dsimp only [a]; field_simp [hcπ]

end

/-- The exponential explicit formula on the line of real part \(1/\log(2X)\). -/
theorem twistedMangoldt_explicitFormula (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, ∃ B : ℕ, 0 < C ∧
      ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (β : ℝ),
        32 ≤ x.X → (q : ℝ) ≤ 2 * x.X → χ.IsPrimitive → |β| ≤ 1 →
        Summable (laplaceZeroTerms x χ β) ∧
        twistedMangoldt x χ β =
          (if χ = 1 then (laplaceZ x β)⁻¹ else 0) -
            laplaceZeroSum x χ β + laplaceRemainder x χ β ∧
        ‖laplaceRemainder x χ β‖ ≤ C * Real.sqrt (1 + x.X * |β|) * x.log ^ B := by
  obtain ⟨_, _, hzero⟩ := laplaceZeroTerms_summable_and_pointwise hGRH
  obtain ⟨C, hC, hrem⟩ := laplaceRemainder_bound hGRH
  refine ⟨C, 3, hC, fun x q _ χ β hx hq hχ hβ => ?_⟩
  exact ⟨(hzero x q χ β hq hβ).1.of_norm,
    twistedMangoldt_contourShift hGRH x q χ β hx hq hχ hβ, (hrem x q χ β hx hq hχ hβ).2⟩

/-- On the lowest bands, the pointwise square bound can be integrated directly. -/
theorem laplaceZeroSum_bandMeanSquare_small (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (H : ℝ),
      (q : ℝ) ≤ 2 * x.X → 1 ≤ H → H ≤ 2 →
      (∫ β in arcBand x H, ‖laplaceZeroSum x χ β‖ ^ 2) ≤ C * H * x.log ^ 2 := by
  obtain ⟨C, hC, hpoint⟩ := laplaceZeroTerms_summable_and_pointwise hGRH
  refine ⟨16 * C, by positivity, ?_⟩
  intro x q _ χ H hq hH hH₂
  let R := 2 * H / x.X
  let B := C * x.X * (2 * H) * x.log ^ 2
  have hx : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hH₀ : 0 < H := zero_lt_one.trans_le hH
  have hR : 0 ≤ R := by dsimp only [R]; positivity
  have hsub : arcBand x H ⊆ Icc (-R) R := by
    intro b hb
    apply abs_le.mp
    apply (le_div_iff₀ hx).mpr
    have hi := hb.2.2
    linarith only [hi, mul_comm (|b|) x.X]
  have hfin : volume (Icc (-R) R) ≠ ∞ := by simp [Real.volume_Icc]
  have hfin' : volume (arcBand x H) ≠ ∞ :=
    ne_of_lt ((measure_mono hsub).trans_lt hfin.lt_top)
  have hμ : (volume (arcBand x H)).toReal ≤ 4 * H / x.X := by
    calc
      _ ≤ (volume (Icc (-R) R)).toReal := ENNReal.toReal_mono hfin (measure_mono hsub)
      _ = _ := by
        rw [Real.volume_Icc, ENNReal.toReal_ofReal (by linarith only [hR])]
        dsimp only [R]
        ring
  have hm : ∀ᵐ b ∂volume.restrict (arcBand x H), ‖laplaceZeroSum x χ b‖ ^ 2 ≤ B := by
    filter_upwards [ae_restrict_mem (measurableSet_arcBand x H)] with b hb
    refine ((hpoint x q χ b hq hb.1).2).trans ?_
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left hb.2.2.le (by positivity)) (sq_nonneg _)
  have hi := integral_mono_of_nonneg
    (Filter.Eventually.of_forall fun b : ℝ => sq_nonneg ‖laplaceZeroSum x χ b‖)
    (integrableOn_const (C := B) hfin') hm
  rw [setIntegral_const, smul_eq_mul, measureReal_def] at hi
  have hB : 0 ≤ B := by dsimp only [B]; positivity
  calc
    _ ≤ (volume (arcBand x H)).toReal * B := hi
    _ ≤ (4 * H / x.X) * B := mul_le_mul_of_nonneg_right hμ hB
    _ = 8 * C * H ^ 2 * x.log ^ 2 := by dsimp only [B]; field_simp [hx.ne']; ring
    _ ≤ _ := by
      have hmul := mul_le_mul_of_nonneg_left hH₂ hH₀.le
      have hf := mul_le_mul_of_nonneg_left hmul (by positivity : 0 ≤ 8 * C * x.log ^ 2)
      linarith only [hf]
/-- The logarithm log(2X) is at least one on all admissible scales. -/
private theorem one_le_scale_log (x : Scale) : 1 ≤ x.log := by
  calc
    1 ≤ Real.log 4 := by
      rw [show (4 : ℝ) = 2 ^ (2 : ℕ) by norm_num, Real.log_pow]
      norm_num only [Nat.cast_ofNat]
      linarith only [Real.log_two_gt_d9]
    _ ≤ x.log := Real.log_le_log (by norm_num) (by linarith only [x.two_le])
/-- Bound the squared norm of a sum by twice the sum of squared norms. -/
private theorem norm_add_sq_le_two (z w : ℂ) : ‖z + w‖ ^ 2 ≤ 2 * (‖z‖ ^ 2 + ‖w‖ ^ 2) := by
  refine (pow_le_pow_left₀ (norm_nonneg _) (norm_add_le _ _) 2).trans ?_
  nlinarith only [sq_nonneg (‖z‖ - ‖w‖)]
/-- Every dyadic arc band has finite Lebesgue measure. -/
private theorem arcBand_volume_ne_top (x : Scale) (H : ℝ) : volume (arcBand x H) ≠ ∞ :=
  ne_top_of_le_ne_top (by simp [Real.volume_Icc] : volume (Icc (-1 : ℝ) 1) ≠ ∞)
    (measure_mono (fun β hβ => abs_le.mp hβ.1))
/-- The measure of the dyadic band is at most 4H/X. -/
private theorem arcBand_measureReal_le (x : Scale) {H : ℝ} (hH : 0 ≤ H) :
    volume.real (arcBand x H) ≤ 4 * H / x.X := by
  let R := 2 * H / x.X
  have hx : 0 < x.X := by linarith only [x.two_le]
  have hR : 0 ≤ R := by dsimp only [R]; positivity
  have hsub : arcBand x H ⊆ Icc (-R) R := by
    intro β hβ
    apply abs_le.mp
    apply (le_div_iff₀ hx).mpr
    linarith only [hβ.2.2, mul_comm (|β|) x.X]
  change (volume (arcBand x H)).toReal ≤ _
  calc
    _ ≤ (volume (Icc (-R) R)).toReal :=
      ENNReal.toReal_mono (by simp [Real.volume_Icc]) (measure_mono hsub)
    _ = _ := by
      rw [Real.volume_Icc, ENNReal.toReal_ofReal (by linarith only [hR])]
      dsimp only [R]
      ring

section

open Filter
open scoped ComplexConjugate
/-- Differentiate the oscillatory exponential with real linear phase. -/
private theorem exp_imag_line_hasDerivAt (v t : ℝ) :
    HasDerivAt (fun u : ℝ => Complex.exp ((v : ℂ) * Complex.I * (u : ℂ)))
      ((v : ℂ) * Complex.I * Complex.exp ((v : ℂ) * Complex.I * (t : ℂ))) t := by
  have h := Complex.ofRealCLM.hasDerivAt (x := t)
  have hexp := (h.const_mul ((v : ℂ) * Complex.I)).cexp
  simpa [mul_comm] using hexp
/-- The exponential of a purely imaginary linear phase has unit norm. -/
private theorem norm_exp_imag_line (v t : ℝ) :
    ‖Complex.exp ((v : ℂ) * Complex.I * (t : ℂ))‖ = 1 := by
  rw [Complex.norm_exp]
  simp [Complex.mul_re, Complex.mul_im]

/-- An interval estimate for the kernel with ordinates separated by `v`. -/
private theorem norm_integral_fourier_kernel {a b M D : ℝ} (hab : a ≤ b) (hlen : b - a ≤ 2)
    (hM : 0 ≤ M) (hD : 0 ≤ D) {A A' : ℝ → ℂ}
    (hd : ∀ t ∈ Icc a b, HasDerivAt A (A' t) t) (hc : ContinuousOn A' (Icc a b))
    (hA : ∀ t ∈ Icc a b, ‖A t‖ ≤ M) (hA' : ∀ t ∈ Icc a b, ‖A' t‖ ≤ D) (v : ℝ) :
    ‖∫ t in a..b, A t * Complex.exp ((v : ℂ) * Complex.I * (t : ℂ))‖ ≤
      4 * (M + D) / (1 + |v|) := by
  have hpos : 0 < 1 + |v| := by positivity
  have hMle : 0 ≤ M + D := add_nonneg hM hD
  by_cases hv : |v| ≤ 1
  · have hbound : ‖∫ t in a..b, A t * Complex.exp ((v : ℂ) * Complex.I * (t : ℂ))‖ ≤ 2 * M := by
      refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := M) ?_).trans ?_
      · intro t ht
        rw [norm_mul, norm_exp_imag_line, mul_one]
        exact hA t ((uIcc_of_le hab ▸ uIoc_subset_uIcc) ht)
      · rw [abs_of_nonneg (sub_nonneg.mpr hab)]
        nlinarith only [mul_le_mul_of_nonneg_left hlen hM]
    refine hbound.trans ((le_div_iff₀ hpos).mpr ?_)
    nlinarith only [mul_le_mul_of_nonneg_left hv hM, hD]
  · have hv' : 1 < |v| := lt_of_not_ge hv
    have hv₀ : 0 < |v| := zero_lt_one.trans hv'
    have hc₀ : (v : ℂ) * Complex.I ≠ 0 := by
      exact mul_ne_zero (Complex.ofReal_ne_zero.mpr (abs_pos.mp hv₀)) Complex.I_ne_zero
    let F (t : ℝ) := Complex.exp ((v : ℂ) * Complex.I * (t : ℂ))
    let V (t : ℝ) := ((v : ℂ) * Complex.I)⁻¹ * F t
    have hF : Continuous F := by unfold F; fun_prop
    have hV : Continuous V := continuous_const.mul hF
    have hV' (t : ℝ) : HasDerivAt V (F t) t := by
      have h := (exp_imag_line_hasDerivAt v t).const_mul (((v : ℂ) * Complex.I)⁻¹)
      simpa only [V, F, ← mul_assoc, inv_mul_cancel₀ hc₀, one_mul] using h
    have hn (t : ℝ) : ‖V t‖ = |v|⁻¹ := by
      dsimp only [V, F]
      rw [norm_mul, norm_exp_imag_line, mul_one, norm_inv, norm_mul,
        Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs]
    have hi : (∫ t in a..b, A t * F t) = A b * V b - A a * V a -
        (∫ t in a..b, A' t * V t) := by
      apply intervalIntegral.integral_mul_deriv_eq_deriv_mul_of_hasDerivAt
        (u := A) (v := V)
      · rw [uIcc_of_le hab]
        exact fun t ht => (hd t ht).continuousAt.continuousWithinAt
      · exact hV.continuousOn
      · simpa only [min_eq_left hab, max_eq_right hab] using fun t ht => hd t (Ioo_subset_Icc_self ht)
      · exact fun t _ => hV' t
      · exact (uIcc_of_le hab ▸ hc).intervalIntegrable
      · exact hF.intervalIntegrable _ _
    have hInt : ‖∫ t in a..b, A' t * V t‖ ≤ 2 * D / |v| := by
      refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := D * |v|⁻¹) ?_).trans ?_
      · intro t ht
        rw [norm_mul, hn]
        exact mul_le_mul_of_nonneg_right (hA' t ((uIcc_of_le hab ▸ uIoc_subset_uIcc) ht))
          (inv_nonneg.mpr hv₀.le)
      · rw [abs_of_nonneg (sub_nonneg.mpr hab)]
        calc
          _ ≤ (D * |v|⁻¹) * 2 := mul_le_mul_of_nonneg_left hlen (by positivity)
          _ = _ := by rw [div_eq_mul_inv]; ring
    rw [hi]
    have h1 : ‖A a * V a‖ ≤ M * |v|⁻¹ := by
      rw [norm_mul, hn]
      exact mul_le_mul_of_nonneg_right (hA a ⟨le_rfl, hab⟩) (by positivity)
    have h2 : ‖A b * V b‖ ≤ M * |v|⁻¹ := by
      rw [norm_mul, hn]
      exact mul_le_mul_of_nonneg_right (hA b ⟨hab, le_rfl⟩) (by positivity)
    calc
      _ ≤ ‖A b * V b‖ + ‖A a * V a‖ + ‖∫ t in a..b, A' t * V t‖ :=
        (norm_sub_le _ _).trans (add_le_add_left (norm_sub_le _ _) _)
      _ ≤ 2 * (M + D) / |v| := by
        rw [div_eq_mul_inv] at hInt ⊢
        linarith only [h1, h2, hInt]
      _ ≤ _ := by
        apply (div_le_div_iff₀ hv₀ hpos).2
        nlinarith only [mul_le_mul_of_nonneg_left hv'.le hMle]
/-- Signed logarithmic coordinate β = ±(H/X) exp u on a dyadic arc band. -/
private def logBandPoint (x : Scale) (H sign u : ℝ) : ℝ :=
  sign * (H / x.X) * Real.exp u
/-- The slowly varying amplitude of an individual zero term in logarithmic band coordinates. -/
private def logBandZeroAmplitude {q : ℕ} [NeZero q] (x : Scale) (χ : DirichletCharacter ℂ q)
    (H sign : ℝ) (ρ : nontrivialZeros χ) (u : ℝ) : ℂ :=
  Complex.exp ((ρ : ℂ) * (u : ℂ)) * laplaceZeroTerms x χ (logBandPoint x H sign u) ρ
/-- Explicit logarithmic-coordinate derivative of an individual zero amplitude. -/
private def logBandZeroDerivative {q : ℕ} [NeZero q] (x : Scale) (χ : DirichletCharacter ℂ q)
    (H sign : ℝ) (ρ : nontrivialZeros χ) (u : ℝ) : ℂ :=
  ((ρ : ℂ) * (x.X⁻¹ : ℝ) / laplaceZ x (logBandPoint x H sign u)) *
    logBandZeroAmplitude x χ H sign ρ u
/-- Identify the derivative of the zero amplitude with its explicit formula. -/
private theorem logBandZeroAmplitude_hasDerivAt {q : ℕ} [NeZero q] (x : Scale)
    (χ : DirichletCharacter ℂ q) (H sign : ℝ) (ρ : nontrivialZeros χ) (u : ℝ) :
    HasDerivAt (logBandZeroAmplitude x χ H sign ρ) (logBandZeroDerivative x χ H sign ρ u) u := by
  let Z := fun t => laplaceZ x (logBandPoint x H sign t)
  let c : ℂ := (analyticOrderNatAt χ.LFunction (ρ : ℂ) : ℂ) * Complex.Gamma (ρ : ℂ)
  have hX : 0 < x.X := zero_lt_two.trans_le x.two_le
  have hZre (t : ℝ) : (Z t).re = x.X⁻¹ := laplaceZ_re x _
  have hZ₀ (t : ℝ) : Z t ∈ Complex.slitPlane :=
    Complex.mem_slitPlane_iff.mpr (Or.inl (hZre t ▸ inv_pos.mpr hX))
  have hZ' : HasDerivAt Z (Z u - (x.X⁻¹ : ℝ)) u := by
    have hp := ((Real.hasDerivAt_exp u).const_mul (sign * (H / x.X))).ofReal_comp
    have hd := (hasDerivAt_const u ((x.X⁻¹ : ℝ) : ℂ)).sub
      ((hp.const_mul (2 * (Real.pi : ℂ))).mul_const Complex.I)
    convert hd using 1
    · ext t; simp [Z, laplaceZ, logBandPoint]; ring
    · simp [Z, laplaceZ, logBandPoint]; ring
  have hA : logBandZeroAmplitude x χ H sign ρ =
      fun t : ℝ => c * Complex.exp ((ρ : ℂ) * ((t : ℂ) - Complex.log (Z t))) := by
    funext t
    unfold logBandZeroAmplitude laplaceZeroTerms
    rw [show laplaceZ x (logBandPoint x H sign t) = Z t from rfl,
      Complex.cpow_def_of_ne_zero (Complex.slitPlane_ne_zero (hZ₀ t)), ← mul_assoc,
      mul_comm (Complex.exp ((ρ : ℂ) * (t : ℂ))) _, mul_assoc, ← Complex.exp_add]
    congr 2
    ring
  have hadd := Complex.ofRealCLM.hasDerivAt (x := u)
  have hExp := (((hadd.sub (hZ'.clog_real (hZ₀ u))).const_mul (ρ : ℂ)).cexp.const_mul c)
  rw [hA]
  convert hExp using 1 <;> try rfl
  unfold logBandZeroDerivative
  rw [hA]
  change ((ρ : ℂ) * (x.X⁻¹ : ℝ) / Z u) *
      (c * Complex.exp ((ρ : ℂ) * ((u : ℂ) - Complex.log (Z u)))) =
    c * (Complex.exp ((ρ : ℂ) * ((u : ℂ) - Complex.log (Z u))) *
      ((ρ : ℂ) * (1 - (Z u - (x.X⁻¹ : ℝ)) / Z u)))
  field_simp [Complex.slitPlane_ne_zero (hZ₀ u)]
  ring
/-- The logarithmic-coordinate derivative of the zero amplitude is continuous. -/
private theorem continuous_logBandZeroDerivative {q : ℕ} [NeZero q] (x : Scale)
    (χ : DirichletCharacter ℂ q) (H sign : ℝ) (ρ : nontrivialZeros χ) :
    Continuous (logBandZeroDerivative x χ H sign ρ) := by
  have hC : Continuous (logBandZeroAmplitude x χ H sign ρ) :=
    continuous_iff_continuousAt.mpr fun u => (logBandZeroAmplitude_hasDerivAt x χ H sign ρ u).continuousAt
  have hZ : Continuous fun u => laplaceZ x (logBandPoint x H sign u) := by
    unfold laplaceZ logBandPoint
    fun_prop
  have hZ₀ (u : ℝ) : laplaceZ x (logBandPoint x H sign u) ≠ 0 := by
    have hre := laplaceZ_re x (logBandPoint x H sign u)
    exact fun h => (inv_ne_zero (zero_lt_two.trans_le x.two_le).ne') (by simpa [h] using hre.symm)
  exact (continuous_const.div hZ hZ₀).mul hC
/-- Weight each zero by its multiplicity and exponential decay in its ordinate relative to H. -/
private def zeroBandWeight {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (H : ℝ)
    (ρ : nontrivialZeros χ) : ℝ :=
  (analyticOrderNatAt χ.LFunction (ρ : ℂ) : ℝ) * Real.exp (-(64 * H)⁻¹ * |(ρ : ℂ).im|)
/-- The multiplicity-weighted band contribution is nonnegative. -/
private theorem zeroBandWeight_nonneg {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    (H : ℝ) (ρ : nontrivialZeros χ) : 0 ≤ zeroBandWeight χ H ρ := by
  unfold zeroBandWeight; positivity
/-- In the signed logarithmic coordinates the Laplace parameter has norm at least H/X. -/
private theorem logBandPoint_norm_lower (x : Scale) {H sign u : ℝ} (hH : 0 < H) (hs : |sign| = 1)
    (hu : Real.log (1 / 2) ≤ u) : H / x.X ≤ ‖laplaceZ x (logBandPoint x H sign u)‖ := by
  let β := logBandPoint x H sign u
  have hx : 0 < x.X := zero_lt_two.trans_le x.two_le
  have hβ : |β| = H / x.X * Real.exp u := by
    dsimp only [β, logBandPoint]
    rw [abs_mul, abs_mul, hs, one_mul, abs_of_pos (by positivity : 0 < H / x.X),
      abs_of_pos (Real.exp_pos _)]
  have hE : (1 / 2 : ℝ) ≤ Real.exp u := by
    simpa only [Real.exp_log (by norm_num : (0 : ℝ) < 1 / 2)] using Real.exp_le_exp.mpr hu
  apply le_trans _ (Complex.abs_im_le_norm (laplaceZ x β))
  rw [laplaceZ_im, abs_neg, abs_mul, abs_of_pos (by positivity : 0 < 2 * Real.pi), hβ]
  have hPi : 1 ≤ 2 * Real.pi * Real.exp u := by
    have h := mul_le_mul_of_nonneg_left hE (by positivity : 0 ≤ 2 * Real.pi)
    linarith only [h, Real.pi_gt_three]
  calc
    _ ≤ (H / x.X) * (2 * Real.pi * Real.exp u) := le_mul_of_one_le_right (by positivity) hPi
    _ = _ := by ring
/-- Bound a single Laplace zero term by its band weight times a decaying ordinate factor. -/
private theorem laplaceZeroTerm_logBand_bound (hGRH : DirichletLZerosOnLine) {q : ℕ} [NeZero q]
    (χ : DirichletCharacter ℂ q) (x : Scale) {H sign u : ℝ} (hH : 1 ≤ H) (hs : |sign| = 1)
    (hu : u ∈ Icc (Real.log (1 / 2)) (Real.log 2)) (ρ : nontrivialZeros χ) :
    ‖laplaceZeroTerms x χ (logBandPoint x H sign u) ρ‖ ≤
      (Real.sqrt (2 * Real.pi) * Real.sqrt (x.X / H)) *
        (zeroBandWeight χ H ρ * Real.exp (-(64 * H)⁻¹ * |(ρ : ℂ).im|)) := by
  let β := logBandPoint x H sign u
  have hx : 0 < x.X := zero_lt_two.trans_le x.two_le
  have hHp : 0 < H := zero_lt_one.trans_le hH
  have hβ : |β| = H / x.X * Real.exp u := by
    dsimp only [β, logBandPoint]
    rw [abs_mul, abs_mul, hs, one_mul, abs_of_pos (by positivity : 0 < H / x.X),
      abs_of_pos (Real.exp_pos _)]
  have hu₂ : Real.exp u ≤ 2 := by
    simpa only [Real.exp_log (by norm_num : (0 : ℝ) < 2)] using Real.exp_le_exp.mpr hu.2
  have hZ : H / x.X ≤ ‖laplaceZ x β‖ := logBandPoint_norm_lower x hHp hs hu.1
  have hZinv : ‖laplaceZ x β‖⁻¹ ≤ x.X / H := by
    simpa only [inv_div] using inv_anti₀ (div_pos hHp hx) hZ
  have hGap : (32 * H)⁻¹ ≤ (8 * (1 + x.X * |β|))⁻¹ := by
    apply inv_anti₀ (by positivity)
    rw [hβ, ← mul_assoc, (show x.X * (H / x.X) = H by field_simp [hx.ne'])]
    nlinarith only [hH, mul_le_mul_of_nonneg_left hu₂ hHp.le]
  have hExp : Real.exp (-(8 * (1 + x.X * |β|))⁻¹ * |(ρ : ℂ).im|) ≤
      Real.exp (-(64 * H)⁻¹ * |(ρ : ℂ).im|) * Real.exp (-(64 * H)⁻¹ * |(ρ : ℂ).im|) := by
    rw [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    have heq : -(64 * H)⁻¹ * |(ρ : ℂ).im| + -(64 * H)⁻¹ * |(ρ : ℂ).im| =
        -(32 * H)⁻¹ * |(ρ : ℂ).im| := by field_simp [hHp.ne']; ring
    rw [heq]
    exact mul_le_mul_of_nonneg_right (neg_le_neg hGap) (abs_nonneg _)
  refine (norm_laplaceZeroTerms_le hGRH χ x β ρ).trans ?_
  simp only [zeroBandWeight, mul_assoc]
  gcongr
/-- The zero amplitude and its first derivative admit the same bound on the logarithmic band. -/
private theorem logBandZeroAmplitude_bounds (hGRH : DirichletLZerosOnLine) {q : ℕ} [NeZero q]
    (χ : DirichletCharacter ℂ q) (x : Scale) {H sign u : ℝ} (hH : 1 ≤ H) (hs : |sign| = 1)
    (hu : u ∈ Icc (Real.log (1 / 2)) (Real.log 2)) (ρ : nontrivialZeros χ) :
    let B := 128 * (Real.sqrt (2 * Real.pi) * Real.sqrt (x.X / H)) * zeroBandWeight χ H ρ
    ‖logBandZeroAmplitude x χ H sign ρ u‖ ≤ B ∧
      ‖logBandZeroDerivative x χ H sign ρ u‖ ≤ B := by
  let β := logBandPoint x H sign u
  let G := Real.sqrt (2 * Real.pi) * Real.sqrt (x.X / H)
  let w := zeroBandWeight χ H ρ
  let v := |(ρ : ℂ).im| / H
  have hx : 0 < x.X := zero_lt_two.trans_le x.two_le
  have hHp : 0 < H := zero_lt_one.trans_le hH
  have hv : 0 ≤ v := by dsimp [v]; positivity
  have hG : 0 ≤ G := by dsimp [G]; positivity
  have hw : 0 ≤ w := zeroBandWeight_nonneg χ H ρ
  have hρ : (ρ : ℂ).re = 1 / 2 := hGRH q χ ρ ρ.property.1 ρ.property.2.1 ρ.property.2.2
  have hExp : ‖Complex.exp ((ρ : ℂ) * (u : ℂ))‖ ≤ 2 := by
    rw [Complex.norm_exp, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero, hρ]
    calc
      _ ≤ Real.exp (Real.log 2) := Real.exp_le_exp.mpr (by
        have hn : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
        have ht := hu.2
        linarith only [ht, hn])
      _ = _ := Real.exp_log (by norm_num)
  have hdamp : -(64 * H)⁻¹ * |(ρ : ℂ).im| = -v / 64 := by
    dsimp only [v]; field_simp [hHp.ne']
  have hAmp : ‖logBandZeroAmplitude x χ H sign ρ u‖ ≤ 2 * G * w * Real.exp (-v / 64) := by
    rw [logBandZeroAmplitude, norm_mul]
    have he := laplaceZeroTerm_logBand_bound hGRH χ x hH hs hu ρ
    rw [hdamp] at he
    exact (mul_le_mul hExp he (norm_nonneg _) (by norm_num)).trans_eq (by dsimp only [G, w]; ring)
  have hZ : H / x.X ≤ ‖laplaceZ x β‖ := logBandPoint_norm_lower x hHp hs hu.1
  have hRatio : ‖(ρ : ℂ) * (x.X⁻¹ : ℝ) / laplaceZ x β‖ ≤ 1 + v := by
    rw [norm_div, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hx)]
    have hρnorm := Complex.norm_le_abs_re_add_abs_im (ρ : ℂ)
    rw [hρ, abs_of_pos (by norm_num : 0 < (1 : ℝ) / 2)] at hρnorm
    calc
      _ ≤ ((1 / 2 + |(ρ : ℂ).im|) * x.X⁻¹) / (H / x.X) :=
        div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_right hρnorm (by positivity))
          (div_pos hHp hx) hZ
      _ = 1 / (2 * H) + v := by dsimp only [v]; field_simp [hHp.ne', hx.ne']
      _ ≤ _ := by
        have h : (1 : ℝ) / (2 * H) ≤ 1 := (div_le_one (by positivity : 0 < 2 * H)).2 (by linarith only [hH])
        linarith only [h]
  have hdamp' : (1 + v) * Real.exp (-v / 64) ≤ 64 := by
    have h := Real.add_one_le_exp (v / 64)
    calc
      _ ≤ (64 * Real.exp (v / 64)) * Real.exp (-v / 64) :=
        mul_le_mul_of_nonneg_right (by linarith only [h]) (Real.exp_pos _).le
      _ = 64 := by rw [mul_assoc, ← Real.exp_add, show v / 64 + -v / 64 = 0 by ring,
          Real.exp_zero, mul_one]
  have hbase : ‖logBandZeroAmplitude x χ H sign ρ u‖ ≤ 128 * G * w := by
    calc
      _ ≤ 2 * G * w * Real.exp (-v / 64) := hAmp
      _ ≤ 2 * G * w * 1 := mul_le_mul_of_nonneg_left (Real.exp_le_one_iff.mpr (by linarith only [hv]))
        (by positivity)
      _ ≤ _ := by nlinarith only [mul_nonneg hG hw]
  change _ ≤ 128 * G * w ∧ _ ≤ 128 * G * w
  refine ⟨hbase, ?_⟩
  rw [logBandZeroDerivative, norm_mul]
  calc
    _ ≤ (1 + v) * (2 * G * w * Real.exp (-v / 64)) :=
      mul_le_mul hRatio hAmp (norm_nonneg _) (by positivity)
    _ = 2 * G * w * ((1 + v) * Real.exp (-v / 64)) := by ring
    _ ≤ 2 * G * w * 64 := mul_le_mul_of_nonneg_left hdamp' (by positivity)
    _ = _ := by ring

/-- Finite exponential sums with slowly varying amplitudes, weighted by the ordinates' gaps. -/
private theorem integral_norm_sq_finite_exponential_le {ι : Type*} (S : Finset ι)
    {a b : ℝ} (hab : a ≤ b) (hlen : b - a ≤ 2) (γ M : ι → ℝ) (A D : ι → ℝ → ℂ)
    (hM : ∀ i, 0 ≤ M i) (hD : ∀ i t, HasDerivAt (A i) (D i t) t)
    (hCD : ∀ i, Continuous (D i))
    (hB : ∀ i t, t ∈ Icc a b → ‖A i t‖ ≤ M i ∧ ‖D i t‖ ≤ M i) :
    (∫ t in a..b, ‖∑ i ∈ S, A i t * Complex.exp ((-(γ i) : ℝ) * Complex.I * (t : ℂ))‖ ^ 2) ≤
      12 * ∑ i ∈ S, ∑ j ∈ S, M i * M j / (1 + |γ j - γ i|) := by
  let P (i j : ι) (t : ℝ) :=
    A i t * conj (A j t) * Complex.exp (((γ j - γ i : ℝ) : ℂ) * Complex.I * (t : ℂ))
  let F (i : ι) (t : ℝ) := A i t * Complex.exp ((-(γ i) : ℝ) * Complex.I * (t : ℂ))
  have hCA (i : ι) : Continuous (A i) :=
    continuous_iff_continuousAt.mpr fun t => (hD i t).continuousAt
  have hCJ (i : ι) (t : ℝ) : HasDerivAt (fun u => conj (A i u)) (conj (D i t)) t :=
    (Complex.conjCLE.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t (hD i t))
  have hPairs (t : ℝ) : (↑(‖∑ i ∈ S, F i t‖ ^ 2) : ℂ) = ∑ i ∈ S, ∑ j ∈ S, P i j t := by
    rw [Complex.sq_norm, ← Complex.mul_conj, map_sum, Finset.sum_mul_sum]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    simp only [F, P, map_mul, ← Complex.exp_conj, Complex.conj_I, Complex.conj_ofReal]
    calc
      _ = (A i t * conj (A j t)) * (Complex.exp (↑(-γ i) * Complex.I * ↑t) *
          Complex.exp (↑(-γ j) * -Complex.I * ↑t)) := by ring
      _ = _ := by rw [← Complex.exp_add]; push_cast; congr 2; ring
  have hCP (i j : ι) : Continuous (P i j) := by
    unfold P
    exact ((hCA i).mul (Complex.continuous_conj.comp (hCA j))).mul (by fun_prop)
  have hInt (i j : ι) : IntervalIntegrable (P i j) volume a b := (hCP i j).intervalIntegrable _ _
  change (∫ t in a..b, ‖∑ i ∈ S, F i t‖ ^ 2) ≤ _
  calc
    _ ≤ |∫ t in a..b, ‖∑ i ∈ S, F i t‖ ^ 2| := le_abs_self _
    _ = ‖∫ t in a..b, ∑ i ∈ S, ∑ j ∈ S, P i j t‖ := by
      rw [← Real.norm_eq_abs, ← Complex.norm_real, ← intervalIntegral.integral_ofReal
        (f := fun t => ‖∑ i ∈ S, F i t‖ ^ 2)]
      simp_rw [hPairs]
    _ = ‖∑ i ∈ S, ∑ j ∈ S, ∫ t in a..b, P i j t‖ := by
      rw [intervalIntegral.integral_finsetSum]
      · simp_rw [intervalIntegral.integral_finsetSum fun j _ => hInt _ j]
      · exact fun i _ => (continuous_finsetSum _ (fun j _ => hCP i j)).intervalIntegrable _ _
    _ ≤ ∑ i ∈ S, ∑ j ∈ S, ‖∫ t in a..b, P i j t‖ :=
      (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => norm_sum_le _ _)
    _ ≤ _ := by
      rw [Finset.mul_sum]
      refine Finset.sum_le_sum fun i _ => ?_
      rw [Finset.mul_sum]
      refine Finset.sum_le_sum fun j _ => ?_
      let B (t : ℝ) := D i t * conj (A j t) + A i t * conj (D j t)
      have hCB : Continuous B := by
        unfold B
        exact ((hCD i).mul (Complex.continuous_conj.comp (hCA j))).add
          ((hCA i).mul (Complex.continuous_conj.comp (hCD j)))
      have hderiv t (_ht : t ∈ Icc a b) :
          HasDerivAt (fun u => A i u * conj (A j u)) (B t) t := by
        rw [show B t = D i t * conj (A j t) + A i t * conj (D j t) from rfl]
        exact (hD i t).mul (hCJ j t)
      have hb₁ t (ht : t ∈ Icc a b) : ‖A i t * conj (A j t)‖ ≤ M i * M j := by
        rw [norm_mul, Complex.norm_conj]
        exact mul_le_mul ((hB i t ht).1) ((hB j t ht).1) (norm_nonneg _) (hM i)
      have hb₂ t (ht : t ∈ Icc a b) : ‖B t‖ ≤ 2 * (M i * M j) := by
        unfold B
        refine (norm_add_le _ _).trans ?_
        rw [norm_mul, norm_mul, Complex.norm_conj, Complex.norm_conj]
        have h₁ := mul_le_mul ((hB i t ht).2) ((hB j t ht).1) (norm_nonneg _) (hM i)
        have h₂ := mul_le_mul ((hB i t ht).1) ((hB j t ht).2) (norm_nonneg _) (hM i)
        linarith only [h₁, h₂]
      have hn := norm_integral_fourier_kernel hab hlen (mul_nonneg (hM i) (hM j))
        (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) (mul_nonneg (hM i) (hM j))) hderiv
        hCB.continuousOn hb₁ hb₂ (γ j - γ i)
      exact hn.trans_eq (by rw [← mul_div_assoc]; ring)
/-- Identify a finite sum of reciprocal successors with the real harmonic number. -/
private theorem sum_range_inv_succ_eq_harmonic (n : ℕ) :
    (∑ k ∈ Finset.range n, (1 + (k : ℝ))⁻¹) = (harmonic n : ℝ) := by
  rw [harmonic_eq_sum_Icc, Rat.cast_sum]
  simp only [Rat.cast_inv, Rat.cast_natCast]
  have heq : Finset.Icc 1 n = Finset.Ico 1 (n + 1) := by
    ext j; simp
  rw [Finset.range_eq_Ico, heq,
    ← Finset.sum_Ico_add (fun k : ℕ => (k : ℝ)⁻¹) 0 n 1]
  simp [add_comm]

/-- A unit-window zero count bounds each row of the inverse-gap matrix. -/
private theorem zeroOrdinateGap_row_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (x : Scale)
      (H t : ℝ) (S : Finset (nontrivialZeros χ)),
      (q : ℝ) ≤ 2 * x.X → 0 < H → |t| ≤ x.X ^ 2 →
      (∀ ρ ∈ S, |(ρ : ℂ).im| ≤ x.X ^ 2) →
      (∑ ρ ∈ S, zeroBandWeight χ H ρ / (1 + |(ρ : ℂ).im - t|)) ≤ C * x.log ^ 2 := by
  classical
  obtain ⟨C, hC, hc⟩ := zeroWindow_count
  refine ⟨18 * C, by positivity, ?_⟩
  intro q _ χ x H t S hq hH ht hS
  let k (ρ : nontrivialZeros χ) := ⌊|(ρ : ℂ).im - t|⌋₊
  let n := ⌊2 * x.X ^ 2⌋₊ + 1
  have hx : 0 < x.X := zero_lt_two.trans_le x.two_le
  have hx₂ : 4 ≤ x.X ^ 2 := by nlinarith only [pow_le_pow_left₀ (by norm_num : 0 ≤ (2 : ℝ)) x.two_le 2]
  have hq₀ : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  have hL := one_le_scale_log x
  have hkn (ρ : nontrivialZeros χ) (hρ : ρ ∈ S) : k ρ ∈ Finset.range n := by
    apply Finset.mem_range.mpr
    have hdiff := (abs_sub ((ρ : ℂ).im) t).trans (add_le_add (hS ρ hρ) ht)
    have hle : |(ρ : ℂ).im - t| ≤ 2 * x.X ^ 2 := by linarith only [hdiff]
    exact Nat.lt_succ_of_le (Nat.floor_mono hle)
  have hlog (u : ℝ) (hu : |u| ≤ 3 * x.X ^ 2) : Real.log ((q : ℝ) * (|u| + 2)) ≤ 3 * x.log := by
    have hp : (q : ℝ) * (|u| + 2) ≤ (2 * x.X) ^ (3 : ℕ) := by
      calc
        _ ≤ (2 * x.X) * (4 * x.X ^ 2) :=
          mul_le_mul hq (by linarith only [hu, hx₂]) (by positivity) (by positivity)
        _ = _ := by ring
    simpa [Real.log_pow, Scale.log] using Real.log_le_log (by positivity : 0 < (q : ℝ) * (|u| + 2)) hp
  have hF (j : ℕ) (hj : j ∈ Finset.range n) :
      ∑ ρ ∈ S.filter (fun ρ => k ρ = j), (analyticOrderNatAt χ.LFunction (ρ : ℂ) : ℝ) ≤ 6 * C * x.log := by
    let V := S.filter (fun ρ => k ρ = j)
    have hJ : (j : ℝ) ≤ 2 * x.X ^ 2 := by
      have hle : j ≤ ⌊2 * x.X ^ 2⌋₊ := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
      exact (Nat.cast_le.mpr hle).trans (Nat.floor_le (by positivity))
    have hrange (ρ : nontrivialZeros χ) (hρ : ρ ∈ V) :
        (j : ℝ) ≤ |(ρ : ℂ).im - t| ∧ |(ρ : ℂ).im - t| < j + 1 := by
      have hk : k ρ = j := (Finset.mem_filter.mp hρ).2
      unfold k at hk
      rw [← hk]
      exact ⟨Nat.floor_le (abs_nonneg _), Nat.lt_floor_add_one _⟩
    change ∑ ρ ∈ V, _ ≤ _
    rw [← Finset.sum_filter_add_sum_filter_not V (fun ρ => t ≤ (ρ : ℂ).im)]
    have hp := sum_zeroOrders_le_window χ (t + j) (V.filter fun ρ => t ≤ (ρ : ℂ).im) (by
      intro ρ hρ
      obtain ⟨hρ, hs⟩ := Finset.mem_filter.mp hρ
      have ⟨h₁, h₂⟩ := hrange ρ hρ
      rw [abs_of_nonneg (sub_nonneg.mpr hs)] at h₁ h₂
      exact ⟨ρ.property, abs_le.mpr ⟨by linarith only [h₁], by linarith only [h₂]⟩⟩)
    have hm := sum_zeroOrders_le_window χ (t - j) (V.filter fun ρ => ¬t ≤ (ρ : ℂ).im) (by
      intro ρ hρ
      obtain ⟨hρ, hs⟩ := Finset.mem_filter.mp hρ
      have ⟨h₁, h₂⟩ := hrange ρ hρ
      rw [abs_of_neg (sub_neg.mpr (lt_of_not_ge hs))] at h₁ h₂
      exact ⟨ρ.property, abs_le.mpr ⟨by linarith only [h₂], by linarith only [h₁]⟩⟩)
    have hpLog := hlog (t + j) ((abs_add_le t (j : ℝ)).trans (by
      rw [show |(j : ℝ)| = (j : ℝ) from abs_of_nonneg (Nat.cast_nonneg j)]
      linarith only [ht, hJ]))
    have hmLog := hlog (t - j) ((abs_sub t (j : ℝ)).trans (by
      rw [show |(j : ℝ)| = (j : ℝ) from abs_of_nonneg (Nat.cast_nonneg j)]
      linarith only [ht, hJ]))
    have hp' := hp.trans ((hc q χ (t + j)).2.trans (mul_le_mul_of_nonneg_left hpLog hC.le))
    have hm' := hm.trans ((hc q χ (t - j)).2.trans (mul_le_mul_of_nonneg_left hmLog hC.le))
    linarith only [hp', hm']
  rw [← Finset.sum_fiberwise_of_maps_to hkn]
  calc
    _ ≤ ∑ j ∈ Finset.range n, 6 * C * x.log * (1 + (j : ℝ))⁻¹ := by
      refine Finset.sum_le_sum fun j hj => ?_
      calc
        _ ≤ ∑ ρ ∈ S.filter (fun ρ => k ρ = j),
            (analyticOrderNatAt χ.LFunction (ρ : ℂ) : ℝ) * (1 + (j : ℝ))⁻¹ := by
          refine Finset.sum_le_sum fun ρ hρ => ?_
          have hjle : (j : ℝ) ≤ |(ρ : ℂ).im - t| := by
            rw [← (Finset.mem_filter.mp hρ).2]
            exact Nat.floor_le (abs_nonneg _)
          have hExp : Real.exp (-(64 * H)⁻¹ * |(ρ : ℂ).im|) ≤ 1 :=
            Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg
              (neg_nonpos.mpr (by positivity : 0 ≤ (64 * H)⁻¹)) (abs_nonneg _))
          rw [div_eq_mul_inv, zeroBandWeight]
          refine mul_le_mul ?_ ?_ (by positivity) (by positivity)
          · exact mul_le_of_le_one_right (by positivity) hExp
          · exact inv_anti₀ (by positivity) (add_le_add_right hjle 1)
        _ = (∑ ρ ∈ S.filter (fun ρ => k ρ = j), (analyticOrderNatAt χ.LFunction (ρ : ℂ) : ℝ)) *
            (1 + (j : ℝ))⁻¹ := by rw [Finset.sum_mul]
        _ ≤ _ := mul_le_mul_of_nonneg_right (hF j hj) (by positivity)
    _ = 6 * C * x.log * (harmonic n : ℝ) := by rw [← Finset.mul_sum, sum_range_inv_succ_eq_harmonic]
    _ ≤ _ := by
      have hn₀ : (0 : ℝ) < n := by exact_mod_cast Nat.succ_pos _
      have hn : (n : ℝ) ≤ (2 * x.X) ^ (2 : ℕ) := by
        have hf := Nat.floor_le (show 0 ≤ 2 * x.X ^ 2 by positivity)
        dsimp only [n]
        rw [Nat.cast_add, Nat.cast_one]
        nlinarith only [hf, hx₂]
      have hl : Real.log n ≤ 2 * x.log := by
        simpa [Real.log_pow, Scale.log] using Real.log_le_log hn₀ hn
      have h := (harmonic_le_one_add_log n).trans (show 1 + Real.log n ≤ 3 * x.log by
        linarith only [hl, hL])
      exact (mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ 6 * C * x.log)).trans_eq (by ring)
/-- The band weights are summable with total mass of order H log(2X). -/
private theorem zeroBandWeight_sum_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (x : Scale) (H : ℝ),
      (q : ℝ) ≤ 2 * x.X → 1 ≤ H → H ≤ 2 * x.X →
      Summable (zeroBandWeight χ H) ∧ (∑' ρ, zeroBandWeight χ H ρ) ≤ C * H * x.log := by
  obtain ⟨A, hA, hsum⟩ := weightedZeroOrders_summable
  refine ⟨512 * A, by positivity, ?_⟩
  intro q _ χ x H hq hH hHX
  let d := (64 * H)⁻¹
  have hd : 0 < d := by dsimp [d]; positivity
  have hd₁ : d ≤ 1 := by
    dsimp [d]
    rw [inv_le_one₀ (by positivity : 0 < 64 * H)]
    linarith only [hH]
  obtain ⟨hs, hs'⟩ := hsum q χ d hd hd₁
  refine ⟨hs, hs'.trans ?_⟩
  have hx : 0 < x.X := zero_lt_two.trans_le x.two_le
  have hsmall : 256 ≤ (2 * x.X) ^ (4 : ℕ) := by
    have h := pow_le_pow_left₀ (by norm_num : 0 ≤ (4 : ℝ))
      (by linarith only [x.two_le] : 4 ≤ 2 * x.X) 4
    norm_num at h ⊢
    exact h
  have hpow : 64 * H + 2 ≤ (2 * x.X) ^ (5 : ℕ) := by
    rw [pow_succ]
    have h := mul_le_mul_of_nonneg_right hsmall (by positivity : 0 ≤ 2 * x.X)
    linarith only [h, hHX, x.two_le]
  have hqp : (q : ℝ) * (d⁻¹ + 2) ≤ (2 * x.X) ^ (6 : ℕ) := by
    rw [show d⁻¹ = 64 * H by simp [d], pow_succ, mul_comm ((2 * x.X) ^ 5)]
    exact mul_le_mul hq hpow (by positivity) (by positivity)
  have hl : Real.log ((q : ℝ) * (d⁻¹ + 2)) ≤ 6 * x.log := by
    have hq₀ : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
    simpa [Real.log_pow, Scale.log] using Real.log_le_log (by positivity : 0 < (q : ℝ) * (d⁻¹ + 2)) hqp
  have hL := one_le_scale_log x
  refine (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left
    (show _ ≤ 8 * x.log by linarith only [hl, hL]) hA.le) hd.le).trans_eq ?_
  dsimp only [d]
  rw [div_inv_eq_mul]
  ring
/-- Each Laplace zero term is continuous in the real arc offset. -/
private theorem continuous_laplaceZeroTerm_band {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    (x : Scale) (ρ : nontrivialZeros χ) : Continuous (fun β => laplaceZeroTerms x χ β ρ) := by
  have hZ : Continuous (laplaceZ x) := by unfold laplaceZ; fun_prop
  have hS (β : ℝ) : laplaceZ x β ∈ Complex.slitPlane := by
    apply Complex.mem_slitPlane_iff.mpr
    left
    rw [laplaceZ_re]
    exact inv_pos.mpr (zero_lt_two.trans_le x.two_le)
  simp_rw [laplaceZeroTerms, Complex.cpow_def_of_ne_zero (Complex.slitPlane_ne_zero (hS _))]
  exact continuous_const.mul ((hZ.clog hS).mul_const _).cexp
/-- Bound the logarithmic-band mean square of a finite zero sum by weighted pairs of zero ordinates. -/
private theorem integral_truncated_zeroSum_logBand_le (hGRH : DirichletLZerosOnLine)
    {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (x : Scale) {H sign : ℝ} (hH : 1 ≤ H)
    (hSign : |sign| = 1) (S : Finset (nontrivialZeros χ)) :
    let G := Real.sqrt (2 * Real.pi) * Real.sqrt (x.X / H)
    let w := zeroBandWeight χ H
    (∫ u in Real.log (1 / 2)..Real.log 2,
        ‖∑ ρ ∈ S, laplaceZeroTerms x χ (logBandPoint x H sign u) ρ‖ ^ 2 * Real.exp u) ≤
      12 * (128 * G) ^ 2 * (∑ ρ ∈ S, ∑ σ ∈ S, w ρ * w σ / (1 + |(σ : ℂ).im - (ρ : ℂ).im|)) := by
  let a := Real.log (1 / 2)
  let b := Real.log 2
  let G := Real.sqrt (2 * Real.pi) * Real.sqrt (x.X / H)
  let w := zeroBandWeight χ H
  let γ (ρ : nontrivialZeros χ) := (ρ : ℂ).im
  let A := logBandZeroAmplitude x χ H sign
  let D := logBandZeroDerivative x χ H sign
  have ha : a = -b := by
    dsimp only [a, b]
    rw [one_div, Real.log_inv]
  have h₀ : 0 ≤ b := Real.log_nonneg (by norm_num)
  have hab : a ≤ b := by linarith only [ha, h₀]
  have hlen : b - a ≤ 2 := by
    have h := Real.log_two_lt_d9
    dsimp only [b] at *
    linarith only [ha, h]
  have hM (ρ : nontrivialZeros χ) : 0 ≤ 128 * G * w ρ := by
    have hw := zeroBandWeight_nonneg χ H ρ
    dsimp only [G]
    positivity
  have hD (ρ : nontrivialZeros χ) (u : ℝ) : HasDerivAt (A ρ) (D ρ u) u :=
    logBandZeroAmplitude_hasDerivAt x χ H sign ρ u
  have hCD (ρ : nontrivialZeros χ) : Continuous (D ρ) :=
    continuous_logBandZeroDerivative x χ H sign ρ
  have hB (ρ : nontrivialZeros χ) (u : ℝ) (hu : u ∈ Icc a b) :
      ‖A ρ u‖ ≤ 128 * G * w ρ ∧ ‖D ρ u‖ ≤ 128 * G * w ρ :=
    logBandZeroAmplitude_bounds hGRH χ x hH hSign hu ρ
  have hn := integral_norm_sq_finite_exponential_le S hab hlen γ (fun ρ => 128 * G * w ρ) A D hM hD hCD hB
  have hterm (u : ℝ) (ρ : nontrivialZeros χ) :
      A ρ u * Complex.exp ((-(γ ρ) : ℝ) * Complex.I * (u : ℂ)) =
        (Real.exp (u / 2) : ℂ) * laplaceZeroTerms x χ (logBandPoint x H sign u) ρ := by
    have hre : (ρ : ℂ).re = 1 / 2 := hGRH q χ ρ ρ.property.1 ρ.property.2.1 ρ.property.2.2
    have hρ : (ρ : ℂ) = 1 / 2 + ((γ ρ : ℝ) : ℂ) * Complex.I := by
      simpa only [γ, hre, Complex.ofReal_div, Complex.ofReal_one, Complex.ofReal_ofNat] using
        (Complex.re_add_im (ρ : ℂ)).symm
    dsimp only [A, logBandZeroAmplitude]
    rw [mul_right_comm, ← Complex.exp_add, Complex.ofReal_exp]
    congr 2
    conv_lhs => rw [hρ]
    push_cast
    ring
  have he (u : ℝ) : ‖∑ ρ ∈ S, A ρ u * Complex.exp ((-(γ ρ) : ℝ) * Complex.I * (u : ℂ))‖ ^ 2 =
      ‖∑ ρ ∈ S, laplaceZeroTerms x χ (logBandPoint x H sign u) ρ‖ ^ 2 * Real.exp u := by
    simp_rw [hterm]
    rw [← Finset.mul_sum, norm_mul, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos (Real.exp_pos _), mul_pow]
    rw [← Real.exp_nat_mul, show (↑(2 : ℕ) : ℝ) * (u / 2) = u by push_cast; ring]
    ring
  simp_rw [he] at hn
  refine hn.trans_eq ?_
  change 12 * (∑ ρ ∈ S, ∑ σ ∈ S, (128 * G * w ρ) * (128 * G * w σ) /
    (1 + |γ σ - γ ρ|)) = 12 * (128 * G) ^ 2 * (∑ ρ ∈ S, ∑ σ ∈ S, w ρ * w σ / (1 + |γ σ - γ ρ|))
  simp_rw [mul_assoc, Finset.mul_sum]
  refine Finset.sum_congr rfl fun ρ _ => Finset.sum_congr rfl fun σ _ => ?_
  ring
/-- Change the real band-offset integral to a logarithmic integral with its Jacobian. -/
private theorem integral_logBand_change (x : Scale) (H sign : ℝ) {f : ℝ → ℝ} (hf : Continuous f) :
    (∫ β in logBandPoint x H sign (Real.log (1 / 2))..logBandPoint x H sign (Real.log 2), f β) =
      (sign * (H / x.X)) * (∫ u in Real.log (1 / 2)..Real.log 2,
        f (logBandPoint x H sign u) * Real.exp u) := by
  have h (u : ℝ) : HasDerivAt (logBandPoint x H sign) (logBandPoint x H sign u) u :=
    (Real.hasDerivAt_exp u).const_mul _
  have hc : Continuous (logBandPoint x H sign) := continuous_const.mul Real.continuous_exp
  rw [← intervalIntegral.integral_comp_mul_deriv (fun u _ => h u) hc.continuousOn hf,
    ← intervalIntegral.integral_const_mul]
  congr 1
  funext u
  simp only [Function.comp_apply, logBandPoint]
  ring
/-- Obtain a signed logarithmic coordinate for each offset in the specified dyadic size range. -/
private theorem logBand_coordinates (x : Scale) {H β : ℝ} (hH : 0 < H)
    (hβ₁ : H / x.X * (1 / 2) ≤ |β|) (hβ₂ : |β| ≤ H / x.X * 2) :
    ∃ sign u, |sign| = 1 ∧ u ∈ Icc (Real.log (1 / 2)) (Real.log 2) ∧
      logBandPoint x H sign u = β := by
  let sign : ℝ := if 0 ≤ β then 1 else -1
  let u := Real.log (|β| / (H / x.X))
  have hx : 0 < x.X := zero_lt_two.trans_le x.two_le
  have hp : 0 < H / x.X := div_pos hH hx
  have hβ : 0 < |β| := (by positivity : 0 < H / x.X * (1 / 2)).trans_le hβ₁
  have hE : Real.exp u = |β| / (H / x.X) := Real.exp_log (by positivity)
  have hs : |sign| = 1 := by dsimp only [sign]; split <;> norm_num
  refine ⟨sign, u, hs, ⟨?_, ?_⟩, ?_⟩
  · apply Real.exp_le_exp.mp
    rw [Real.exp_log (by norm_num : (0 : ℝ) < 1 / 2), hE]
    exact (le_div_iff₀ hp).2 (by simpa [mul_comm] using hβ₁)
  · apply Real.exp_le_exp.mp
    rw [Real.exp_log (by norm_num : (0 : ℝ) < 2), hE]
    exact (div_le_iff₀ hp).2 (by simpa [mul_comm] using hβ₂)
  · dsimp only [logBandPoint]
    rw [hE]
    have he : sign * (H / x.X) * (|β| / (H / x.X)) = sign * |β| := by field_simp [hp.ne']
    rw [he]
    by_cases hb : 0 ≤ β
    · simp [sign, hb, abs_of_nonneg hb]
    · simp [sign, hb, abs_of_neg (lt_of_not_ge hb)]
/-- Above height X² the exponential tail is bounded by a constant times 1/H. -/
private theorem exponential_height_tail_le (x : Scale) {H t : ℝ} (hH : 0 < H)
    (hHX : H ≤ 2 * x.X) (ht : x.X ^ 2 ≤ |t|) :
    Real.exp (-(64 * H)⁻¹ * |t|) ≤ 256 / H := by
  let u := (64 * H)⁻¹ * |t|
  have hX : 0 < x.X := zero_lt_two.trans_le x.two_le
  have h := pow_le_pow_left₀ hH.le hHX 2
  have hsmall : H ≤ 256 * u := by
    dsimp only [u]
    calc
      H = H ^ 2 / H := by field_simp [hH.ne']
      _ ≤ (4 * |t|) / H := div_le_div_of_nonneg_right (by nlinarith only [h, ht]) hH.le
      _ = _ := by field_simp [hH.ne']; ring
  rw [neg_mul]
  apply (le_div_iff₀ hH).2
  change Real.exp (-u) * H ≤ _
  calc
    _ ≤ Real.exp (-u) * (256 * u) := mul_le_mul_of_nonneg_left hsmall (Real.exp_pos _).le
    _ ≤ Real.exp (-u) * (256 * Real.exp u) := by
      have he : u ≤ Real.exp u := by linarith only [Real.add_one_le_exp u]
      gcongr
    _ = _ := by rw [mul_left_comm, ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one]

/-- In logarithmic arc coordinates, integration by parts gives cancellation in the zero ordinate gap. -/
theorem laplaceZeroSum_bandMeanSquare_large (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, ∃ B : ℕ, 0 < C ∧
      ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (H : ℝ),
        (q : ℝ) ≤ 2 * x.X → χ.IsPrimitive → 2 ≤ H →
        (∫ β in arcBand x H, ‖laplaceZeroSum x χ β‖ ^ 2) ≤ C * H * x.log ^ B := by
  classical
  obtain ⟨R, hR, hRow⟩ := zeroOrdinateGap_row_bound
  obtain ⟨A, hA, hWeight⟩ := zeroBandWeight_sum_bound
  obtain ⟨_, _, hConverge⟩ := laplaceZeroTerms_summable_and_pointwise hGRH
  let K := 12 * (128 : ℝ) ^ 2 * (2 * Real.pi) * (A * R)
  let L := 4 * (2 * Real.pi) * (256 * A) ^ 2
  refine ⟨4 * K + 2 * L, 3, by dsimp only [K, L]; positivity, ?_⟩
  intro x q _ χ H hq _ hH
  have hx : 0 < x.X := zero_lt_two.trans_le x.two_le
  have hH₀ : 0 < H := zero_lt_two.trans_le hH
  have hL := one_le_scale_log x
  by_cases hHX : H ≤ 2 * x.X
  swap
  · have hEmpty : arcBand x H = ∅ := by
      apply Set.eq_empty_iff_forall_notMem.mpr
      intro β hb
      have hb₁ := hb.1
      have hb₂ := hb.2.1
      have h := mul_le_mul_of_nonneg_left hb₁ hx.le
      exact hHX (by linarith only [hb₂, h, x.two_le])
    rw [hEmpty, setIntegral_empty]
    dsimp only [K, L]
    positivity
  let S := (finite_zeros_height χ (x.X ^ 2)).toFinset
  let w := zeroBandWeight χ H
  let G := Real.sqrt (2 * Real.pi) * Real.sqrt (x.X / H)
  let U := G * (256 * A * x.log)
  let F (β : ℝ) := ‖∑ ρ ∈ S, laplaceZeroTerms x χ β ρ‖ ^ 2
  let lo := H / x.X * (1 / 2)
  let hi := H / x.X * 2
  let Iplus := Icc lo hi
  let Iminus := Icc (-hi) (-lo)
  have hGsq : G ^ 2 = (2 * Real.pi) * (x.X / H) := by
    dsimp only [G]
    rw [mul_pow, Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)]
  have hw (ρ : nontrivialZeros χ) : 0 ≤ w ρ := zeroBandWeight_nonneg χ H ρ
  have hS (ρ : nontrivialZeros χ) : ρ ∈ S ↔ |(ρ : ℂ).im| ≤ x.X ^ 2 := Set.Finite.mem_toFinset _
  have hlohi : lo ≤ hi := by
    dsimp only [lo, hi]
    gcongr
    norm_num
  have hlo : 0 < lo := by dsimp only [lo]; positivity
  have hCoordinates (β : ℝ) (hb : β ∈ arcBand x H) : lo ≤ |β| ∧ |β| ≤ hi := by
    have hb₁ := hb.2.1
    have hb₂ := hb.2.2
    dsimp only [lo, hi]
    constructor
    · rw [show H / x.X * (1 / 2) = (H / 2) / x.X by ring]
      exact (div_le_iff₀ hx).2 (by linarith only [hb₁, hH])
    · rw [show H / x.X * 2 = (2 * H) / x.X by ring]
      exact (le_div_iff₀ hx).2 (by linarith only [hb₂])
  have hCover : arcBand x H ⊆ Iplus ∪ Iminus := by
    intro β hb
    have ⟨h₁, h₂⟩ := hCoordinates β hb
    by_cases hb₀ : 0 ≤ β
    · rw [abs_of_nonneg hb₀] at h₁ h₂
      exact Or.inl ⟨h₁, h₂⟩
    · rw [abs_of_neg (lt_of_not_ge hb₀)] at h₁ h₂
      exact Or.inr ⟨by linarith only [h₂], by linarith only [h₁]⟩
  have hF : Continuous F :=
    (continuous_finsetSum _ fun ρ _ => continuous_laplaceZeroTerm_band χ x ρ).norm.pow 2
  have hPlusInt : IntegrableOn F Iplus := hF.integrableOn_Icc
  have hMinusInt : IntegrableOn F Iminus := hF.integrableOn_Icc
  have hBothInt : IntegrableOn F (Iplus ∪ Iminus) := hPlusInt.union hMinusInt
  have hBaseInt : IntegrableOn F (arcBand x H) := hBothInt.mono_set hCover
  have hBothDisjoint : Disjoint Iplus Iminus := Set.disjoint_left.mpr (fun β hp hm => by
    have h₁ : lo ≤ β := hp.1
    have h₂ : β ≤ -lo := hm.2
    linarith only [h₁, h₂, hlo])
  obtain ⟨hws, hwt⟩ := hWeight χ x H hq (one_le_two.trans hH) hHX
  have hwsum : (∑ ρ ∈ S, w ρ) ≤ A * H * x.log :=
    (hws.sum_le_tsum S (fun ρ _ => hw ρ)).trans hwt
  have hGaps : (∑ ρ ∈ S, ∑ σ ∈ S, w ρ * w σ / (1 + |(σ : ℂ).im - (ρ : ℂ).im|)) ≤
      A * R * H * x.log ^ 3 := by
    calc
      _ = ∑ ρ ∈ S, w ρ * (∑ σ ∈ S, w σ / (1 + |(σ : ℂ).im - (ρ : ℂ).im|)) := by
        simp_rw [Finset.mul_sum, ← mul_div_assoc]
      _ ≤ ∑ ρ ∈ S, w ρ * (R * x.log ^ 2) := by
        exact Finset.sum_le_sum fun ρ hρ => mul_le_mul_of_nonneg_left
          (hRow χ x H (ρ : ℂ).im S hq hH₀ ((hS ρ).mp hρ) (fun σ hσ => (hS σ).mp hσ)) (hw ρ)
      _ = (∑ ρ ∈ S, w ρ) * (R * x.log ^ 2) := by rw [Finset.sum_mul]
      _ ≤ (A * H * x.log) * (R * x.log ^ 2) := mul_le_mul_of_nonneg_right hwsum (by positivity)
      _ = _ := by ring
  have hSide (sign : ℝ) (hs : |sign| = 1) :
      (H / x.X) * (∫ u in Real.log (1 / 2)..Real.log 2, F (logBandPoint x H sign u) * Real.exp u) ≤
        K * H * x.log ^ 3 := by
    have hi' := integral_truncated_zeroSum_logBand_le hGRH χ x (one_le_two.trans hH) hs S
    dsimp only at hi'
    change (∫ u in Real.log (1 / 2)..Real.log 2, F (logBandPoint x H sign u) * Real.exp u) ≤
      12 * (128 * G) ^ 2 * _ at hi'
    calc
      _ ≤ (H / x.X) * (12 * (128 * G) ^ 2 * (A * R * H * x.log ^ 3)) :=
        mul_le_mul_of_nonneg_left (hi'.trans (mul_le_mul_of_nonneg_left hGaps (by positivity))) (by positivity)
      _ = _ := by
        rw [mul_pow, hGsq]
        dsimp only [K]
        field_simp [hx.ne', hH₀.ne']
  have hPlus : (∫ β in Iplus, F β) ≤ K * H * x.log ^ 3 := by
    have h := integral_logBand_change x H 1 hF
    simp only [logBandPoint, one_mul, Real.exp_log (by norm_num : (0 : ℝ) < 1 / 2),
      Real.exp_log (by norm_num : (0 : ℝ) < 2)] at h
    change (∫ β in Icc lo hi, F β) ≤ _
    rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hlohi, h]
    simpa only [logBandPoint, one_mul] using hSide 1 (by norm_num)
  have hMinus : (∫ β in Iminus, F β) ≤ K * H * x.log ^ 3 := by
    have h := integral_logBand_change x H (-1) hF
    simp only [logBandPoint, neg_mul, one_mul, Real.exp_log (by norm_num : (0 : ℝ) < 1 / 2),
      Real.exp_log (by norm_num : (0 : ℝ) < 2)] at h
    change (∫ β in -lo.. -hi, F β) = _ at h
    change (∫ β in Icc (-hi) (-lo), F β) ≤ _
    rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le (neg_le_neg hlohi)]
    have he : (∫ β in -hi.. -lo, F β) = (H / x.X) *
        (∫ u in Real.log (1 / 2)..Real.log 2, F (logBandPoint x H (-1) u) * Real.exp u) := by
      rw [intervalIntegral.integral_symm, h, neg_neg]
      simp only [logBandPoint, neg_mul, one_mul]
    exact he.le.trans (hSide (-1) (by norm_num))
  have hMain : (∫ β in arcBand x H, F β) ≤ 2 * K * H * x.log ^ 3 := by
    calc
      _ ≤ ∫ β in Iplus ∪ Iminus, F β := setIntegral_mono_set hBothInt
        (Eventually.of_forall fun β => sq_nonneg _) hCover.eventuallySubset
      _ = (∫ β in Iplus, F β) + ∫ β in Iminus, F β :=
        setIntegral_union hBothDisjoint measurableSet_Icc hPlusInt hMinusInt
      _ ≤ _ := by linarith only [hPlus, hMinus]
  have hCompare (β : ℝ) (hb : β ∈ arcBand x H) :
      ‖laplaceZeroSum x χ β‖ ^ 2 ≤ 2 * (F β + U ^ 2) := by
    obtain ⟨sign, u, hs, hu, hβ⟩ := logBand_coordinates x hH₀
      (hCoordinates β hb).1 (hCoordinates β hb).2
    let f := laplaceZeroTerms x χ β
    let T : Set (nontrivialZeros χ) := (S : Set (nontrivialZeros χ))ᶜ
    have hf : Summable (fun ρ => ‖f ρ‖) := (hConverge x q χ β hq hb.1).1
    have hPoint (ρ : T) : ‖f ρ‖ ≤ (G * (256 / H)) * w ρ := by
      have hlarge : x.X ^ 2 ≤ |((ρ : nontrivialZeros χ) : ℂ).im| := by
        have hnt : (ρ : nontrivialZeros χ) ∉ S := ρ.property
        exact (lt_of_not_ge (fun ht => hnt ((hS _).mpr ht))).le
      have he := laplaceZeroTerm_logBand_bound hGRH χ x (one_le_two.trans hH) hs hu (ρ : nontrivialZeros χ)
      rw [hβ] at he
      exact he.trans ((mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left (exponential_height_tail_le x hH₀ hHX hlarge) (hw _))
          (by positivity)).trans_eq (by ring))
    have hTail : ‖∑' ρ : T, f ρ‖ ≤ U := by
      have hsubw := hws.subtype (fun ρ => ρ ∈ T)
      have hsubf := hf.subtype (fun ρ => ρ ∈ T)
      calc
        _ ≤ ∑' ρ : T, ‖f ρ‖ := norm_tsum_le_tsum_norm hsubf
        _ ≤ ∑' ρ : T, (G * (256 / H)) * w ρ := hsubf.tsum_le_tsum hPoint (hsubw.mul_left _)
        _ = (G * (256 / H)) * ∑' ρ : T, w ρ := tsum_mul_left
        _ ≤ (G * (256 / H)) * (A * H * x.log) := by
          exact mul_le_mul_of_nonneg_left ((Summable.tsum_subtype_le w T hw hws).trans hwt) (by dsimp only [G]; positivity)
        _ = _ := by dsimp only [U]; field_simp [hH₀.ne']
    have he : laplaceZeroSum x χ β = (∑ ρ ∈ S, f ρ) + ∑' ρ : T, f ρ :=
      (hf.of_norm.sum_add_tsum_compl (s := S)).symm
    rw [he]
    exact (norm_add_sq_le_two _ _).trans (by gcongr)
  have huInt : IntegrableOn (fun _ : ℝ => U ^ 2) (arcBand x H) :=
    integrableOn_const (arcBand_volume_ne_top x H)
  have hMaj := integral_mono_of_nonneg (Eventually.of_forall fun β => sq_nonneg ‖laplaceZeroSum x χ β‖)
    ((hBaseInt.add huInt).const_mul (2 : ℝ)) ((ae_restrict_mem (measurableSet_arcBand x H)).mono hCompare)
  change (∫ β in arcBand x H, ‖laplaceZeroSum x χ β‖ ^ 2) ≤
    ∫ β in arcBand x H, (2 : ℝ) * (F β + U ^ 2) at hMaj
  rw [integral_const_mul, integral_add hBaseInt huInt, setIntegral_const, smul_eq_mul] at hMaj
  have hTailMean : (volume.real (arcBand x H)) * U ^ 2 ≤ L * (H * x.log ^ 3) := by
    calc
      _ ≤ (4 * H / x.X) * U ^ 2 := mul_le_mul_of_nonneg_right (arcBand_measureReal_le x hH₀.le) (sq_nonneg _)
      _ = L * x.log ^ 2 := by
        dsimp only [U, L]
        rw [mul_pow, hGsq]
        field_simp [hx.ne', hH₀.ne']
      _ ≤ _ := by
        have h := one_le_mul_of_one_le_of_one_le (one_le_two.trans hH) hL
        calc
          _ ≤ (L * x.log ^ 2) * (H * x.log) := le_mul_of_one_le_right (by dsimp only [L]; positivity) h
          _ = _ := by ring
  exact hMaj.trans (by linarith only [hMain, hTailMean])

end
/-- Under GRH, control the mean square of the full Laplace zero sum on a dyadic band. -/
theorem laplaceZeroSum_bandMeanSquare (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, ∃ B : ℕ, 0 < C ∧
      ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (H : ℝ),
        (q : ℝ) ≤ 2 * x.X → χ.IsPrimitive → 1 ≤ H →
        (∫ β in arcBand x H, ‖laplaceZeroSum x χ β‖ ^ 2) ≤ C * H * x.log ^ B := by
  obtain ⟨S, hS, hsmall⟩ := laplaceZeroSum_bandMeanSquare_small hGRH
  obtain ⟨C, B, hC, hlarge⟩ := laplaceZeroSum_bandMeanSquare_large hGRH
  refine ⟨S + C, max B 2, by positivity, ?_⟩
  intro x q _ χ H hq hχ hH
  have hL := one_le_scale_log x
  by_cases h₂ : H ≤ 2
  · refine (hsmall x q χ H hq hH h₂).trans ?_
    have hp := pow_le_pow_right₀ hL (le_max_right B 2)
    gcongr
    exact le_add_of_nonneg_right hC.le
  · refine (hlarge x q χ H hq hχ (le_of_not_ge h₂)).trans ?_
    have hp := pow_le_pow_right₀ hL (le_max_left B 2)
    gcongr
    exact le_add_of_nonneg_left hS.le
/-- Combine the pointwise and mean-square bounds for the primitive-character zero sum on the band. -/
theorem laplaceZeroSum_bandBounds (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, ∃ B : ℕ, 0 < C ∧
      ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (H : ℝ),
        (q : ℝ) ≤ 2 * x.X → χ.IsPrimitive → 1 ≤ H →
        (∀ β ∈ arcBand x H, ‖laplaceZeroSum x χ β‖ ^ 2 ≤ C * x.X * H * x.log ^ B) ∧
        (∫ β in arcBand x H, ‖laplaceZeroSum x χ β‖ ^ 2) ≤ C * H * x.log ^ B := by
  obtain ⟨P, hP, hpoint⟩ := laplaceZeroTerms_summable_and_pointwise hGRH
  obtain ⟨C, B, hC, hmean⟩ := laplaceZeroSum_bandMeanSquare hGRH
  refine ⟨2 * P + C, max B 2, by positivity, ?_⟩
  intro x q _ χ H hq hχ hH
  have hx : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hL := one_le_scale_log x
  constructor
  · intro β hβ
    calc
      _ ≤ P * x.X * (1 + x.X * |β|) * x.log ^ 2 := (hpoint x q χ β hq hβ.1).2
      _ ≤ P * x.X * (2 * H) * x.log ^ 2 := by
        exact mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left hβ.2.2.le (by positivity)) (by positivity)
      _ = (2 * P) * x.X * H * x.log ^ 2 := by ring
      _ ≤ _ := by
        have hp := pow_le_pow_right₀ hL (le_max_right B 2)
        gcongr
        exact le_add_of_nonneg_right hC.le
  · calc
      _ ≤ C * H * x.log ^ B := hmean x q χ H hq hχ hH
      _ ≤ _ := by
        have hp := pow_le_pow_right₀ hL (le_max_left B 2)
        gcongr
        exact le_add_of_nonneg_left (by positivity)
/-- Smooth dyadic weight supported in [1/2,2] with a prescribed bound for each derivative. -/
def SmoothBoxWeight (bounds : ℕ → ℝ) (w : ℝ → ℂ) : Prop :=
  ContDiff ℝ ((⊤ : ENat) : WithTop ENat) w ∧
    (∀ y ∉ Set.Icc (1 / 2 : ℝ) 2, w y = 0) ∧
    ∀ (j : ℕ) (y : ℝ), ‖iteratedDeriv j w y‖ ≤ bounds j
/-- A character-twisted prime sum with an optional logarithmic weight and its principal integral subtracted. -/
def centeredPrimeTwist {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    (Y t : ℝ) (w : ℝ → ℂ) (logWeighted : Bool) : ℂ :=
  (∑ p ∈ (Finset.Icc 2 ⌊2 * Y⌋₊).filter Nat.Prime,
    w (p / Y) * χ (p : ZMod q) * (((p : ℝ) / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) *
      (if logWeighted then (Real.log p : ℂ) else 1)) -
  (if χ = 1 then
    ∫ y in Set.Icc (max 2 (Y / 2)) (2 * Y),
      w (y / Y) * ((y / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) *
        (if logWeighted then 1 else (Real.log y : ℂ)⁻¹)
   else 0)

/-- The log-weighted smooth twist with all prime powers retained. -/
def centeredMangoldtTwist {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    (Y t : ℝ) (w : ℝ → ℂ) : ℂ :=
  (∑ n ∈ Finset.Icc 2 ⌊2 * Y⌋₊,
    w (n / Y) * χ (n : ZMod q) * (((n : ℝ) / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) *
      (Λ n : ℂ)) -
  (if χ = 1 then
    ∫ y in Set.Icc (max 2 (Y / 2)) (2 * Y),
      w (y / Y) * ((y / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I)
   else 0)

/-- The cost of discarding higher prime powers is uniform in the character and the height. -/
theorem centeredPrimeTwist_mangoldt_error :
    ∃ C : ℝ, 0 < C ∧ ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q)
      (Y t B : ℝ) (w : ℝ → ℂ), 2 ≤ Y → 0 ≤ B → (∀ u, ‖w u‖ ≤ B) →
      ‖centeredPrimeTwist χ Y t w true - centeredMangoldtTwist χ Y t w‖ ≤ C * B * Real.sqrt Y := by
  obtain ⟨C, hC⟩ := Chebyshev.psi_sub_theta_le_mul_sqrt
  refine ⟨max 1 C * Real.sqrt 2, by positivity, ?_⟩
  intro q _ χ Y t B w hY hB hw
  let S := Finset.Icc 2 ⌊2 * Y⌋₊
  let F (n : ℕ) := w (n / Y) * χ (n : ZMod q) *
    (((n : ℝ) / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) * (Λ n : ℂ)
  let R := if χ = 1 then
    ∫ y in Set.Icc (max 2 (Y / 2)) (2 * Y),
      w (y / Y) * ((y / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I)
   else 0
  have hprime : (∑ p ∈ S.filter Nat.Prime,
      w (p / Y) * χ (p : ZMod q) * (((p : ℝ) / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) *
        (Real.log p : ℂ)) = ∑ p ∈ S.filter Nat.Prime, F p := by
    apply Finset.sum_congr rfl
    intro p hp
    simp only [F, ArithmeticFunction.vonMangoldt_apply_prime (Finset.mem_filter.mp hp).2]
  have hRewrite : centeredPrimeTwist χ Y t w true - centeredMangoldtTwist χ Y t w =
      -(∑ n ∈ S.filter (fun n => ¬Nat.Prime n), F n) := by
    unfold centeredPrimeTwist centeredMangoldtTwist
    simp only [ite_true, mul_one]
    change ((_ : ℂ) - R) - ((∑ n ∈ S, F n) - R) = _
    rw [hprime, ← Finset.sum_filter_add_sum_filter_not S Nat.Prime F]
    ring
  have hY₀ : 0 < Y := (by norm_num : (0 : ℝ) < 2).trans_le hY
  have hterm (n : ℕ) (hn : n ∈ S) : ‖F n‖ ≤ B * Λ n := by
    have hn' : 2 ≤ n := (Finset.mem_Icc.mp hn).1
    have hn₀ : (0 : ℝ) < n := by exact_mod_cast ((by decide : 0 < (2 : ℕ)).trans_le hn')
    have hphase : ‖(((n : ℝ) / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I)‖ = 1 := by
      rw [Complex.norm_cpow_eq_rpow_re_of_pos (div_pos hn₀ hY₀)]
      simp [Complex.mul_re]
    have hΛ : 0 ≤ Λ n := ArithmeticFunction.vonMangoldt_nonneg
    dsimp only [F]
    rw [norm_mul, norm_mul, norm_mul, hphase, mul_one, Complex.norm_of_nonneg hΛ]
    apply mul_le_mul_of_nonneg_right _ hΛ
    exact (mul_le_mul (hw _) (χ.norm_le_one n) (norm_nonneg _) hB).trans_eq (mul_one _)
  have hsum : (∑ n ∈ S.filter (fun n => ¬Nat.Prime n), Λ n) ≤
      (max 1 C) * Real.sqrt (2 * Y) := by
    have hsub : S ⊆ Finset.Ioc 0 ⌊2 * Y⌋₊ := by
      intro n hn
      obtain ⟨hl, hu⟩ := Finset.mem_Icc.mp hn
      exact Finset.mem_Ioc.mpr ⟨(by decide : 0 < (2 : ℕ)).trans_le hl, hu⟩
    have hmain := Finset.sum_le_sum_of_subset_of_nonneg
      (Finset.filter_subset_filter (fun n : ℕ => ¬n.Prime) hsub)
      (f := fun n => Λ n) (fun _ _ _ => ArithmeticFunction.vonMangoldt_nonneg)
    rw [← Chebyshev.psi_sub_theta_eq_sum_not_prime] at hmain
    exact hmain.trans ((hC (2 * Y)).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (Real.sqrt_nonneg _)))
  rw [hRewrite, norm_neg]
  calc
    _ ≤ ∑ n ∈ S.filter (fun n => ¬Nat.Prime n), ‖F n‖ := norm_sum_le _ _
    _ ≤ ∑ n ∈ S.filter (fun n => ¬Nat.Prime n), B * Λ n :=
      Finset.sum_le_sum fun n hn => hterm n (Finset.mem_filter.mp hn).1
    _ = B * ∑ n ∈ S.filter (fun n => ¬Nat.Prime n), Λ n := by rw [Finset.mul_sum]
    _ ≤ B * ((max 1 C) * Real.sqrt (2 * Y)) := mul_le_mul_of_nonneg_left hsum hB
    _ = _ := by rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2)]; ring

/-- Dividing the weight by the logarithm gives the unweighted smooth twist. -/
theorem centeredPrimeTwist_unweighted_eq_log {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    {Y : ℝ} (hY : 2 ≤ Y) (t : ℝ) (w : ℝ → ℂ) :
    centeredPrimeTwist χ Y t w false =
      centeredPrimeTwist χ Y t (fun u => w u * (Real.log (Y * u) : ℂ)⁻¹) true := by
  have hY₀ : 0 < Y := (by norm_num : (0 : ℝ) < 2).trans_le hY
  unfold centeredPrimeTwist
  simp only [Bool.false_eq_true, ite_false, ite_true, mul_one]
  apply congrArg₂ (· - ·)
  · apply Finset.sum_congr rfl
    intro n hn
    have hn' : 2 ≤ n := (Finset.mem_Icc.mp (Finset.mem_filter.mp hn).1).1
    have hn₂ : (2 : ℝ) ≤ n := by exact_mod_cast hn'
    have hlog : (Real.log (n : ℝ) : ℂ) ≠ 0 := by
      exact_mod_cast (Real.log_pos (by linarith only [hn₂] : (1 : ℝ) < n)).ne'
    rw [show Y * ((n : ℝ) / Y) = (n : ℝ) by field_simp [hY₀.ne']]
    field_simp [hlog]
  · split_ifs
    · apply setIntegral_congr_fun measurableSet_Icc
      intro y _
      dsimp only
      rw [show Y * (y / Y) = y by field_simp [hY₀.ne']]
      ring
    · rfl
/-- Complexification preserves all real iterated derivatives up to the prescribed order. -/
private theorem mellin_iteratedDeriv_ofReal {f : ℝ → ℝ} {y : ℝ} {n : ℕ}
    (hf : ContDiffAt ℝ n f y) :
    iteratedDeriv n (fun x : ℝ => (f x : ℂ)) y = ((iteratedDeriv n f y : ℝ) : ℂ) := by
  change (iteratedFDeriv ℝ n (Complex.ofRealCLM ∘ f) y) (fun _ => 1) = _
  rw [Complex.ofRealCLM.iteratedFDeriv_comp_left hf le_rfl]
  rfl

section PrimeTwist

open Filter Topology
/-- The interval [−1,1] supporting a compact logarithmic profile. -/
private def logProfileInterval : Set ℝ := Set.Icc (-1) 1
/-- A twice continuously differentiable logarithmic profile supported on [−1,1] with bounded first two derivatives and value. -/
private structure CompactLogProfile (A : ℝ) (f : ℝ → ℂ) : Prop where
  nonneg : 0 ≤ A
  smooth : ContDiff ℝ 2 f
  outside : ∀ u ∉ logProfileInterval, f u = 0
  bound : ∀ k : ℕ, k ≤ 2 → ∀ u : ℝ, ‖iteratedDeriv k f u‖ ≤ A
/-- A compact logarithmic profile vanishes on a neighborhood of every point outside its interval. -/
private theorem logProfile_zeroNear {A : ℝ} {f : ℝ → ℂ} (hf : CompactLogProfile A f) {u : ℝ}
    (hu : u ∉ logProfileInterval) : f =ᶠ[𝓝 u] (0 : ℝ → ℂ) := by
  filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hu] with v hv
  exact hf.outside v hv
/-- Multiplying a logarithmic profile by a bounded twice differentiable factor preserves the profile conditions. -/
private theorem logProfile_mul {A B : ℝ} {f g : ℝ → ℂ} (hf : CompactLogProfile A f) (hB : 0 ≤ B)
    (hg : ∀ u ∈ logProfileInterval, ContDiffAt ℝ 2 g u)
    (hG : ∀ k : ℕ, k ≤ 2 → ∀ u ∈ logProfileInterval, ‖iteratedDeriv k g u‖ ≤ B) :
    CompactLogProfile (4 * A * B) (f * g) := by
  have hout (u : ℝ) (hu : u ∉ logProfileInterval) : f * g =ᶠ[𝓝 u] (0 : ℝ → ℂ) := by
    filter_upwards [logProfile_zeroNear hf hu] with v hv
    simp [Pi.mul_apply, hv]
  have hA := hf.nonneg
  refine ⟨by positivity, contDiff_iff_contDiffAt.mpr ?_, ?_, ?_⟩
  · intro u
    by_cases hu : u ∈ logProfileInterval
    · exact hf.smooth.contDiffAt.mul (hg u hu)
    · exact contDiff_const.contDiffAt.congr_of_eventuallyEq (hout u hu)
  · intro u hu
    simp [Pi.mul_apply, hf.outside u hu]
  · intro k hk u
    by_cases hu : u ∈ logProfileInterval
    · have hk' : ((k : ℕ) : WithTop ℕ∞) ≤ 2 := by exact_mod_cast hk
      rw [iteratedDeriv_mul (hf.smooth.contDiffAt.of_le hk') ((hg u hu).of_le hk')]
      calc
        _ ≤ ∑ i ∈ range (k + 1), ((k.choose i : ℝ) * A) * B := by
          refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i hi => ?_)
          have hik : i ≤ k := Nat.le_of_lt_succ (Finset.mem_range.mp hi)
          simp only [norm_mul, Complex.norm_natCast]
          exact mul_le_mul (mul_le_mul_of_nonneg_left (hf.bound i (hik.trans hk) u) (Nat.cast_nonneg _))
            (hG (k - i) ((Nat.sub_le _ _).trans hk) u hu) (norm_nonneg _) (by positivity)
        _ = (2 : ℝ) ^ k * A * B := by
          rw [← Finset.sum_mul, ← Finset.sum_mul]
          norm_cast
          rw [Nat.sum_range_choose]
        _ ≤ _ := by
          have hP : (2 : ℝ) ^ k ≤ 4 := (pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 2) hk).trans (by norm_num)
          exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hP hf.nonneg) hB
    · rw [(hout u hu).iteratedDeriv_eq k, iteratedDeriv_const_zero, norm_zero]
      positivity
/-- Multiply a logarithmic profile by exp(au) for evaluation on the vertical line of real part a. -/
private def weightedLogProfile (a : ℝ) (f : ℝ → ℂ) (u : ℝ) : ℂ :=
  f u * (Real.exp (a * u) : ℂ)
/-- Bound the first two derivatives of the exponentially weighted profile uniformly for 0 ≤ a ≤ 2. -/
private theorem weightedLogProfile_bounds {A a : ℝ} {f : ℝ → ℂ} (hf : CompactLogProfile A f)
    (ha : a ∈ Set.Icc (0 : ℝ) 2) : CompactLogProfile (4 * A * (4 * Real.exp 2)) (weightedLogProfile a f) := by
  let g (u : ℝ) : ℂ := (Real.exp (a * u) : ℂ)
  have hh : ContDiff ℝ ((⊤ : ENat) : WithTop ENat) (fun u : ℝ => Real.exp (a * u)) := by fun_prop
  have hg : ContDiff ℝ 2 g := Complex.ofRealCLM.contDiff.comp (hh.of_le (by simp))
  have hB : 0 ≤ 4 * Real.exp (2 : ℝ) := by positivity
  have hG (k : ℕ) (hk : k ≤ 2) (u : ℝ) (hu : u ∈ logProfileInterval) : ‖iteratedDeriv k g u‖ ≤ 4 * Real.exp 2 := by
    have hev : iteratedDeriv k g u = ((iteratedDeriv k (fun u : ℝ => Real.exp (a * u)) u : ℝ) : ℂ) := by
      exact mellin_iteratedDeriv_ofReal (hh.contDiffAt.of_le (by simp))
    have ha₀ := ha.1
    rw [hev, iteratedDeriv_exp_const_mul, Complex.norm_of_nonneg (by positivity)]
    have hpow : a ^ k ≤ 4 := by
      calc
        _ ≤ (2 : ℝ) ^ k := pow_le_pow_left₀ ha.1 ha.2 k
        _ ≤ _ := (pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 2) hk).trans (by norm_num)
    have he : Real.exp (a * u) ≤ Real.exp 2 := by
      apply Real.exp_le_exp.mpr
      have hU : u ≤ 1 := hu.2
      exact (mul_le_mul_of_nonneg_left hU ha.1).trans (by simpa using ha.2)
    exact mul_le_mul hpow he (Real.exp_pos _).le (by norm_num)
  exact logProfile_mul hf hB (fun u _ => hg.contDiffAt) hG
/-- All iterated derivatives of the profile vanish outside its support interval. -/
private theorem compactLogProfile_deriv_outside {A : ℝ} {f : ℝ → ℂ} (hf : CompactLogProfile A f)
    (k : ℕ) {u : ℝ} (hu : u ∉ logProfileInterval) : iteratedDeriv k f u = 0 := by
  rw [(logProfile_zeroNear hf hu).iteratedDeriv_eq k, iteratedDeriv_const_zero]
/-- The profile and its first two derivatives are integrable on the real line. -/
private theorem compactLogProfile_deriv_integrable {A : ℝ} {f : ℝ → ℂ} (hf : CompactLogProfile A f)
    (k : ℕ) (hk : k ≤ 2) : Integrable (iteratedDeriv k f) := by
  have hK : HasCompactSupport (iteratedDeriv k f) := HasCompactSupport.of_support_subset_isCompact isCompact_Icc
    (Function.support_subset_iff.mpr fun u hu => by
      by_contra h; exact hu (compactLogProfile_deriv_outside hf k h))
  exact (hf.smooth.continuous_iteratedDeriv k (by exact_mod_cast hk)).integrable_of_hasCompactSupport hK
/-- Bound the L¹ norm of each of the first two derivatives and of the profile by twice its defining bound. -/
private theorem compactLogProfile_deriv_integral_bound {A : ℝ} {f : ℝ → ℂ} (hf : CompactLogProfile A f)
    (k : ℕ) (hk : k ≤ 2) : (∫ u : ℝ, ‖iteratedDeriv k f u‖) ≤ 2 * A := by
  have he : (∫ u in logProfileInterval, ‖iteratedDeriv k f u‖) = ∫ u : ℝ, ‖iteratedDeriv k f u‖ :=
    setIntegral_eq_integral_of_forall_compl_eq_zero (fun u hu => by rw [compactLogProfile_deriv_outside hf k hu, norm_zero])
  rw [← he]
  have hInt : IntegrableOn (fun _ : ℝ => A) logProfileInterval :=
    continuous_const.integrableOn_Icc
  have h := integral_mono_of_nonneg (Eventually.of_forall fun u => norm_nonneg (iteratedDeriv k f u))
    hInt (Eventually.of_forall fun u => hf.bound k hk u)
  rw [setIntegral_const, smul_eq_mul, logProfileInterval, Real.volume_real_Icc_of_le (by norm_num)] at h
  norm_num at h
  exact h
/-- Mellin transform written in the logarithmic coordinate u. -/
private def logMellin (f : ℝ → ℂ) (s : ℂ) : ℂ := ∫ u : ℝ, f u * Complex.exp (s * (u : ℂ))
/-- Identify the logarithmic Mellin transform on a vertical line as a real Fourier transform. -/
private theorem logMellin_eq_fourier (f : ℝ → ℂ) (a b : ℝ) :
    logMellin f ((a : ℂ) + (b : ℂ) * Complex.I) = 𝓕 (weightedLogProfile a f) (-b / (2 * Real.pi)) := by
  rw [Real.fourier_eq']
  apply integral_congr_ae
  apply Eventually.of_forall
  intro u
  have hp : 2 * Real.pi ≠ 0 := by positivity
  have he : -2 * Real.pi * inner ℝ u (-b / (2 * Real.pi)) = b * u := by
    rw [Real.inner_apply]
    field_simp [hp]
  dsimp only
  rw [he]
  dsimp only [weightedLogProfile]
  rw [smul_eq_mul, add_mul, Complex.exp_add, Complex.ofReal_exp]
  push_cast
  ring_nf
/-- Two bounded derivatives give quadratic decay of the logarithmic Mellin transform on a fixed strip. -/
private theorem logMellin_band_norm (A : ℝ) : ∃ C : ℝ, 0 < C ∧
    ∀ {f : ℝ → ℂ}, CompactLogProfile A f → ∀ a ∈ Set.Icc (0 : ℝ) 2, ∀ b : ℝ,
      ‖logMellin f ((a : ℂ) + (b : ℂ) * Complex.I)‖ ≤ C / (1 + |b|) ^ 2 := by
  let B := 4 * max 0 A * (4 * Real.exp 2)
  let C := 2 * (2 * Real.pi) ^ 2 * (1 + 2 * B + (4 * Real.pi ^ 2)⁻¹ * (2 * B))
  have hB : 0 ≤ B := by dsimp [B]; positivity
  refine ⟨C, by dsimp only [C]; positivity, ?_⟩
  intro f hf a ha b
  let g := weightedLogProfile a f
  have hg : CompactLogProfile B g := by simpa [B, max_eq_right hf.nonneg] using weightedLogProfile_bounds hf ha
  let ξ := -b / (2 * Real.pi)
  have h := Real.one_add_sq_mul_norm_fourier_le hg.smooth (compactLogProfile_deriv_integrable hg) ξ
  have h₀ := compactLogProfile_deriv_integral_bound hg 0 (by decide)
  simp only [iteratedDeriv_zero] at h₀
  have h₂ := compactLogProfile_deriv_integral_bound hg 2 (by decide)
  have hBound : (1 + ξ ^ 2) * ‖𝓕 g ξ‖ ≤ 2 * B + (4 * Real.pi ^ 2)⁻¹ * (2 * B) :=
    h.trans (add_le_add h₀ (mul_le_mul_of_nonneg_left h₂ (by positivity)))
  have hp : 1 ≤ (2 * Real.pi) ^ 2 := one_le_pow₀ (by linarith only [Real.pi_gt_three])
  have hdiv : (2 * Real.pi) ^ 2 * ξ ^ 2 = b ^ 2 := by
    dsimp only [ξ]
    field_simp [Real.pi_pos.ne']
  have hcmp : (1 + |b|) ^ 2 ≤ 2 * (2 * Real.pi) ^ 2 * (1 + ξ ^ 2) := by
    calc
      _ ≤ 2 * (1 + b ^ 2) := by nlinarith only [sq_abs b, sq_nonneg (|b| - 1)]
      _ ≤ 2 * ((2 * Real.pi) ^ 2 + b ^ 2) := mul_le_mul_of_nonneg_left (add_le_add_left hp _) (by norm_num)
      _ = _ := by rw [← hdiv]; ring
  rw [logMellin_eq_fourier]
  change ‖𝓕 g ξ‖ ≤ C / (1 + |b|) ^ 2
  apply (le_div_iff₀ (by positivity : 0 < (1 + |b|) ^ 2)).mpr
  calc
    _ ≤ (2 * (2 * Real.pi) ^ 2 * (1 + ξ ^ 2)) * ‖𝓕 g ξ‖ := by
      rw [mul_comm ‖𝓕 g ξ‖]
      exact mul_le_mul_of_nonneg_right hcmp (norm_nonneg (𝓕 g ξ))
    _ ≤ 2 * (2 * Real.pi) ^ 2 * (2 * B + (4 * Real.pi ^ 2)⁻¹ * (2 * B)) := by
      rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left hBound (by positivity)
    _ ≤ C := by dsimp only [C]; gcongr; linarith
/-- A compact logarithmic profile has an entire logarithmic Mellin transform. -/
private theorem logMellin_differentiable {A : ℝ} {f : ℝ → ℂ} (hf : CompactLogProfile A f) :
    Differentiable ℂ (logMellin f) := by
  let ν := volume.restrict logProfileInterval
  let F (v : ℂ) (u : ℝ) := f u * Complex.exp (v * (u : ℂ))
  let G (v : ℂ) (u : ℝ) := F v u * (u : ℂ)
  have he : logMellin f = fun v => ∫ u : ℝ, F v u ∂ν := by
    funext v
    exact (setIntegral_eq_integral_of_forall_compl_eq_zero (fun u hu => by simp [hf.outside u hu])).symm
  rw [he]
  intro v
  let B := A * Real.exp (‖v‖ + 1)
  have hF (s : ℂ) : Continuous (F s) := hf.smooth.continuous.mul (by fun_prop)
  have hG : Continuous (G v) := (hF v).mul Complex.continuous_ofReal
  have hB : Integrable (fun _ : ℝ => B) ν := continuous_const.integrableOn_Icc
  have hD (u : ℝ) (s : ℂ) : HasDerivAt (fun r => F r u) (G s u) s := by
    have h := ((hasDerivAt_id' s).mul_const (u : ℂ)).cexp.const_mul (f u)
    simpa only [F, G, mul_assoc, one_mul] using h
  have hbd : ∀ᵐ u ∂ν, ∀ s ∈ Metric.ball v 1, ‖G s u‖ ≤ B := by
    filter_upwards [ae_restrict_mem (show MeasurableSet logProfileInterval from measurableSet_Icc)] with u hu
    intro s hs
    have hfu : ‖f u‖ ≤ A := by simpa only [iteratedDeriv_zero] using hf.bound 0 (by decide) u
    have h1 : |u| ≤ 1 := abs_le.mpr hu
    have hs' : ‖s - v‖ < 1 := by simpa only [Metric.mem_ball, dist_eq_norm] using hs
    have hs₀ : ‖s‖ ≤ ‖v‖ + 1 := by
      have h := norm_add_le (s - v) v
      rw [sub_add_cancel] at h
      linarith only [h, hs']
    have hExp : ‖Complex.exp (s * (u : ℂ))‖ ≤ Real.exp (‖v‖ + 1) := by
      rw [Complex.norm_exp]
      apply Real.exp_le_exp.mpr
      calc
        _ ≤ ‖s * (u : ℂ)‖ := Complex.re_le_norm _
        _ = ‖s‖ * |u| := by rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
        _ ≤ (‖v‖ + 1) * 1 := mul_le_mul hs₀ h1 (abs_nonneg _) (by positivity)
        _ = _ := mul_one _
    dsimp only [G, F, B]
    rw [norm_mul, norm_mul, Complex.norm_real, Real.norm_eq_abs]
    exact (mul_le_mul (mul_le_mul hfu hExp (norm_nonneg _) hf.nonneg) h1 (abs_nonneg _)
      (mul_nonneg hf.nonneg (Real.exp_pos _).le)).trans_eq (mul_one _)
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (Metric.ball_mem_nhds v zero_lt_one)
    (Eventually.of_forall fun s => (hF s).aestronglyMeasurable) (hF v).integrableOn_Icc
    hG.aestronglyMeasurable hbd hB (Eventually.of_forall fun u s _ => hD u s)).2.differentiableAt
/-- The function (1 + |u|)^p is integrable on the real line for p < −1. -/
private theorem integrable_one_add_abs_rpow {p : ℝ} (hp : p < -1) :
    Integrable (fun u : ℝ => (1 + |u|) ^ p) := by
  let f (u : ℝ) := (1 + |u|) ^ p
  have hf : Continuous f := by
    apply (continuous_const.add continuous_abs).rpow_const
    intro u
    exact Or.inl (add_pos_of_pos_of_nonneg zero_lt_one (abs_nonneg u)).ne'
  have hTail : IntegrableOn f (Ioi 1) := by
    refine (integrableOn_Ioi_rpow_of_lt hp zero_lt_one).mono' hf.aestronglyMeasurable ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with u hu
    have h : (1 : ℝ) < u := hu
    have hu₀ : 0 < u := zero_lt_one.trans h
    dsimp only [f]
    rw [Real.norm_of_nonneg (Real.rpow_nonneg (by positivity) _), abs_of_pos hu₀]
    exact Real.rpow_le_rpow_of_nonpos hu₀ (by linarith only []) (by linarith only [hp])
  have hIcc : IntegrableOn f (Icc 0 1) := hf.integrableOn_Icc
  have hPos : IntegrableOn f (Ioi 0) :=
    (hIcc.union hTail).mono_set (fun u hu => by
      by_cases h : u ≤ 1
      · exact Or.inl ⟨(mem_Ioi.mp hu).le, h⟩
      · exact Or.inr (lt_of_not_ge h))
  have hNeg : IntegrableOn f (Iic 0) := by
    rw [← Measure.map_neg_eq_self (volume : Measure ℝ)]
    let m : MeasurableEmbedding (fun u : ℝ => -u) := (Homeomorph.neg ℝ).measurableEmbedding
    rw [m.integrableOn_map_iff]
    simp_rw [Function.comp_def, f, abs_neg, neg_preimage, neg_Iic, neg_zero]
    exact Iff.mpr integrableOn_Ici_iff_integrableOn_Ioi hPos
  have h := hNeg.union hPos
  rwa [Iic_union_Ioi, integrableOn_univ] at h
/-- The shifted logarithmic Mellin transform is integrable on each vertical line in the strip. -/
private theorem logMellin_vertical_integrable {A a : ℝ} {f : ℝ → ℂ} (hf : CompactLogProfile A f)
    (ha : a ∈ Set.Icc (0 : ℝ) 2) (t : ℝ) :
    Integrable (fun v : ℝ => logMellin f ((a : ℂ) + ((v + t : ℝ) : ℂ) * Complex.I)) := by
  obtain ⟨C, hC, hBound⟩ := logMellin_band_norm A
  have hInt := (integrable_one_add_abs_rpow (p := -2) (by norm_num)).comp_add_right t
  have hInt' : Integrable (fun v : ℝ => C / (1 + |v + t|) ^ 2) := by
    convert hInt.const_mul C using 1
    ext v
    rw [Real.rpow_neg (by positivity : 0 ≤ 1 + |v + t|), Real.rpow_two, div_eq_mul_inv]
  have hMeas : Continuous (fun v : ℝ => logMellin f ((a : ℂ) + ((v + t : ℝ) : ℂ) * Complex.I)) :=
    (logMellin_differentiable hf).continuous.comp (by fun_prop)
  refine hInt'.mono' hMeas.aestronglyMeasurable (Eventually.of_forall fun v => ?_)
  exact hBound hf a ha (v + t)
/-- Return from a logarithmic profile to a multiplicative variable, with a frequency twist on positive arguments. -/
private def mellinProfileInput (f : ℝ → ℂ) (t y : ℝ) : ℂ :=
  if 0 < y then f (Real.log y) * (y : ℂ) ^ ((t : ℂ) * Complex.I) else 0
/-- The multiplicative input is supported in [exp(−1),exp(1)]. -/
private theorem mellinProfileInput_support {A : ℝ} {f : ℝ → ℂ} (hf : CompactLogProfile A f) (t : ℝ) :
    Function.support (mellinProfileInput f t) ⊆ Set.Icc (Real.exp (-1)) (Real.exp 1) := by
  intro y hy
  have hfy : mellinProfileInput f t y ≠ 0 := hy
  by_cases hy₀ : 0 < y
  · have hlog : Real.log y ∈ logProfileInterval := by
      by_contra h
      exact hfy (by simp [mellinProfileInput, hy₀, hf.outside _ h])
    have h₁ := Real.exp_le_exp.mpr hlog.1
    have h₂ := Real.exp_le_exp.mpr hlog.2
    rw [Real.exp_log hy₀] at h₁ h₂
    exact ⟨h₁, h₂⟩
  · exact False.elim (hfy (by simp [mellinProfileInput, hy₀]))
/-- The twisted multiplicative input of a compact logarithmic profile is continuous. -/
private theorem continuous_mellinProfileInput {A : ℝ} {f : ℝ → ℂ} (hf : CompactLogProfile A f) (t : ℝ) :
    Continuous (mellinProfileInput f t) := by
  apply continuous_iff_continuousAt.mpr
  intro y
  by_cases hy : 0 < y
  · have hlog : ContinuousAt (fun u : ℝ => f (Real.log u)) y :=
      hf.smooth.continuous.continuousAt.comp (Real.continuousAt_log hy.ne')
    have hpow : ContinuousAt (fun u : ℝ => (u : ℂ) ^ ((t : ℂ) * Complex.I)) y :=
      (continuousAt_cpow_const (Complex.ofReal_mem_slitPlane.mpr hy)).comp
        Complex.continuous_ofReal.continuousAt
    apply (hlog.mul hpow).congr
    filter_upwards [isOpen_Ioi.mem_nhds hy] with u hu
    have hu' : 0 < u := hu
    simp [mellinProfileInput, hu']
  · have he : y < Real.exp (-1) := (le_of_not_gt hy).trans_lt (Real.exp_pos _)
    apply ((continuousAt_const : ContinuousAt (fun _ : ℝ => (0 : ℂ)) y)).congr
    filter_upwards [(isOpen_Iio.mem_nhds he)] with u hu
    symm
    by_contra h
    have h' := mellinProfileInput_support hf t (show u ∈ Function.support (mellinProfileInput f t) from h)
    exact (not_le_of_gt hu) h'.1
/-- Mellin transformation turns the multiplicative frequency twist into translation of the spectral variable. -/
private theorem mellin_mellinProfileInput (f : ℝ → ℂ) (t : ℝ) (s : ℂ) :
    mellin (mellinProfileInput f t) s = logMellin f (s + (t : ℂ) * Complex.I) := by
  rw [mellin_eq_fourier, Real.fourier_eq']
  calc
    _ = ∫ u : ℝ, f (-u) * Complex.exp ((s + (t : ℂ) * Complex.I) * (-(u : ℂ))) := by
      apply integral_congr_ae
      apply Eventually.of_forall
      intro u
      have hp : 2 * Real.pi ≠ 0 := by positivity
      have hinner : -2 * Real.pi * inner ℝ u (s.im / (2 * Real.pi)) = -(s.im * u) := by
        rw [Real.inner_apply]
        field_simp [hp]
      dsimp only
      rw [hinner]
      simp only [mellinProfileInput, Real.exp_pos, ite_true, Real.log_exp, smul_eq_mul,
        Complex.real_smul, Complex.ofReal_exp]
      rw [Complex.cpow_def_of_ne_zero (Complex.exp_ne_zero _), Complex.log_exp (by simp [Real.pi_pos]) (by simpa using Real.pi_nonneg)]
      have hs : ((s + (t : ℂ) * Complex.I) * (-(u : ℂ))) =
          (↑(-(s.im * u)) : ℂ) * Complex.I + (↑(-s.re * u) : ℂ) + (-(u : ℂ)) * ((t : ℂ) * Complex.I) := by
        conv_lhs => rw [← Complex.re_add_im s]
        push_cast
        ring
      rw [hs, Complex.exp_add, Complex.exp_add]
      push_cast
      ring_nf
    _ = _ := by
      unfold logMellin
      simpa only [neg_one_mul, inv_neg, inv_one, abs_neg, abs_one, one_smul, Complex.ofReal_neg] using
        Measure.integral_comp_mul_left (fun u : ℝ => f u * Complex.exp ((s + (t : ℂ) * Complex.I) * (u : ℂ))) (-1)
/-- Recover the twisted multiplicative profile by integration on Re s = 2. -/
private theorem logMellin_inverse {A : ℝ} {f : ℝ → ℂ} (hf : CompactLogProfile A f)
    (t : ℝ) {y : ℝ} (hy : 0 < y) :
    (1 / (2 * (Real.pi : ℂ))) * (∫ v : ℝ, (y : ℂ) ^ (-(2 + (v : ℂ) * Complex.I)) *
      logMellin f (2 + ((v + t : ℝ) : ℂ) * Complex.I)) = mellinProfileInput f t y := by
  let g := mellinProfileInput f t
  have hg : Continuous g := continuous_mellinProfileInput hf t
  have hK : HasCompactSupport g := HasCompactSupport.of_support_subset_isCompact isCompact_Icc
    (mellinProfileInput_support hf t)
  have hW : MellinConvergent g (2 : ℂ) := by
    have hInt : Integrable (fun u : ℝ => (u : ℂ) * g u) :=
      (Complex.continuous_ofReal.mul hg).integrable_of_hasCompactSupport hK.mul_left
    have he : (2 : ℂ) - 1 = 1 := by norm_num
    simpa only [MellinConvergent, he, Complex.cpow_one, smul_eq_mul] using hInt.integrableOn
  have hEq (v : ℝ) : mellin g ((2 : ℂ) + (v : ℂ) * Complex.I) =
      logMellin f (2 + ((v + t : ℝ) : ℂ) * Complex.I) := by
    simp only [g, mellin_mellinProfileInput, Complex.ofReal_add, add_mul, add_assoc]
  have hV : Complex.VerticalIntegrable (mellin g) 2 volume := by
    have hV₀ := logMellin_vertical_integrable hf (show (2 : ℝ) ∈ Set.Icc 0 2 by norm_num) t
    change Integrable (fun v : ℝ => mellin g ((2 : ℂ) + (v : ℂ) * Complex.I))
    simpa only [hEq, Complex.ofReal_ofNat] using hV₀
  have hInv := mellinInv_mellin_eq 2 g hy hW hV hg.continuousAt
  rw [mellinInv, Complex.real_smul] at hInv
  push_cast at hInv
  simpa only [smul_eq_mul, hEq] using hInv

/-- The Mellin kernel for the scaled and multiplicatively twisted compact weight. -/
private def primeTwistMellinKernel (Y t : ℝ) (f : ℝ → ℂ) (s : ℂ) : ℂ :=
  (Y : ℂ) ^ s * logMellin f (s + (t : ℂ) * Complex.I)
/-- Mellin integrand for the prime twist, with the principal-character pole separated. -/
private def primeTwistMellinIntegrand {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    (Y t : ℝ) (f : ℝ → ℂ) (s : ℂ) : ℂ :=
  (((if χ = 1 then 1 else 0) : ℂ) / (s - 1) - logDeriv (entireDirichletL χ) s) *
    primeTwistMellinKernel Y t f s
/-- The Mellin kernel of the scaled prime twist is entire. -/
private theorem primeTwistMellinKernel_differentiable {A Y : ℝ} {f : ℝ → ℂ}
    (hY : 0 < Y) (hf : CompactLogProfile A f) (t : ℝ) :
    Differentiable ℂ (primeTwistMellinKernel Y t f) := by
  unfold primeTwistMellinKernel
  simp_rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hY.ne')]
  exact (by fun_prop : Differentiable ℂ (fun s : ℂ => Complex.exp (Complex.log (Y : ℂ) * s))).mul
    ((logMellin_differentiable hf).comp (differentiable_id.add_const _))
/-- Bound the prime-twist Mellin kernel by Y^a times quadratic decay in shifted height. -/
private theorem primeTwistMellinKernel_line_bound (A : ℝ) : ∃ C : ℝ, 0 < C ∧
    ∀ {f : ℝ → ℂ}, CompactLogProfile A f → ∀ {Y : ℝ}, 0 < Y → ∀ t : ℝ,
      ∀ a ∈ Set.Icc (0 : ℝ) 2, ∀ v : ℝ,
      ‖primeTwistMellinKernel Y t f ((a : ℂ) + (v : ℂ) * Complex.I)‖ ≤
        Y ^ a * (C / (1 + |v + t|) ^ 2) := by
  obtain ⟨C, hC, hBound⟩ := logMellin_band_norm A
  refine ⟨C, hC, ?_⟩
  intro f hf Y hY t a ha v
  rw [primeTwistMellinKernel, norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos hY]
  have he : ((a : ℂ) + (v : ℂ) * Complex.I).re = a := by simp [Complex.mul_re]
  rw [he]
  apply mul_le_mul_of_nonneg_left _ (Real.rpow_nonneg hY.le _)
  simpa only [Complex.ofReal_add, add_mul, add_assoc] using hBound hf a ha (v + t)
/-- The prime-twist Mellin kernel is integrable on the line of real part two. -/
private theorem primeTwistMellinKernel_right_integrable {A Y : ℝ} {f : ℝ → ℂ}
    (hY : 0 < Y) (hf : CompactLogProfile A f) (t : ℝ) :
    Integrable (fun v : ℝ => primeTwistMellinKernel Y t f (2 + (v : ℂ) * Complex.I)) := by
  let L (v : ℝ) := logMellin f (2 + ((v + t : ℝ) : ℂ) * Complex.I)
  have hL : Integrable L := by
    simpa only [L, Complex.ofReal_ofNat] using
      logMellin_vertical_integrable hf (show (2 : ℝ) ∈ Set.Icc 0 2 by norm_num) t
  have hC : Continuous (fun v : ℝ => primeTwistMellinKernel Y t f (2 + (v : ℂ) * Complex.I)) :=
    (primeTwistMellinKernel_differentiable hY hf t).continuous.comp (by fun_prop)
  refine (hL.norm.const_mul (Y ^ 2)).mono' hC.aestronglyMeasurable (Eventually.of_forall fun v => ?_)
  rw [primeTwistMellinKernel, norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos hY]
  have hRe : (2 + (v : ℂ) * Complex.I).re = 2 := by simp [Complex.mul_re]
  rw [hRe, Real.rpow_two]
  simp only [L, Complex.ofReal_add, add_mul, add_assoc, le_refl]
/-- Combine the Mellin powers of n and Y into a power of n/Y. -/
private theorem primeTwistMellin_cpow_scale {n : ℕ} (hn : 0 < n) {Y : ℝ} (hY : 0 < Y)
    (s : ℂ) : ((n : ℂ) ^ s)⁻¹ * (Y : ℂ) ^ s = (((n : ℝ) / Y : ℝ) : ℂ) ^ (-s) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h₁ : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
  have h₂ : (Y : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hY.ne'
  have h₃ : (((n : ℝ) / Y : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (div_pos hn' hY).ne'
  rw [Complex.cpow_def_of_ne_zero h₁, Complex.cpow_def_of_ne_zero h₂, Complex.cpow_def_of_ne_zero h₃,
    ← Complex.exp_neg, ← Complex.exp_add]
  congr 1
  rw [← Complex.ofReal_log (div_nonneg hn'.le hY.le), Real.log_div hn'.ne' hY.ne',
    Complex.ofReal_sub, ← Complex.ofReal_log hY.le,
    ← Complex.ofReal_natCast, ← Complex.ofReal_log hn'.le]
  ring
/-- Recover the twisted von Mangoldt sum by integration on the right Mellin line. -/
private theorem raw_primeTwist_rightMellin {A Y : ℝ} {f : ℝ → ℂ} {q : ℕ} [NeZero q]
    (χ : DirichletCharacter ℂ q) (hY : 0 < Y) (hf : CompactLogProfile A f) (t : ℝ) :
    (1 / (2 * (Real.pi : ℂ))) * (∫ v : ℝ, primeTwistMellinIntegrand χ Y t f (2 + (v : ℂ) * Complex.I)) =
      ∑' n : ℕ, (Λ n : ℂ) * χ (n : ZMod q) * mellinProfileInput f t (n / Y) := by
  let a (n : ℕ) : ℂ := χ (n : ZMod q) * (Λ n : ℂ)
  let s (v : ℝ) : ℂ := 2 + (v : ℂ) * Complex.I
  let K (v : ℝ) := primeTwistMellinKernel Y t f (s v)
  let F (n : ℕ) (v : ℝ) : ℂ := LSeries.term a (s v) n * K v
  let c := 1 / (2 * (Real.pi : ℂ))
  have hs (v : ℝ) : (s v).re = 2 := by simp [s, Complex.mul_re]
  have ha₀ : a 0 = 0 := by simp [a]
  have hCont : Continuous K := (primeTwistMellinKernel_differentiable hY hf t).continuous.comp
    (by unfold s; fun_prop)
  have hK : Integrable K := primeTwistMellinKernel_right_integrable hY hf t
  have hnorm (n : ℕ) (v : ℝ) : ‖F n v‖ = ‖LSeries.term a (2 : ℂ) n‖ * ‖K v‖ := by
    have he : (2 : ℂ).re = 2 := by norm_num
    simp only [F, norm_mul, LSeries.norm_term_eq, hs, he]
  have hF (n : ℕ) : Integrable (F n) := by
    have hterm : Continuous (fun v : ℝ => LSeries.term a (s v) n) := by
      simp_rw [LSeries.term_def₀ ha₀]
      by_cases hn : n = 0
      · simpa [hn, ha₀] using (continuous_const : Continuous fun _ : ℝ => (0 : ℂ))
      · simp_rw [Complex.cpow_def_of_ne_zero (by exact_mod_cast hn : (n : ℂ) ≠ 0)]
        dsimp only [s]
        fun_prop
    exact (hK.norm.const_mul ‖LSeries.term a (2 : ℂ) n‖).mono'
      (hterm.mul hCont).aestronglyMeasurable (Eventually.of_forall fun v => (hnorm n v).le)
  have hS : Summable (fun n => ‖LSeries.term a (2 : ℂ) n‖) :=
    ((New.LSeriesHasSum_mul_vonMangoldt χ (s := (2 : ℂ)) (by norm_num)).LSeriesSummable).norm
  have hfsum : Summable (fun n => ∫ v : ℝ, ‖F n v‖) := by
    simp_rw [hnorm, integral_const_mul]
    exact hS.mul_right _
  have hJ (v : ℝ) : (∑' n, F n v) = primeTwistMellinIntegrand χ Y t f (s v) := by
    have hRe : 1 < (s v).re := by rw [hs]; norm_num
    have h := (New.LSeriesHasSum_mul_vonMangoldt χ hRe).tsum_eq
    show (∑' n, LSeries.term a (s v) n * K v) = _
    rw [tsum_mul_right]
    exact congrArg (· * K v) h
  have hI (n : ℕ) : c * (∫ v : ℝ, F n v) = a n * mellinProfileInput f t (n / Y) := by
    by_cases hn : n = 0
    · simp [hn, ha₀, F]
    have hy : 0 < (n : ℝ) / Y := div_pos (by exact_mod_cast Nat.pos_of_ne_zero hn) hY
    have he (v : ℝ) : F n v = a n * ((((n : ℝ) / Y : ℝ) : ℂ) ^ (-(s v)) *
        logMellin f (2 + ((v + t : ℝ) : ℂ) * Complex.I)) := by
      dsimp only [F, K, primeTwistMellinKernel]
      rw [LSeries.term_def₀ ha₀]
      rw [Complex.cpow_neg, mul_assoc, ← mul_assoc ((↑n : ℂ) ^ s v)⁻¹,
        primeTwistMellin_cpow_scale (Nat.pos_of_ne_zero hn) hY]
      simp only [s, Complex.ofReal_add, add_mul, add_assoc]
    simp_rw [he, integral_const_mul]
    rw [mul_left_comm]
    exact congrArg (a n * ·) (logMellin_inverse hf t hy)
  calc
    _ = c * (∫ v : ℝ, ∑' n, F n v) := by simp_rw [hJ]; rfl
    _ = c * ∑' n, ∫ v : ℝ, F n v := by rw [integral_tsum_of_summable_integral_norm hF hfsum]
    _ = ∑' n, c * (∫ v : ℝ, F n v) := by rw [tsum_mul_left]
    _ = _ := tsum_congr fun n => (hI n).trans (by simp [a, mul_comm (χ (n : ZMod q))])
/-- The prime-twist integrand is analytic to the right of the critical line away from the principal pole under GRH. -/ private theorem primeTwistMellinIntegrand_analyticAt {A Y t : ℝ} {f : ℝ → ℂ} {q : ℕ}
    [NeZero q] (hGRH : DirichletLZerosOnLine) (χ : DirichletCharacter ℂ q) (hY : 0 < Y)
    (hf : CompactLogProfile A f) {s : ℂ} (hRe : 1 / 2 < s.re) (hp : χ ≠ 1 ∨ s ≠ 1) :
    AnalyticAt ℂ (primeTwistMellinIntegrand χ Y t f) s := by
  have hL := (differentiable_entireDirichletL χ).analyticAt s
  have hLog : AnalyticAt ℂ (logDeriv (entireDirichletL χ)) s :=
    hL.deriv.div hL (entireDirichletL_ne_zero_right hGRH χ hRe)
  have hPole : AnalyticAt ℂ (fun z : ℂ => ((if χ = 1 then 1 else 0) : ℂ) / (z - 1)) s := by
    by_cases hχ : χ = 1
    · exact analyticAt_const.div (analyticAt_id.sub analyticAt_const)
        (sub_ne_zero.mpr (hp.resolve_left (fun hc => hc hχ)))
    · simpa only [hχ, ite_false, zero_div] using (analyticAt_const (v := (0 : ℂ)) (x := s))
  exact (hPole.sub hLog).mul ((primeTwistMellinKernel_differentiable hY hf t).analyticAt s)
/-- The rectangular prime-twist contour picks up exactly the principal-character residue. -/
private theorem primeTwistMellin_rectangle {A Y t σ l r : ℝ} {f : ℝ → ℂ} {q : ℕ} [NeZero q]
    (hGRH : DirichletLZerosOnLine) (χ : DirichletCharacter ℂ q) (hY : 0 < Y)
    (hf : CompactLogProfile A f) (hσ : 1 / 2 < σ) (hσ₁ : σ < 1) (hl : l < 0) (hr : 0 < r) :
    rectangleIntegral (primeTwistMellinIntegrand χ Y t f) σ 2 l r =
      2 * (Real.pi : ℂ) * Complex.I * (if χ = 1 then primeTwistMellinKernel Y t f 1 else 0) := by
  classical
  let K := primeTwistMellinKernel Y t f
  let S : Finset ℂ := if χ = 1 then {1} else ∅
  have hK := primeTwistMellinKernel_differentiable hY hf t
  have hS (p : ℂ) (hp : p ∈ S) : χ = 1 ∧ p = 1 := by
    by_cases hχ : χ = 1
    · exact ⟨hχ, by simpa only [S, hχ, ite_true, Finset.mem_singleton] using hp⟩
    · simp [S, hχ] at hp
  have hRect := rectangleIntegral_eq_sum_simple_residues
    (f := primeTwistMellinIntegrand χ Y t f) (hσ₁.trans (by norm_num : (1 : ℝ) < 2))
    (hl.trans hr) S K
  rw [hRect]
  · by_cases hχ : χ = 1 <;> simp [S, hχ, K]
  · intro p hp
    obtain ⟨_, rfl⟩ := hS p hp
    simpa only [Complex.one_re, Complex.one_im] using ⟨hσ₁, by norm_num, hl, hr⟩
  · intro p hp hpS
    apply primeTwistMellinIntegrand_analyticAt hGRH χ hY hf
    · exact hσ.trans_le (Complex.mem_reProdIm.mp hp).1.1
    · by_cases hχ : χ = 1
      · exact Or.inr (fun he => hpS (by simp [S, hχ, he]))
      · exact Or.inl hχ
  · intro p hp
    obtain ⟨hχ, rfl⟩ := hS p hp
    let L := logDeriv (entireDirichletL χ)
    let G (s : ℂ) := dslope K 1 s - L s * K s
    have hL := (differentiable_entireDirichletL χ).analyticAt 1
    have hD : AnalyticAt ℂ L 1 := hL.deriv.div hL
      (entireDirichletL_ne_zero_right hGRH χ (by norm_num))
    have hS : AnalyticAt ℂ (dslope K 1) 1 := by
      obtain ⟨w, hw⟩ := hK.analyticAt 1
      exact ⟨_, hw.has_fpower_series_dslope_fslope⟩
    refine ⟨G, hS.sub (hD.mul (hK.analyticAt 1)), ?_⟩
    filter_upwards [self_mem_nhdsWithin] with s hs
    have hs' : s ≠ (1 : ℂ) := hs
    dsimp only [primeTwistMellinIntegrand, G]
    rw [dslope_of_ne _ hs', slope_def_field]
    change (((if χ = 1 then 1 else 0) : ℂ) / (s - 1) - L s) * K s =
      K 1 / (s - 1) + ((K s - K 1) / (s - 1) - L s * K s)
    rw [ite_eq_left hχ]
    field_simp [sub_ne_zero.mpr hs']
    ring
/-- Bound the pole-adjusted logarithmic derivative by a small power of the conductor and height. -/
private theorem primeTwistMellin_logDerivative_bound (hGRH : DirichletLZerosOnLine) {δ ν : ℝ}
    (hδ : 0 < δ) (hν : 0 < ν) :
    ∃ D : ℝ, 0 < D ∧ ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (s : ℂ),
      (1 / 2 : ℝ) + δ ≤ s.re → s.re ≤ 2 → 1 / 4 ≤ ‖s - 1‖ →
      ‖(((if χ = 1 then 1 else 0) : ℂ) / (s - 1) - logDeriv (entireDirichletL χ) s)‖ ≤
        D * ((q : ℝ) * (|s.im| + 2)) ^ ν := by
  obtain ⟨C, hC, hBound⟩ := logDerivative_rightStrip hGRH δ hδ
  let η := ν / 2
  have hη : 0 < η := half_pos hν
  refine ⟨4 + C / η ^ 2, by positivity, ?_⟩
  intro q _ χ s hRe hRe₂ hAway
  have hDen : 0 < ‖s - 1‖ := (by norm_num : (0 : ℝ) < 1 / 4).trans_le hAway
  have hs : s ≠ 1 := by intro he; simp [he] at hDen
  have hL₀ := dirichletRightHalfNonvanishing hGRH q χ s (by linarith only [hRe, hδ]) (Or.inr hs)
  have hL := hBound q χ s hRe hRe₂ (Or.inr hs)
  rw [← entireDirichletL_logDeriv_eq χ hL₀ (Or.inr hs)] at hL
  have hPole : ‖(((if χ = 1 then 1 else 0) : ℂ) / (s - 1))‖ ≤ 4 := by
    have hn : ‖((if χ = 1 then 1 else 0) : ℂ)‖ ≤ 1 := by split_ifs <;> simp
    rw [norm_div, div_le_iff₀ hDen]
    linarith only [hn, hAway]
  let Q := (q : ℝ) * (|s.im| + 2)
  have hq : (1 : ℝ) ≤ q := by exact_mod_cast NeZero.pos q
  have hQ : 1 ≤ Q := by
    dsimp only [Q]
    exact one_le_mul_of_one_le_of_one_le hq (by linarith only [abs_nonneg s.im])
  have hQ₀ : 0 < Q := zero_lt_one.trans_le hQ
  have hlog : Real.log Q ^ 2 ≤ Q ^ ν / η ^ 2 := by
    calc
      _ ≤ (Q ^ η / η) ^ 2 :=
        pow_le_pow_left₀ (Real.log_nonneg hQ) (Real.log_le_rpow_div hQ₀.le hη) 2
      _ = _ := by
        rw [div_pow, ← Real.rpow_two (Q ^ η), ← Real.rpow_mul hQ₀.le]
        congr 2
        dsimp only [η]
        ring
  calc
    _ ≤ 4 + C * Real.log Q ^ 2 := (norm_sub_le _ _).trans (add_le_add hPole hL)
    _ ≤ 4 * Q ^ ν + C * (Q ^ ν / η ^ 2) := add_le_add
      (by simpa only [mul_one] using mul_le_mul_of_nonneg_left (Real.one_le_rpow hQ hν.le) (by norm_num : 0 ≤ (4 : ℝ)))
      (mul_le_mul_of_nonneg_left hlog hC.le)
    _ = _ := by unfold Q; ring
/-- Bound the Mellin integrand uniformly along a vertical line to the right of the critical line. -/
private theorem primeTwistMellin_integrand_line_bound (hGRH : DirichletLZerosOnLine) (A : ℝ)
    {δ ν : ℝ} (hδ : 0 < δ) (hν : 0 < ν) :
    ∃ C : ℝ, 0 < C ∧ ∀ {f : ℝ → ℂ}, CompactLogProfile A f → ∀ {Y : ℝ}, 0 < Y →
      ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (t a v : ℝ),
        (1 / 2 : ℝ) + δ ≤ a → a ≤ 2 → 1 / 4 ≤ ‖((a : ℂ) + (v : ℂ) * Complex.I) - 1‖ →
        ‖primeTwistMellinIntegrand χ Y t f ((a : ℂ) + (v : ℂ) * Complex.I)‖ ≤
          (C * Y ^ a * ((q : ℝ) * (|t| + 2)) ^ ν) * (1 + |v + t|) ^ (ν - 2) := by
  obtain ⟨L, hL, hLog⟩ := primeTwistMellin_logDerivative_bound hGRH hδ hν
  obtain ⟨K, hK, hKernel⟩ := primeTwistMellinKernel_line_bound A
  refine ⟨L * K, mul_pos hL hK, ?_⟩
  intro f hf Y hY q _ χ t a v ha ha₂ hAway
  let s : ℂ := (a : ℂ) + (v : ℂ) * Complex.I
  have hRe : s.re = a := by simp [s, Complex.mul_re]
  have hIm : s.im = v := by simp [s, Complex.mul_im]
  have hMain := hLog q χ s (hRe ▸ ha) (hRe ▸ ha₂) hAway
  rw [hIm] at hMain
  have hKern := hKernel hf hY t a ⟨by linarith only [ha, hδ], ha₂⟩ v
  have hTwist : |v| ≤ |v + t| + |t| := by
    simpa only [add_neg_cancel_right, abs_neg] using abs_add_le (v + t) (-t)
  have hQ : (q : ℝ) * (|v| + 2) ≤ ((q : ℝ) * (|t| + 2)) * (1 + |v + t|) := by
    rw [mul_assoc]
    apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
    nlinarith only [hTwist, abs_nonneg (v + t), mul_nonneg (abs_nonneg t) (abs_nonneg (v + t))]
  have hT : 0 < 1 + |v + t| := by positivity
  have hPower := Real.rpow_le_rpow (by positivity : 0 ≤ (q : ℝ) * (|v| + 2)) hQ hν.le
  rw [Real.mul_rpow (by positivity : 0 ≤ (q : ℝ) * (|t| + 2)) hT.le] at hPower
  unfold primeTwistMellinIntegrand
  rw [norm_mul]
  calc
    _ ≤ (L * (((q : ℝ) * (|t| + 2)) ^ ν * (1 + |v + t|) ^ ν)) *
        (Y ^ a * (K / (1 + |v + t|) ^ 2)) :=
      mul_le_mul (hMain.trans (mul_le_mul_of_nonneg_left hPower hL.le)) hKern (norm_nonneg _) (by positivity)
    _ = _ := by
      rw [Real.rpow_sub hT, Real.rpow_two]
      ring
/-- Bound a compact-profile von Mangoldt twist after subtracting its principal contribution. -/
private theorem compactProfile_primeTwist_bound (hGRH : DirichletLZerosOnLine) (A : ℝ)
    {δ ν : ℝ} (hδ : 0 < δ) (hδ₁ : δ ≤ 1 / 4) (hν : 0 < ν) (hν₁ : ν < 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ {f : ℝ → ℂ}, CompactLogProfile A f → ∀ {Y : ℝ}, 1 ≤ Y →
      ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (t : ℝ),
        ‖(∑' n : ℕ, (Λ n : ℂ) * χ (n : ZMod q) * mellinProfileInput f t (n / Y)) -
          (if χ = 1 then primeTwistMellinKernel Y t f 1 else 0)‖ ≤
          C * Y ^ ((1 / 2 : ℝ) + δ) * ((q : ℝ) * (|t| + 2)) ^ ν := by
  obtain ⟨B, hB, hPoint⟩ := primeTwistMellin_integrand_line_bound hGRH A hδ hν
  let g (u : ℝ) := (1 + |u|) ^ (ν - 2)
  have hg : Integrable g := integrable_one_add_abs_rpow (by linarith only [hν₁])
  let c₀ : ℂ := 1 / (2 * (Real.pi : ℂ))
  refine ⟨1 + ‖c₀‖ * B * (∫ u : ℝ, g u), ?_, ?_⟩
  · have hG : 0 ≤ ∫ u : ℝ, g u := integral_nonneg (fun _ => by dsimp only [g]; positivity)
    positivity
  intro f hf Y hY q _ χ t
  let F := primeTwistMellinIntegrand χ Y t f
  let σ := (1 / 2 : ℝ) + δ
  let Q := (q : ℝ) * (|t| + 2)
  let J (a v : ℝ) := F ((a : ℂ) + (v : ℂ) * Complex.I)
  let R := if χ = 1 then primeTwistMellinKernel Y t f 1 else 0
  have hY₀ : 0 < Y := zero_lt_one.trans_le hY
  have hσ : (1 / 2 : ℝ) < σ := by dsimp only [σ]; linarith only [hδ]
  have hσ₁ : σ ≤ 3 / 4 := by dsimp only [σ]; linarith only [hδ₁]
  have hσ₂ : σ < 1 := hσ₁.trans_lt (by norm_num)
  have hLine (a v : ℝ) (ha : a ∈ Set.Icc σ 2) (he : 1 ≤ |v| ∨ 1 / 4 ≤ |a - 1|) :
      ‖J a v‖ ≤ (B * Y ^ a * Q ^ ν) * g (v + t) := by
    apply hPoint hf hY₀ q χ t a v ha.1 ha.2
    rcases he with hv | hre
    · have h := Complex.abs_im_le_norm ((a : ℂ) + (v : ℂ) * Complex.I - 1)
      simp [Complex.sub_im, Complex.add_im, Complex.mul_im] at h
      exact ((by norm_num : (1 / 4 : ℝ) ≤ 1).trans hv).trans h
    · have h := Complex.abs_re_le_norm ((a : ℂ) + (v : ℂ) * Complex.I - 1)
      simp [Complex.sub_re, Complex.add_re, Complex.mul_re] at h
      exact hre.trans h
  have hG := hg.comp_add_right t
  have hV (a : ℝ) (ha : a ∈ Set.Icc σ 2) (hFar : 1 / 4 ≤ |a - 1|) : Integrable (J a) := by
    have hCon : Continuous (J a) := by
      apply continuous_iff_continuousAt.mpr
      intro v
      let s : ℂ := (a : ℂ) + (v : ℂ) * Complex.I
      have hRe : s.re = a := by simp [s, Complex.mul_re]
      have hs : s ≠ 1 := by
        intro he
        have hac : a = 1 := by simpa [he] using hRe.symm
        norm_num [hac] at hFar
      have hParam : Continuous (fun u : ℝ => (a : ℂ) + (u : ℂ) * Complex.I) :=
        continuous_const.add (Complex.continuous_ofReal.mul continuous_const)
      have hAt : ContinuousAt F ((a : ℂ) + (v : ℂ) * Complex.I) :=
        (primeTwistMellinIntegrand_analyticAt hGRH χ hY₀ hf
          (hRe ▸ hσ.trans_le ha.1) (Or.inr hs)).continuousAt
      exact ContinuousAt.comp (f := fun u : ℝ => (a : ℂ) + (u : ℂ) * Complex.I) hAt hParam.continuousAt
    exact (hG.const_mul (B * Y ^ a * Q ^ ν)).mono' hCon.aestronglyMeasurable
      (Eventually.of_forall fun v => hLine a v ha (Or.inr hFar))
  have hσIn : σ ∈ Set.Icc σ 2 := ⟨le_rfl, hσ₁.trans (by norm_num)⟩
  have hTwoIn : (2 : ℝ) ∈ Set.Icc σ 2 := ⟨hσIn.2, le_rfl⟩
  have hσFar : 1 / 4 ≤ |σ - 1| := by rw [abs_of_neg (sub_neg.mpr hσ₂)]; linarith only [hσ₁]
  have hV₀ := hV σ hσIn hσFar
  have hV₁ := hV 2 hTwoIn (by norm_num)
  let b (n : ℕ) := (n : ℝ) + |t| + 2
  have hb (n : ℕ) : 0 < b n := by dsimp only [b]; positivity
  have hb1 (n : ℕ) : 1 ≤ b n := by dsimp only [b]; linarith [abs_nonneg t, Nat.cast_nonneg (α := ℝ) n]
  have hbTop : Tendsto b atTop atTop := by
    apply Filter.tendsto_atTop.mpr
    intro v
    filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually_ge_atTop v] with n hn
    dsimp only [b]
    linarith only [hn, abs_nonneg t]
  have hHoriz (v : ℕ → ℝ) (hv : ∀ n, |v n| = b n) :
      Tendsto (fun n => ∫ a : ℝ in σ..2, J a (v n)) atTop (𝓝 0) := by
    let B' := B * Y ^ (2 : ℝ) * Q ^ ν
    have hB' : 0 ≤ B' := by dsimp only [B', Q]; positivity
    have hbLarge (n : ℕ) : (n : ℝ) + 1 ≤ 1 + |v n + t| := by
      have ht : |v n| ≤ |v n + t| + |t| := by
        simpa only [add_neg_cancel_right, abs_neg] using abs_add_le (v n + t) (-t)
      rw [hv] at ht
      dsimp only [b] at ht
      linarith only [ht]
    have hNorm (n : ℕ) (a : ℝ) (ha : a ∈ Set.Icc σ 2) :
        ‖J a (v n)‖ ≤ B' * ((n : ℝ) + 1) ^ (ν - 2) := by
      refine (hLine a (v n) ha (Or.inl (by rw [hv]; exact hb1 n))).trans ?_
      apply mul_le_mul _ _ (by dsimp only [g]; positivity) hB'
      · dsimp only [B']
        exact mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hY ha.2) hB.le)
          (Real.rpow_nonneg (by dsimp only [Q]; positivity) _)
      · exact Real.rpow_le_rpow_of_nonpos (by positivity) (hbLarge n) (by linarith only [hν₁])
    have hEdge (n : ℕ) : ‖∫ a : ℝ in σ..2, J a (v n)‖ ≤
        (2 * B') * ((n : ℝ) + 1) ^ (ν - 2) := by
      refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := B' * ((n : ℝ) + 1) ^ (ν - 2))
        (fun a ha => hNorm n a (by simpa only [uIcc_of_le hσIn.2] using uIoc_subset_uIcc ha))).trans ?_
      rw [abs_of_nonneg (sub_nonneg.mpr hσIn.2)]
      have hlen : 2 - σ ≤ 2 := by linarith only [hσ]
      calc
        _ ≤ (B' * ((n : ℝ) + 1) ^ (ν - 2)) * 2 := mul_le_mul_of_nonneg_left hlen (by positivity)
        _ = _ := by ring
    have hN : Tendsto (fun n : ℕ => (n : ℝ) + 1) atTop atTop := by
      apply Filter.tendsto_atTop.mpr
      intro v
      filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually_ge_atTop v] with n hn
      linarith only [hn]
    have hLim := ((tendsto_rpow_neg_atTop (y := 2 - ν) (by linarith only [hν₁])).comp hN).const_mul (2 * B')
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    exact squeeze_zero (fun _ => norm_nonneg _) hEdge
      (by simpa only [Function.comp_def, neg_sub, mul_zero] using hLim)
  have hc := hHoriz (fun n => -b n) (fun n => abs_of_neg (neg_neg_of_pos (hb n)) |>.trans (neg_neg _))
  have hd := hHoriz b (fun n => abs_of_pos (hb n))
  have hLeft := intervalIntegral_tendsto_integral hV₀ (tendsto_neg_atTop_atBot.comp hbTop) hbTop
  have hRight := intervalIntegral_tendsto_integral hV₁ (tendsto_neg_atTop_atBot.comp hbTop) hbTop
  have hRectLimit : Tendsto (fun n => rectangleIntegral F σ 2 (-b n) (b n)) atTop
      (𝓝 (Complex.I * (∫ v : ℝ, J 2 v) - Complex.I * ∫ v : ℝ, J σ v)) := by
    simpa only [rectangleIntegral, J, Complex.ofReal_ofNat, zero_sub, neg_zero, zero_add, Function.comp_def] using
      ((hc.sub hd).add (hRight.const_mul Complex.I)).sub (hLeft.const_mul Complex.I)
  have hResidues : Tendsto (fun n => rectangleIntegral F σ 2 (-b n) (b n)) atTop
      (𝓝 (2 * (Real.pi : ℂ) * Complex.I * R)) :=
    tendsto_const_nhds.congr
      (fun n => (primeTwistMellin_rectangle hGRH χ hY₀ hf hσ hσ₂ (neg_neg_of_pos (hb n)) (hb n)).symm)
  have hEq : (∫ v : ℝ, J 2 v) - (∫ v : ℝ, J σ v) = 2 * (Real.pi : ℂ) * R := by
    apply mul_left_cancel₀ Complex.I_ne_zero
    rw [mul_sub, tendsto_nhds_unique hRectLimit hResidues]
    ring
  have hInv := raw_primeTwist_rightMellin χ hY₀ hf t
  have hC : c₀ * (∫ v : ℝ, J 2 v) =
      ∑' n : ℕ, (Λ n : ℂ) * χ (n : ZMod q) * mellinProfileInput f t (n / Y) := by
    simpa only [c₀, J, F, Complex.ofReal_ofNat] using hInv
  have hπ : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_pos.ne'
  have hShift : c₀ * (∫ v : ℝ, J 2 v) - R = c₀ * (∫ v : ℝ, J σ v) := by
    calc
      _ = c₀ * (((∫ v : ℝ, J 2 v) - (∫ v : ℝ, J σ v)) + (∫ v : ℝ, J σ v)) - R := by ring
      _ = _ := by rw [hEq]; dsimp only [c₀]; field_simp [hπ]; ring
  change ‖(∑' n : ℕ, (Λ n : ℂ) * χ (n : ZMod q) * mellinProfileInput f t (n / Y)) - R‖ ≤ _
  rw [← hC, hShift, norm_mul]
  have hI : ‖∫ v : ℝ, J σ v‖ ≤ (B * Y ^ σ * Q ^ ν) * ∫ v : ℝ, g v := by
    calc
      _ ≤ ∫ v : ℝ, ‖J σ v‖ := norm_integral_le_integral_norm _
      _ ≤ ∫ v : ℝ, (B * Y ^ σ * Q ^ ν) * g (v + t) :=
        integral_mono hV₀.norm (hG.const_mul _) (fun v => hLine σ v hσIn (Or.inr hσFar))
      _ = _ := by rw [integral_const_mul, integral_add_right_eq_self]
  calc
    _ ≤ ‖c₀‖ * ((B * Y ^ σ * Q ^ ν) * ∫ v : ℝ, g v) :=
      mul_le_mul_of_nonneg_left hI (norm_nonneg _)
    _ = (‖c₀‖ * B * ∫ v : ℝ, g v) * Y ^ σ * Q ^ ν := by ring
    _ ≤ _ := by
      have hq : 0 ≤ Q ^ ν := Real.rpow_nonneg (by dsimp only [Q]; positivity) _
      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (by linarith)
        (Real.rpow_nonneg hY₀.le σ)) hq
/-- Pull a smooth dyadic weight back to logarithmic coordinates. -/
private def smoothWeightProfile (w : ℝ → ℂ) (u : ℝ) : ℂ := w (Real.exp u)
/-- Explicit bound on the logarithmic profile and its first two derivatives. -/
private def smoothWeightProfileBound (bounds : ℕ → ℝ) : ℝ :=
  max 0 (bounds 0) + Real.exp 1 * max 0 (bounds 1) + Real.exp 1 ^ 2 * max 0 (bounds 2)
/-- The pullback of a smooth dyadic weight satisfies the compact logarithmic profile conditions. -/
private theorem smoothWeightProfile_compact {bounds : ℕ → ℝ} {w : ℝ → ℂ}
    (hw : SmoothBoxWeight bounds w) :
    CompactLogProfile (smoothWeightProfileBound bounds) (smoothWeightProfile w) := by
  let E := Real.exp 1
  have hE : 0 < E := Real.exp_pos _
  have hlog : Real.log 2 < 1 := by
    have h := Real.log_lt_sub_one_of_pos (show (0 : ℝ) < 2 by norm_num) (by norm_num)
    norm_num at h
    exact h
  have hSmooth : ContDiff ℝ 2 (smoothWeightProfile w) := (hw.1.of_le (by simp)).comp Real.contDiff_exp
  have hOutside (u : ℝ) (hu : u ∉ logProfileInterval) : smoothWeightProfile w u = 0 := by
    apply hw.2.1
    intro he
    obtain ⟨h₁, h₂⟩ := (show (1 / 2 : ℝ) ≤ Real.exp u ∧ Real.exp u ≤ 2 from he)
    have hu₂ := (Real.log_le_log (Real.exp_pos u) h₂).trans hlog.le
    have hu₁ := Real.log_le_log (by norm_num : (0 : ℝ) < 1 / 2) h₁
    rw [Real.log_exp] at hu₁ hu₂
    rw [one_div, Real.log_inv] at hu₁
    exact hu ⟨by linarith only [hlog, hu₁], hu₂⟩
  have hw₁ : Differentiable ℝ w := hw.1.differentiable (by simp)
  have hw₂ : Differentiable ℝ (deriv w) := by
    rw [← iteratedDeriv_one]
    exact hw.1.differentiable_iteratedDeriv 1 (by simp)
  have hD (u : ℝ) : deriv (smoothWeightProfile w) u =
      (Real.exp u : ℂ) * deriv w (Real.exp u) := by
    change deriv (fun x : ℝ => w (Real.exp x)) u = _
    simpa only [Function.comp_def, Complex.real_smul] using
      ((hw₁ (Real.exp u)).hasDerivAt.scomp u (Real.hasDerivAt_exp u)).deriv
  have hD₂ (u : ℝ) : iteratedDeriv 2 (smoothWeightProfile w) u =
      (Real.exp u : ℂ) * deriv w (Real.exp u) +
      (Real.exp u : ℂ) ^ 2 * iteratedDeriv 2 w (Real.exp u) := by
    have hL : HasDerivAt (fun z : ℝ => (Real.exp z : ℂ)) (Real.exp u : ℂ) u :=
      Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt u (Real.hasDerivAt_exp u)
    have hR : HasDerivAt (fun z : ℝ => deriv w (Real.exp z))
        ((Real.exp u : ℂ) * deriv (deriv w) (Real.exp u)) u := by
      simpa only [Function.comp_def, Complex.real_smul] using
        (hw₂ (Real.exp u)).hasDerivAt.scomp u (Real.hasDerivAt_exp u)
    have hProd := (hL.mul hR).deriv
    change deriv (fun x : ℝ => (Real.exp x : ℂ) * deriv w (Real.exp x)) u = _ at hProd
    rw [show (2 : ℕ) = 1 + 1 by rfl, iteratedDeriv_succ, iteratedDeriv_one, funext hD,
      hProd, iteratedDeriv_succ, iteratedDeriv_one]
    ring
  have hNonneg : 0 ≤ smoothWeightProfileBound bounds := by unfold smoothWeightProfileBound; positivity
  refine ⟨hNonneg, hSmooth, hOutside, ?_⟩
  intro k hk u
  by_cases hu : u ∈ logProfileInterval
  · have he : Real.exp u ≤ E := Real.exp_le_exp.mpr hu.2
    have h₀ : ‖w (Real.exp u)‖ ≤ max 0 (bounds 0) :=
      (by simpa only [iteratedDeriv_zero] using hw.2.2 0 (Real.exp u) :
        ‖w (Real.exp u)‖ ≤ bounds 0).trans (le_max_right _ _)
    have h₁ : ‖deriv w (Real.exp u)‖ ≤ max 0 (bounds 1) :=
      (by simpa only [iteratedDeriv_one] using hw.2.2 1 (Real.exp u) :
        ‖deriv w (Real.exp u)‖ ≤ bounds 1).trans (le_max_right _ _)
    have h₂ : ‖iteratedDeriv 2 w (Real.exp u)‖ ≤ max 0 (bounds 2) :=
      (hw.2.2 2 (Real.exp u)).trans (le_max_right _ _)
    have hTerm₁ : ‖(Real.exp u : ℂ) * deriv w (Real.exp u)‖ ≤ E * max 0 (bounds 1) := by
      rw [norm_mul, Complex.norm_of_nonneg (Real.exp_pos _).le]
      exact mul_le_mul he h₁ (norm_nonneg _) hE.le
    have hTerm₂ : ‖(Real.exp u : ℂ) ^ 2 * iteratedDeriv 2 w (Real.exp u)‖ ≤
        E ^ 2 * max 0 (bounds 2) := by
      rw [norm_mul, norm_pow, Complex.norm_of_nonneg (Real.exp_pos _).le]
      exact mul_le_mul (pow_le_pow_left₀ (Real.exp_pos _).le he 2) h₂ (norm_nonneg _) (by positivity)
    interval_cases k
    · rw [iteratedDeriv_zero]
      exact h₀.trans (show max 0 (bounds 0) ≤ smoothWeightProfileBound bounds by
        dsimp [smoothWeightProfileBound]
        linarith only [show 0 ≤ Real.exp 1 * max 0 (bounds 1) by positivity,
          show 0 ≤ Real.exp 1 ^ 2 * max 0 (bounds 2) by positivity])
    · rw [iteratedDeriv_one, hD]
      exact hTerm₁.trans (show E * max 0 (bounds 1) ≤ smoothWeightProfileBound bounds by
        dsimp [smoothWeightProfileBound, E]
        linarith only [le_max_left 0 (bounds 0), show 0 ≤ Real.exp 1 ^ 2 * max 0 (bounds 2) by positivity])
    · rw [hD₂]
      exact (norm_add_le _ _).trans ((add_le_add hTerm₁ hTerm₂).trans (by
        dsimp [smoothWeightProfileBound, E]
        linarith only [le_max_left 0 (bounds 0)]))
  · have he : smoothWeightProfile w =ᶠ[𝓝 u] (0 : ℝ → ℂ) := by
      filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hu] with v hv
      exact hOutside v hv
    rw [he.iteratedDeriv_eq k, iteratedDeriv_const_zero, norm_zero]
    exact hNonneg
/-- The reciprocal logarithmic weight after substituting the coordinate Y exp u. -/
private def reciprocalLogProfile (Y u : ℝ) : ℂ := ((((Real.log Y + u)⁻¹ : ℝ)) : ℂ)
/-- Control the reciprocal logarithmic profile and its first two derivatives on the support interval. -/
private theorem reciprocalLogProfile_bound {Y : ℝ} (hY : 2 ≤ Real.log Y) {u : ℝ}
    (hu : u ∈ logProfileInterval) :
    ContDiffAt ℝ 2 (reciprocalLogProfile Y) u ∧
      ∀ k : ℕ, k ≤ 2 → ‖iteratedDeriv k (reciprocalLogProfile Y) u‖ ≤ 2 := by
  have hu' : -1 ≤ u := hu.1
  have hden : 1 ≤ Real.log Y + u := by linarith only [hY, hu']
  have hpos : 0 < Real.log Y + u := zero_lt_one.trans_le hden
  have hDiff (n : WithTop ℕ∞) : ContDiffAt ℝ n (fun v : ℝ => (Real.log Y + v)⁻¹) u :=
    (by fun_prop : ContDiffAt ℝ n (fun v : ℝ => Real.log Y + v) u).inv hpos.ne'
  refine ⟨Complex.ofRealCLM.contDiff.contDiffAt.comp u (hDiff _), ?_⟩
  intro k hk
  have hder : iteratedDeriv k (reciprocalLogProfile Y) u =
      ((iteratedDeriv k (fun v : ℝ => (Real.log Y + v)⁻¹) u : ℝ) : ℂ) := by
    exact mellin_iteratedDeriv_ofReal (hDiff _)
  rw [hder, Complex.norm_real, Real.norm_eq_abs, iteratedDeriv_eq_iterate]
  have hLinear : (fun v : ℝ => (Real.log Y + v)⁻¹) = fun v : ℝ => (1 * v + Real.log Y)⁻¹ := by
    ext v
    rw [one_mul, add_comm]
  rw [hLinear, iter_deriv_inv_linear]
  simp only [one_pow, mul_one, one_mul, add_comm u (Real.log Y)]
  rw [show -1 - (k : ℤ) = -((k + 1 : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast, ← inv_pow]
  simp only [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_nonneg (Nat.cast_nonneg k.factorial : (0 : ℝ) ≤ k.factorial), abs_of_pos (inv_pos.mpr hpos)]
  have hInv : (Real.log Y + u)⁻¹ ≤ 1 := (inv_le_one₀ hpos).mpr hden
  have hPow : (Real.log Y + u)⁻¹ ^ (k + 1) ≤ 1 :=
    pow_le_one₀ (inv_nonneg.mpr hpos.le) hInv
  have hkF : (k.factorial : ℝ) ≤ 2 := by interval_cases k <;> norm_num
  simpa using mul_le_mul hkF hPow (by positivity) (by norm_num)
/-- Dividing the smooth weight by its logarithm preserves the compact profile bounds at large scales. -/
private theorem smoothWeightProfile_divLog_compact {bounds : ℕ → ℝ} {w : ℝ → ℂ}
    (hw : SmoothBoxWeight bounds w) {Y : ℝ} (hY : 2 ≤ Real.log Y) :
    CompactLogProfile (4 * smoothWeightProfileBound bounds * 2)
      (smoothWeightProfile w * reciprocalLogProfile Y) :=
  logProfile_mul (smoothWeightProfile_compact hw) (by norm_num)
    (fun _ hu => (reciprocalLogProfile_bound hY hu).1)
    (fun k hk _ hu => (reciprocalLogProfile_bound hY hu).2 k hk)
/-- Rewrite the centered Mangoldt twist using a logarithmic profile and the principal Mellin term. -/
private theorem centeredMangoldtTwist_eq_profile {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    {Y : ℝ} (hY : 4 ≤ Y) (t : ℝ) {w f : ℝ → ℂ}
    (hOut : ∀ y ∉ Set.Icc (1 / 2 : ℝ) 2, w y = 0)
    (hEq : ∀ y : ℝ, 0 < y → f (Real.log y) = w y) :
    centeredMangoldtTwist χ Y t w =
      (∑' n : ℕ, (Λ n : ℂ) * χ (n : ZMod q) * mellinProfileInput f t (n / Y)) -
        (if χ = 1 then primeTwistMellinKernel Y t f 1 else 0) := by
  have hY₀ : 0 < Y := (by norm_num : (0 : ℝ) < 4).trans_le hY
  let g := mellinProfileInput f t
  have hForm (y : ℝ) (hy : 0 < y) : g y = w y * (y : ℂ) ^ ((t : ℂ) * Complex.I) := by
    simp only [g, mellinProfileInput, hy, ite_true, hEq y hy]
  have hLow (y : ℝ) (hy : y ≤ 0) : g y = 0 := by simp [g, mellinProfileInput, not_lt_of_ge hy]
  have hSupp (y : ℝ) (hy : y ∉ Set.Icc (1 / 2 : ℝ) 2) : g y = 0 := by
    by_cases hp : 0 < y
    · rw [hForm y hp, hOut y hy, zero_mul]
    · exact hLow _ (le_of_not_gt hp)
  have hSum :
      (∑' n : ℕ, (Λ n : ℂ) * χ (n : ZMod q) * g (n / Y)) =
      ∑ n ∈ Finset.Icc 2 ⌊2 * Y⌋₊,
        w (n / Y) * χ (n : ZMod q) * (((n : ℝ) / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) * (Λ n : ℂ) := by
    rw [tsum_eq_sum (s := Finset.Icc 2 ⌊2 * Y⌋₊)]
    · apply Finset.sum_congr rfl
      intro n hn
      have hn₀ : (0 : ℝ) < n := by
        exact_mod_cast (by have h := (Finset.mem_Icc.mp hn).1; omega : 0 < n)
      rw [hForm _ (div_pos hn₀ hY₀)]
      ring
    · intro n hn
      by_cases hsmall : n < 2
      · interval_cases n <;> simp
      · have hn' : ⌊2 * Y⌋₊ < n := lt_of_not_ge (fun h => hn (Finset.mem_Icc.mpr ⟨le_of_not_gt hsmall, h⟩))
        have hAbove : 2 * Y < (n : ℝ) := (Nat.floor_lt (by positivity)).mp hn'
        have hG : g (n / Y) = 0 := hSupp _ (fun h =>
          (not_le_of_gt ((lt_div_iff₀ hY₀).mpr hAbove)) h.2)
        rw [hG, mul_zero]
  have hCenter : primeTwistMellinKernel Y t f 1 =
      ∫ y in Set.Icc (max 2 (Y / 2)) (2 * Y),
        w (y / Y) * ((y / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) := by
    have hRange : ∀ y ∈ Set.Icc (max 2 (Y / 2)) (2 * Y), 0 < y / Y := by
      intro y hy
      exact div_pos ((by norm_num : (0 : ℝ) < 2).trans_le ((le_max_left _ _).trans hy.1)) hY₀
    have hInt : (∫ y in Set.Icc (max 2 (Y / 2)) (2 * Y),
        w (y / Y) * ((y / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I)) =
        ∫ y : ℝ, g (y / Y) := by
      refine (setIntegral_congr_fun measurableSet_Icc (fun y hy => (hForm _ (hRange y hy)).symm)).trans ?_
      apply setIntegral_eq_integral_of_forall_compl_eq_zero
      intro y hy
      apply hSupp
      intro hu
      apply hy
      have hy₁ := (le_div_iff₀ hY₀).mp hu.1
      have hy₂ := (div_le_iff₀ hY₀).mp hu.2
      exact ⟨max_le (by linarith only [hy₁, hY]) (by linarith only [hy₁]), hy₂⟩
    rw [hInt, Measure.integral_comp_div, abs_of_pos hY₀, Complex.real_smul, primeTwistMellinKernel,
      Complex.cpow_one, ← mellin_mellinProfileInput]
    congr 1
    simpa [mellin, g, one_smul] using (setIntegral_eq_integral_of_forall_compl_eq_zero
      (s := Set.Ioi (0 : ℝ)) (f := g) (fun y hy => hLow _ (le_of_not_gt hy)))
  unfold centeredMangoldtTwist
  rw [hSum, hCenter]
/-- Give a uniform elementary bound for the centered prime twist at bounded scale. -/
private theorem centeredPrimeTwist_small {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    {Y M B : ℝ} (hY : 2 ≤ Y) (hYM : Y ≤ M) (hB : 0 ≤ B) (t : ℝ)
    {w : ℝ → ℂ} (hw : ∀ y, ‖w y‖ ≤ B) (weighted : Bool) :
    ‖centeredPrimeTwist χ Y t w weighted‖ ≤
      ((⌊2 * M⌋₊ : ℝ) + 1) * (B * max 1 (Real.log (2 * M))) +
        (2 * M) * (B * max 1 (Real.log 2)⁻¹) := by
  have hY₀ : 0 < Y := (by norm_num : (0 : ℝ) < 2).trans_le hY
  let S := (Finset.Icc 2 ⌊2 * Y⌋₊).filter Nat.Prime
  let a (p : ℕ) := w (p / Y) * χ (p : ZMod q) * (((p : ℝ) / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) *
    (if weighted then (Real.log p : ℂ) else 1)
  let I := Set.Icc (max 2 (Y / 2)) (2 * Y)
  let b (y : ℝ) := w (y / Y) * ((y / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) *
    (if weighted then 1 else (Real.log y : ℂ)⁻¹)
  have hPhase (y : ℝ) (hy : 0 < y) :
      ‖((y / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I)‖ = 1 := by
    rw [Complex.norm_cpow_eq_rpow_re_of_pos (div_pos hy hY₀)]
    simp [Complex.mul_re]
  have hSum : ‖∑ p ∈ S, a p‖ ≤ ((⌊2 * M⌋₊ : ℝ) + 1) * (B * max 1 (Real.log (2 * M))) := by
    have hSub : S ⊆ Finset.range (⌊2 * M⌋₊ + 1) := by
      intro p hp
      have hp' := (Finset.mem_Icc.mp (Finset.mem_filter.mp hp).1).2
      exact Finset.mem_range.mpr (Nat.lt_succ_of_le (hp'.trans (Nat.floor_mono (by linarith only [hYM]))))
    calc
      _ ≤ ∑ p ∈ S, ‖a p‖ := norm_sum_le _ _
      _ ≤ ∑ _p ∈ S, B * max 1 (Real.log (2 * M)) := by
        refine Finset.sum_le_sum fun p hp => ?_
        obtain ⟨hp₁, hp₂⟩ := Finset.mem_Icc.mp (Finset.mem_filter.mp hp).1
        have hp₀ : 0 < (p : ℝ) := by exact_mod_cast (by omega : 0 < p)
        have hp₁R : 1 ≤ (p : ℝ) := by exact_mod_cast (by omega : 1 ≤ p)
        have hp₂R := ((Nat.le_floor_iff (by positivity)).mp hp₂).trans (by linarith only [hYM] : 2 * Y ≤ 2 * M)
        have hl : ‖(if weighted then (Real.log p : ℂ) else 1)‖ ≤ max 1 (Real.log (2 * M)) := by
          cases weighted
          · simpa only [Bool.false_eq_true, ite_false, norm_one] using le_max_left (1 : ℝ) (Real.log (2 * M))
          · simp only [ite_true, Complex.norm_of_nonneg (Real.log_nonneg hp₁R)]
            exact (Real.log_le_log hp₀ hp₂R).trans (le_max_right _ _)
        dsimp only [a]
        rw [norm_mul, norm_mul, norm_mul, hPhase _ hp₀, mul_one]
        refine mul_le_mul ?_ hl (norm_nonneg _) hB
        simpa only [mul_one] using mul_le_mul (hw _) (χ.norm_le_one _) (norm_nonneg _) hB
      _ ≤ ∑ _p ∈ Finset.range (⌊2 * M⌋₊ + 1), B * max 1 (Real.log (2 * M)) :=
        Finset.sum_le_sum_of_subset_of_nonneg hSub (fun _ _ _ => by positivity)
      _ = _ := by simp [nsmul_eq_mul]
  have hInt : ‖(if χ = 1 then ∫ y in I, b y else 0)‖ ≤ (2 * M) * (B * max 1 (Real.log 2)⁻¹) := by
    split_ifs with he
    · have hVol : volume.real I ≤ 2 * M := by
        dsimp only [I]
        rw [Real.volume_real_Icc_of_le (max_le (by linarith only [hY]) (by linarith only [hY₀]))]
        linarith only [le_max_left (2 : ℝ) (Y / 2), hYM]
      have hP (y : ℝ) (hy : y ∈ I) : ‖b y‖ ≤ B * max 1 (Real.log 2)⁻¹ := by
        have hy2 : (2 : ℝ) ≤ y := (le_max_left _ _).trans hy.1
        have hy₀ := (by norm_num : (0 : ℝ) < 2).trans_le hy2
        have hLog : 0 < Real.log 2 := Real.log_pos (by norm_num)
        have hl : ‖(if weighted then 1 else (Real.log y : ℂ)⁻¹)‖ ≤ max 1 (Real.log 2)⁻¹ := by
          cases weighted
          · simp only [Bool.false_eq_true, ite_false, norm_inv, Complex.norm_of_nonneg
              (hLog.le.trans (Real.log_le_log (by norm_num) hy2))]
            exact (inv_anti₀ hLog (Real.log_le_log (by norm_num) hy2)).trans (le_max_right _ _)
          · simpa only [ite_true, norm_one] using le_max_left (1 : ℝ) (Real.log 2)⁻¹
        dsimp only [b]
        rw [norm_mul, norm_mul, hPhase _ hy₀, mul_one]
        exact mul_le_mul (hw _) hl (norm_nonneg _) hB
      have hp : 0 ≤ B * max 1 (Real.log 2)⁻¹ := mul_nonneg hB (zero_le_one.trans (le_max_left _ _))
      refine (norm_setIntegral_le_of_norm_le_const ?_ hP).trans ?_
      · dsimp only [I]
        exact measure_Icc_lt_top
      · rw [mul_comm (B * _)]
        exact mul_le_mul_of_nonneg_right hVol hp
    · rw [norm_zero]
      have hM₀ : 0 ≤ M := hY₀.le.trans hYM
      positivity
  unfold centeredPrimeTwist
  exact (norm_sub_le _ _).trans (add_le_add hSum hInt)
/-- Choose a small strip displacement that absorbs conductor and height losses into X^ε. -/
private theorem primeTwist_scale_exponents {B ε : ℝ} (hε : 0 < ε) :
    let D := max B 0 + 1
    let δ := min (1 / 4) (ε / (4 * D))
    0 < δ ∧ δ ≤ 1 / 4 ∧
      ∀ (X Y T : ℝ) (q : ℕ), 2 ≤ X → 1 ≤ Y → Y ≤ X ^ B → |T| ≤ X ^ B → (q : ℝ) ≤ 2 * X →
        Y ^ ((1 / 2 : ℝ) + δ) * ((q : ℝ) * (|T| + 2)) ^ δ ≤
          (6 : ℝ) ^ δ * X ^ ε * Real.sqrt Y := by
  let D := max B 0 + 1
  let δ := min (1 / 4) (ε / (4 * D))
  have hD : 0 < D := by dsimp only [D]; positivity
  have hδ : 0 < δ := lt_min (by norm_num) (div_pos hε (by positivity))
  refine ⟨hδ, min_le_left _ _, ?_⟩
  intro X Y T q hX hY hYB hT hq
  have hX₁ : 1 ≤ X := (by norm_num : (1 : ℝ) ≤ 2).trans hX
  have hX₀ := zero_lt_one.trans_le hX₁
  have hY₀ := zero_lt_one.trans_le hY
  have hXpow := Real.rpow_le_rpow_of_exponent_le hX₁ (le_max_left B 0)
  have hYpow : Y ^ δ ≤ X ^ (max B 0 * δ) := by
    rw [Real.rpow_mul hX₀.le]
    exact Real.rpow_le_rpow hY₀.le (hYB.trans hXpow) hδ.le
  have hQ : (q : ℝ) * (|T| + 2) ≤ 6 * X ^ D := by
    have hOne := Real.one_le_rpow hX₁ (le_max_right B 0)
    have hT₁ : |T| + 2 ≤ 3 * X ^ max B 0 := by linarith only [hOne, hT.trans hXpow]
    calc
      _ ≤ (2 * X) * (3 * X ^ max B 0) :=
        mul_le_mul hq hT₁ (by positivity) (by positivity)
      _ = _ := by
        dsimp only [D]
        rw [Real.rpow_add hX₀, Real.rpow_one]
        ring
  have hQpow : ((q : ℝ) * (|T| + 2)) ^ δ ≤ (6 : ℝ) ^ δ * X ^ (D * δ) := by
    rw [Real.rpow_mul hX₀.le, ← Real.mul_rpow (by norm_num : 0 ≤ (6 : ℝ))
      (Real.rpow_nonneg hX₀.le D)]
    exact Real.rpow_le_rpow (by positivity) hQ hδ.le
  have hExp : max B 0 * δ + D * δ ≤ ε := by
    have hb : max B 0 ≤ D := by dsimp only [D]; linarith
    have hBudget := (le_div_iff₀ (by positivity : 0 < 4 * D)).mp (min_le_right (1 / 4 : ℝ) (ε / (4 * D)))
    nlinarith only [mul_le_mul_of_nonneg_right hb hδ.le, hBudget, hε]
  rw [Real.rpow_add hY₀, ← Real.sqrt_eq_rpow]
  calc
    _ ≤ (Real.sqrt Y * X ^ (max B 0 * δ)) * ((6 : ℝ) ^ δ * X ^ (D * δ)) :=
      mul_le_mul (mul_le_mul_of_nonneg_left hYpow (Real.sqrt_nonneg _)) hQpow (by positivity) (by positivity)
    _ = (6 : ℝ) ^ δ * X ^ (max B 0 * δ + D * δ) * Real.sqrt Y := by
      rw [Real.rpow_add hX₀]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_le hX₁ hExp) (by positivity)) (Real.sqrt_nonneg _)

/-- Under Dirichlet GRH, a compact smooth prime twist deviates from its principal integral by
the square root of its scale, with an arbitrarily small power of the ambient scale. -/
theorem centeredPrimeTwist_bound (hGRH : DirichletLZerosOnLine)
    (bounds : ℕ → ℝ) (B ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧
      ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (Y t : ℝ)
        (w : ℝ → ℂ) (logWeighted : Bool),
        (q : ℝ) ≤ 2 * x.X → 2 ≤ Y → Y ≤ x.X ^ B → |t| ≤ x.X ^ B →
        SmoothBoxWeight bounds w →
        ‖centeredPrimeTwist χ Y t w logWeighted‖ ≤ C * x.X ^ ε * Real.sqrt Y := by
  let D := max B 0 + 1
  let δ := min (1 / 4) (ε / (4 * D))
  obtain ⟨hδ, hδ₁, hScale⟩ := primeTwist_scale_exponents (B := B) hε
  have hδ' : δ < 1 := hδ₁.trans_lt (by norm_num)
  let A := smoothWeightProfileBound bounds
  obtain ⟨C₁, hC₁, hWeighted⟩ := compactProfile_primeTwist_bound hGRH A hδ hδ₁ hδ hδ'
  obtain ⟨C₂, hC₂, hUnweighted⟩ := compactProfile_primeTwist_bound hGRH (4 * A * 2) hδ hδ₁ hδ hδ'
  obtain ⟨C₃, hC₃, hPrimePower⟩ := centeredPrimeTwist_mangoldt_error
  let M := max 4 (Real.exp 2)
  let b := max 0 (bounds 0)
  let L := max 1 (Real.log 2)⁻¹
  let K := ((⌊2 * M⌋₊ : ℝ) + 1) * (b * max 1 (Real.log (2 * M))) + (2 * M) * (b * L)
  let P := max C₁ C₂
  let E := C₃ * (b * L)
  have hM₄ : 4 ≤ M := le_max_left _ _
  have hM₂ : Real.exp 2 ≤ M := le_max_right _ _
  have hb : 0 ≤ b := le_max_left _ _
  have hL : 1 ≤ L := le_max_left _ _
  have hL₀ : 0 ≤ L := zero_le_one.trans hL
  have hK : 0 ≤ K := by dsimp only [K]; positivity
  have hP : 0 < P := hC₁.trans_le (le_max_left _ _)
  have hE : 0 ≤ E := by dsimp only [E]; positivity
  refine ⟨1 + K + P * (6 : ℝ) ^ δ + E, by positivity, ?_⟩
  intro x q _ χ Y t w logWeighted hq hY hYB ht hw
  have hY₀ : 0 < Y := (by norm_num : (0 : ℝ) < 2).trans_le hY
  have hY₁ : 1 ≤ Y := (by norm_num : (1 : ℝ) ≤ 2).trans hY
  have hX : 1 ≤ x.X := (by norm_num : (1 : ℝ) ≤ 2).trans x.two_le
  have hεX := Real.one_le_rpow hX hε.le
  have hXε₀ : 0 ≤ x.X ^ ε := zero_le_one.trans hεX
  have h1 : 1 ≤ x.X ^ ε * Real.sqrt Y :=
    one_le_mul_of_one_le_of_one_le hεX (Real.one_le_sqrt.mpr hY₁)
  have hw₀ (u : ℝ) : ‖w u‖ ≤ b :=
    (by simpa only [iteratedDeriv_zero] using hw.2.2 0 u : ‖w u‖ ≤ bounds 0).trans
      (le_max_right _ _)
  by_cases hYM : Y ≤ M
  · calc
      _ ≤ K := centeredPrimeTwist_small χ hY hYM hb t hw₀ logWeighted
      _ = K * 1 := by ring
      _ ≤ (1 + K + P * (6 : ℝ) ^ δ + E) * (x.X ^ ε * Real.sqrt Y) :=
        mul_le_mul (by linarith only [hE, mul_nonneg hP.le (Real.rpow_nonneg (by norm_num : (0 : ℝ) ≤ 6) δ)])
          h1 zero_le_one (by positivity)
      _ = _ := by ring
  have hY₄ : 4 ≤ Y := hM₄.trans (le_of_not_ge hYM)
  have hYlog : 2 ≤ Real.log Y := Real.le_log_iff_exp_le hY₀ |>.mpr (hM₂.trans (le_of_not_ge hYM))
  let w' : ℝ → ℂ := if logWeighted then w else (fun u => w u * (Real.log (Y * u) : ℂ)⁻¹)
  let f : ℝ → ℂ := if logWeighted then smoothWeightProfile w else
    smoothWeightProfile w * reciprocalLogProfile Y
  have hEq : centeredPrimeTwist χ Y t w logWeighted = centeredPrimeTwist χ Y t w' true := by
    cases logWeighted
    · simpa only [w', Bool.false_eq_true, ite_false] using centeredPrimeTwist_unweighted_eq_log χ hY t w
    · rfl
  have hOut (u : ℝ) (hu : u ∉ Set.Icc (1 / 2 : ℝ) 2) : w' u = 0 := by
    cases logWeighted <;> simp [w', hw.2.1 u hu]
  have hNorm (u : ℝ) : ‖w' u‖ ≤ b * L := by
    by_cases hu : u ∈ Set.Icc (1 / 2 : ℝ) 2
    · cases logWeighted
      · have hyu : 2 ≤ Y * u := by
          calc
            _ = 4 * (1 / 2 : ℝ) := by ring
            _ ≤ _ := mul_le_mul hY₄ hu.1 (by norm_num) hY₀.le
        have hlog := Real.log_le_log (by norm_num : (0 : ℝ) < 2) hyu
        have hlog₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
        simp only [w', Bool.false_eq_true, ite_false, norm_mul, norm_inv,
          Complex.norm_of_nonneg (hlog₂.le.trans hlog)]
        exact mul_le_mul (hw₀ u) ((inv_anti₀ hlog₂ hlog).trans (le_max_right _ _))
          (inv_nonneg.mpr (hlog₂.le.trans hlog)) hb
      · simp only [w', ite_true]
        exact (hw₀ u).trans (by simpa only [mul_one] using mul_le_mul_of_nonneg_left hL hb)
    · rw [hOut u hu, norm_zero]
      positivity
  have hProfile (u : ℝ) (hu : 0 < u) : f (Real.log u) = w' u := by
    cases logWeighted
    · simp [f, w', smoothWeightProfile, reciprocalLogProfile, Real.exp_log hu,
        Real.log_mul hY₀.ne' hu.ne']
    · simp [f, w', smoothWeightProfile, Real.exp_log hu]
  have hBound : ‖centeredMangoldtTwist χ Y t w'‖ ≤
      P * (Y ^ ((1 / 2 : ℝ) + δ) * ((q : ℝ) * (|t| + 2)) ^ δ) := by
    rw [centeredMangoldtTwist_eq_profile χ hY₄ t hOut hProfile]
    have hYpow : 0 ≤ Y ^ ((1 / 2 : ℝ) + δ) := Real.rpow_nonneg hY₀.le _
    have hQpow : 0 ≤ ((q : ℝ) * (|t| + 2)) ^ δ := by positivity
    cases logWeighted
    · have h := hUnweighted (smoothWeightProfile_divLog_compact hw hYlog) hY₁ q χ t
      refine h.trans ?_
      rw [← mul_assoc]
      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (le_max_right C₁ C₂) hYpow) hQpow
    · have h := hWeighted (smoothWeightProfile_compact hw) hY₁ q χ t
      refine h.trans ?_
      rw [← mul_assoc]
      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (le_max_left C₁ C₂) hYpow) hQpow
  have hPM := hPrimePower q χ Y t (b * L) w' hY (mul_nonneg hb hL₀) hNorm
  apply (le_of_eq (congrArg norm hEq)).trans
  calc
    _ ≤ ‖centeredPrimeTwist χ Y t w' true - centeredMangoldtTwist χ Y t w'‖ +
        ‖centeredMangoldtTwist χ Y t w'‖ := by
      conv_lhs => rw [← sub_add_cancel (centeredPrimeTwist χ Y t w' true) (centeredMangoldtTwist χ Y t w')]
      exact norm_add_le _ _
    _ ≤ E * Real.sqrt Y + P * ((6 : ℝ) ^ δ * x.X ^ ε * Real.sqrt Y) :=
      add_le_add hPM (hBound.trans (mul_le_mul_of_nonneg_left (hScale x.X Y t q x.two_le hY₁ hYB ht hq) hP.le))
    _ ≤ (E + P * (6 : ℝ) ^ δ) * x.X ^ ε * Real.sqrt Y := by
      have hE' : E * Real.sqrt Y ≤ E * (x.X ^ ε * Real.sqrt Y) := by
        apply mul_le_mul_of_nonneg_left _ hE
        simpa only [one_mul] using mul_le_mul_of_nonneg_right hεX (Real.sqrt_nonneg _)
      calc
        _ ≤ E * (x.X ^ ε * Real.sqrt Y) + P * ((6 : ℝ) ^ δ * x.X ^ ε * Real.sqrt Y) :=
          add_le_add hE' le_rfl
        _ = _ := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (by linarith only [hK]) hXε₀) (Real.sqrt_nonneg _)

end PrimeTwist
/-- The oscillatory Mellin transform of a dyadic weight with an additive phase. -/
def mellinKernel (ψ : ℝ → ℂ) (v t : ℝ) : ℂ :=
  ∫ y in Set.Ioi (0 : ℝ),
    ψ y * e (v * y) * (y : ℂ) ^ (-(t : ℂ) * Complex.I) / (y : ℂ)
/-- A smooth box weight is identically zero near any point outside [1/2,2]. -/
private theorem smoothBox_zeroNear {bounds : ℕ → ℝ} {w : ℝ → ℂ}
    (hw : SmoothBoxWeight bounds w) {y : ℝ} (hy : y ∉ Set.Icc (1 / 2 : ℝ) 2) :
    w =ᶠ[nhds y] (0 : ℝ → ℂ) := by
  filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hy] with x hx
  exact hw.2.1 x hx
/-- Leibniz sum of derivative bounds for a product of two smooth weights. -/
private def smoothBoxProductBounds (bounds factors : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ range (n + 1), (n.choose i : ℝ) * max 0 (bounds i) * max 0 (factors (n - i))
/-- Multiplying a smooth box weight by a smooth factor gives the Leibniz derivative bounds. -/
private theorem smoothBox_mul {bounds factors : ℕ → ℝ} {w f : ℝ → ℂ}
    (hw : SmoothBoxWeight bounds w)
    (hf : ∀ y ∈ Set.Icc (1 / 2 : ℝ) 2, ContDiffAt ℝ ((⊤ : ENat) : WithTop ENat) f y)
    (hfBound : ∀ j y, y ∈ Set.Icc (1 / 2 : ℝ) 2 → ‖iteratedDeriv j f y‖ ≤ factors j) :
    SmoothBoxWeight (smoothBoxProductBounds bounds factors) (w * f) := by
  have hout (y : ℝ) (hy : y ∉ Set.Icc (1 / 2 : ℝ) 2) :
      w * f =ᶠ[nhds y] (0 : ℝ → ℂ) := by
    filter_upwards [smoothBox_zeroNear hw hy] with x hx
    simp [Pi.mul_apply, hx]
  refine ⟨contDiff_iff_contDiffAt.mpr ?_, ?_, ?_⟩
  · intro y
    by_cases hy : y ∈ Set.Icc (1 / 2 : ℝ) 2
    · exact hw.1.contDiffAt.mul (hf y hy)
    · exact contDiff_const.contDiffAt.congr_of_eventuallyEq (hout y hy)
  · intro y hy
    simp [Pi.mul_apply, hw.2.1 y hy]
  · intro n y
    by_cases hy : y ∈ Set.Icc (1 / 2 : ℝ) 2
    · rw [iteratedDeriv_mul (hw.1.contDiffAt.of_le (by simp)) ((hf y hy).of_le (by simp))]
      refine (norm_sum_le _ _).trans ?_
      apply Finset.sum_le_sum
      intro i hi
      simp only [norm_mul, Complex.norm_natCast]
      exact mul_le_mul
        (mul_le_mul_of_nonneg_left ((hw.2.2 i y).trans (le_max_right _ _)) (Nat.cast_nonneg _))
        ((hfBound _ y hy).trans (le_max_right _ _)) (norm_nonneg _) (by positivity)
    · rw [(hout y hy).iteratedDeriv_eq n, iteratedDeriv_const_zero, norm_zero]
      exact Finset.sum_nonneg fun _ _ => by positivity
/-- The derivative of a smooth box weight is again a box weight with shifted bounds. -/
private theorem smoothBox_deriv {bounds : ℕ → ℝ} {w : ℝ → ℂ}
    (hw : SmoothBoxWeight bounds w) :
    SmoothBoxWeight (fun n => bounds (n + 1)) (deriv w) := by
  refine ⟨ContDiff.deriv' (by simpa using hw.1), ?_, ?_⟩
  · intro y hy
    rw [← iteratedDeriv_one]
    simp [(smoothBox_zeroNear hw hy).iteratedDeriv_eq 1]
  · intro n y
    simpa only [← iteratedDeriv_succ'] using hw.2.2 (n + 1) y
/-- Linear denominator 1 − by arising from differentiation of the Mellin phase. -/
private def mellinDen (b y : ℝ) : ℝ := -b * y + 1
/-- The linear phase denominator stays at least one half on the integration interval. -/
private theorem mellinDen_lower {b y : ℝ} (hb : |b| ≤ 1 / 8) (hy : y ∈ Set.Icc (1 / 4 : ℝ) 3) :
    (1 / 2 : ℝ) ≤ mellinDen b y := by
  have hy₀ : 0 ≤ y := (by norm_num : (0 : ℝ) ≤ 1 / 4).trans hy.1
  have h := mul_le_mul hb hy.2 hy₀ (by norm_num : (0 : ℝ) ≤ 1 / 8)
  have hm : b * y ≤ |b| * y := mul_le_mul_of_nonneg_right (le_abs_self b) hy₀
  dsimp only [mellinDen]
  rw [neg_mul]
  linarith only [h, hm]
/-- Factorial bounds used for derivatives of the reciprocal linear denominator. -/
private def mellinReciprocalBounds (n : ℕ) : ℝ := (n.factorial : ℝ) * 2 ^ (n + 1)
/-- Bound the iterated derivatives of the reciprocal Mellin denominator on the support interval. -/
private theorem mellinReciprocal_iteratedDeriv_bound {b y : ℝ} (hb : |b| ≤ 1 / 8)
    (hy : y ∈ Set.Icc (1 / 2 : ℝ) 2) (n : ℕ) :
    ‖iteratedDeriv n (fun x : ℝ => (((mellinDen b x)⁻¹ : ℝ) : ℂ)) y‖ ≤
      mellinReciprocalBounds n := by
  have hlow := mellinDen_lower hb
    (show y ∈ Set.Icc (1 / 4 : ℝ) 3 from ⟨(by norm_num : (1 / 4 : ℝ) ≤ 1 / 2).trans hy.1,
      hy.2.trans (by norm_num)⟩)
  have hpos : 0 < mellinDen b y := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hlow
  have hcf : ContDiffAt ℝ n (fun x : ℝ => (mellinDen b x)⁻¹) y :=
    (by unfold mellinDen; fun_prop : ContDiffAt ℝ n (mellinDen b) y).inv hpos.ne'
  rw [mellin_iteratedDeriv_ofReal hcf, Complex.norm_real, Real.norm_eq_abs,
    iteratedDeriv_eq_iterate]
  change |deriv^[n] (fun x : ℝ => (-b * x + 1)⁻¹) y| ≤ _
  rw [iter_deriv_inv_linear]
  change |(-1 : ℝ) ^ n * (n.factorial : ℝ) * (-b) ^ n *
    mellinDen b y ^ (-1 - (n : ℤ))| ≤ _
  rw [show -1 - (n : ℤ) = -((n + 1 : ℕ) : ℤ) by push_cast; ring,
    zpow_neg, zpow_natCast, ← inv_pow]
  simp only [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_nonneg (Nat.cast_nonneg n.factorial : (0 : ℝ) ≤ n.factorial), abs_of_pos (inv_pos.mpr hpos)]
  have hpow : |b| ^ n ≤ 1 := by
    simpa only [one_pow] using pow_le_pow_left₀ (abs_nonneg b) (hb.trans (by norm_num : (1 / 8 : ℝ) ≤ 1)) n
  have hinv : (mellinDen b y)⁻¹ ≤ 2 := by
    simpa using (inv_le_inv₀ hpos (by norm_num : (0 : ℝ) < 1 / 2)).mpr hlow
  calc
    _ ≤ (n.factorial : ℝ) * 1 * (2 : ℝ) ^ (n + 1) :=
      mul_le_mul (mul_le_mul_of_nonneg_left hpow (Nat.cast_nonneg _))
        (pow_le_pow_left₀ (inv_nonneg.mpr hpos.le) hinv _) (by positivity) (by positivity)
    _ = _ := by simp [mellinReciprocalBounds]
/-- Derivative bounds propagated through one Mellin integration-by-parts step. -/
private def mellinWeightBounds (bounds : ℕ → ℝ) (n : ℕ) : ℝ :=
  smoothBoxProductBounds (fun j => smoothBoxProductBounds bounds mellinReciprocalBounds (j + 1))
    (fun _ => 2) n
/-- Transform a dyadic weight by one integration by parts against the Mellin phase. -/
private def mellinWeightStep (ψ : ℝ → ℂ) (b : ℝ) (y : ℝ) : ℂ :=
  deriv (ψ * fun x : ℝ => (((mellinDen b x)⁻¹ : ℝ) : ℂ)) y * (y : ℂ)
/-- Multiplication by the reciprocal phase denominator preserves smoothness and explicit derivative bounds. -/
private theorem mellinReciprocal_mul_isSmooth {bounds : ℕ → ℝ} {ψ : ℝ → ℂ} {b : ℝ}
    (hψ : SmoothBoxWeight bounds ψ) (hb : |b| ≤ 1 / 8) :
    SmoothBoxWeight (smoothBoxProductBounds bounds mellinReciprocalBounds)
      (ψ * fun x : ℝ => (((mellinDen b x)⁻¹ : ℝ) : ℂ)) := by
  have hInv (y : ℝ) (hy : y ∈ Set.Icc (1 / 2 : ℝ) 2) :
      ContDiffAt ℝ ((⊤ : ENat) : WithTop ENat) (fun x : ℝ => (((mellinDen b x)⁻¹ : ℝ) : ℂ)) y := by
    have hpos : 0 < mellinDen b y :=
      (by norm_num : (0 : ℝ) < 1 / 2).trans_le (mellinDen_lower hb
        ⟨(by norm_num : (1 / 4 : ℝ) ≤ 1 / 2).trans hy.1, hy.2.trans (by norm_num)⟩)
    have hd : ContDiffAt ℝ ((⊤ : ENat) : WithTop ENat) (mellinDen b) y := by
      unfold mellinDen
      fun_prop
    exact Complex.ofRealCLM.contDiff.contDiffAt.comp y (hd.inv hpos.ne')
  exact smoothBox_mul hψ hInv (fun n y hy => mellinReciprocal_iteratedDeriv_bound hb hy n)
/-- One integration-by-parts step sends a smooth box weight to another with the propagated bounds. -/
private theorem mellinWeightStep_isSmooth {bounds : ℕ → ℝ} {ψ : ℝ → ℂ} {b : ℝ}
    (hψ : SmoothBoxWeight bounds ψ) (hb : |b| ≤ 1 / 8) :
    SmoothBoxWeight (mellinWeightBounds bounds) (mellinWeightStep ψ b) := by
  have hdiv := mellinReciprocal_mul_isSmooth hψ hb
  have hIdBound (j : ℕ) (y : ℝ) (hy : y ∈ Set.Icc (1 / 2 : ℝ) 2) :
      ‖iteratedDeriv j (fun x : ℝ => (x : ℂ)) y‖ ≤ 2 := by
    change ‖iteratedDeriv j (fun x : ℝ => ((id x : ℝ) : ℂ)) y‖ ≤ 2
    rw [mellin_iteratedDeriv_ofReal contDiff_id.contDiffAt, iteratedDeriv_id]
    split_ifs
    · rw [Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonneg ((by norm_num : (0 : ℝ) ≤ 1 / 2).trans hy.1)]
      exact hy.2
    · norm_num
    · norm_num
  exact smoothBox_mul (smoothBox_deriv hdiv) (fun _ _ => Complex.ofRealCLM.contDiff.contDiffAt) hIdBound

/-- The combined additive and logarithmic phase of the oscillatory Mellin integral. -/
private def mellinPhase (v t y : ℝ) : ℂ :=
  Complex.exp (((2 * Real.pi * v * y - t * Real.log y : ℝ) : ℂ) * Complex.I)
/-- The oscillatory Mellin phase has unit absolute value. -/
@[simp] private theorem norm_mellinPhase (v t y : ℝ) : ‖mellinPhase v t y‖ = 1 := by
  simp [mellinPhase, Complex.norm_exp, Complex.mul_re]
/-- Localize the Mellin integral of a box weight to the interval [1/4,3]. -/
private theorem mellinKernel_eq_interval {bounds : ℕ → ℝ} {ψ : ℝ → ℂ}
    (hψ : SmoothBoxWeight bounds ψ) (v t : ℝ) :
    mellinKernel ψ v t = ∫ y in (1 / 4 : ℝ)..3, ψ y * mellinPhase v t y / (y : ℂ) := by
  unfold mellinKernel
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero (s := Set.Ioi (0 : ℝ))
    (fun y hy => by
      have hyJ : y ∉ Set.Icc (1 / 2 : ℝ) 2 := fun hy' =>
        hy ((by norm_num : (0 : ℝ) < 1 / 2).trans_le hy'.1)
      simp [hψ.2.1 y hyJ]),
    intervalIntegral.integral_of_le (by norm_num : (1 / 4 : ℝ) ≤ 3),
    ← integral_Icc_eq_integral_Ioc,
    ← setIntegral_eq_integral_of_forall_compl_eq_zero (s := Set.Icc (1 / 4 : ℝ) 3)
      (fun y hy => by
        have hyJ : y ∉ Set.Icc (1 / 2 : ℝ) 2 := fun hy' =>
          hy ⟨(by norm_num : (1 / 4 : ℝ) ≤ 1 / 2).trans hy'.1, hy'.2.trans (by norm_num)⟩
        simp [hψ.2.1 y hyJ])]
  apply setIntegral_congr_fun measurableSet_Icc
  intro y hy
  have hy₀ : 0 < y := (by norm_num : (0 : ℝ) < 1 / 4).trans_le hy.1
  have hyC : (y : ℂ) ≠ 0 := by exact_mod_cast hy₀.ne'
  have heq : e (v * y) * (y : ℂ) ^ (-(t : ℂ) * Complex.I) = mellinPhase v t y := by
    rw [e, Complex.cpow_def_of_ne_zero hyC, ← Complex.ofReal_log hy₀.le, ← Complex.exp_add]
    unfold mellinPhase
    congr 1
    push_cast
    ring
  change ψ y * e (v * y) * (y : ℂ) ^ (-(t : ℂ) * Complex.I) / (y : ℂ) = _
  rw [mul_assoc, heq]
/-- Differentiate the Mellin phase and exhibit the linear phase denominator. -/
private theorem hasDerivAt_mellinPhase {b v t y : ℝ} (hb : 2 * Real.pi * v = t * b) (hy : 0 < y) :
    HasDerivAt (mellinPhase v t)
      (mellinPhase v t y * (-(t : ℂ) * Complex.I) * (mellinDen b y : ℂ) / (y : ℂ)) y := by
  have h : HasDerivAt (fun x : ℝ => 2 * Real.pi * v * x - t * Real.log x)
      (2 * Real.pi * v - t * y⁻¹) y := by
    simpa only [mul_one, Pi.sub_apply, id_eq] using ((hasDerivAt_id y).const_mul (2 * Real.pi * v)).fun_sub
      ((Real.hasDerivAt_log hy.ne').const_mul t)
  refine (h.ofReal_comp.mul_const Complex.I).cexp.congr_deriv ?_
  change mellinPhase v t y * (((2 * Real.pi * v - t * y⁻¹ : ℝ) : ℂ) * Complex.I) = _
  rw [hb]
  unfold mellinDen
  push_cast
  have hyC : (y : ℂ) ≠ 0 := by exact_mod_cast hy.ne'
  field_simp [hyC]
  ring
/-- One integration by parts gains the inverse spectral frequency and transforms the weight. -/
private theorem mellinKernel_step {bounds : ℕ → ℝ} {ψ : ℝ → ℂ} {b v t : ℝ}
    (hψ : SmoothBoxWeight bounds ψ) (hb : |b| ≤ 1 / 8)
    (hbt : 2 * Real.pi * v = t * b) (ht : t ≠ 0) :
    mellinKernel ψ v t = ((t : ℂ) * Complex.I)⁻¹ * mellinKernel (mellinWeightStep ψ b) v t := by
  let r : ℂ := (t : ℂ) * Complex.I
  let J := Set.Icc (1 / 4 : ℝ) 3
  let U := ψ * fun x : ℝ => (((mellinDen b x)⁻¹ : ℝ) : ℂ)
  let E := mellinPhase v t
  let V (y : ℝ) := E y * (-r) * (mellinDen b y : ℂ) / (y : ℂ)
  have hR : r ≠ 0 := mul_ne_zero (by exact_mod_cast ht) Complex.I_ne_zero
  have hy₀ (y : ℝ) (hy : y ∈ J) : 0 < y := (by norm_num : (0 : ℝ) < 1 / 4).trans_le hy.1
  have hU : ContDiff ℝ ((⊤ : ENat) : WithTop ENat) U :=
    (mellinReciprocal_mul_isSmooth hψ hb).1
  have hU' : Continuous (deriv U) := (hU.of_le (show (1 : WithTop ENat) ≤ ((⊤ : ENat) : WithTop ENat) by simp)).continuous_deriv le_rfl
  have hE' (y : ℝ) (hy : y ∈ J) : HasDerivAt E (V y) y := by
    convert hasDerivAt_mellinPhase hbt (hy₀ y hy) using 1
    · simp [V, E, r]
  have hE : ContinuousOn E J := fun y hy => (hE' y hy).continuousAt.continuousWithinAt
  have hV : ContinuousOn V J := by
    change ContinuousOn (fun y : ℝ => E y * (-r) * (mellinDen b y : ℂ) / (y : ℂ)) J
    apply ((hE.mul continuousOn_const).mul (by unfold mellinDen; fun_prop)).div (by fun_prop)
    intro y hy
    exact_mod_cast (hy₀ y hy).ne'
  have hab : (1 / 4 : ℝ) ≤ 3 := by norm_num
  have hJ : Set.uIcc (1 / 4 : ℝ) 3 = J := Set.uIcc_of_le hab
  have hJo : Set.Ioo (min (1 / 4 : ℝ) 3) (max (1 / 4 : ℝ) 3) ⊆ J := by
    simp only [min_eq_left hab, max_eq_right hab, J]
    exact Set.Ioo_subset_Icc_self
  have H := intervalIntegral.integral_mul_deriv_eq_deriv_mul_of_hasDerivAt
    (a := (1 / 4 : ℝ)) (b := 3)
    (u := U) (v := E) (u' := deriv U) (v' := V)
    hU.continuous.continuousOn (hJ.symm ▸ hE)
    (fun y _ => (hU.differentiable (by simp) y).hasDerivAt)
    (fun y hy => hE' y (hJo hy)) (hU'.intervalIntegrable _ _) (hJ.symm ▸ hV).intervalIntegrable
  have hleft : (∫ y in (1 / 4 : ℝ)..3, U y * V y) = (-r) * mellinKernel ψ v t := by
    rw [mellinKernel_eq_interval hψ, ← intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_congr
    intro y hy
    have hd := mellinDen_lower hb (hJ ▸ hy : y ∈ J)
    have hn : ((mellinDen b y : ℝ) : ℂ) ≠ 0 := by
      exact_mod_cast (ne_of_gt ((by norm_num : (0 : ℝ) < 1 / 2).trans_le hd))
    dsimp only [U, V, E, Pi.mul_apply]
    rw [Complex.ofReal_inv]
    field_simp [hn]
  have hright : (∫ y in (1 / 4 : ℝ)..3, deriv U y * E y) =
      mellinKernel (mellinWeightStep ψ b) v t := by
    rw [mellinKernel_eq_interval (mellinWeightStep_isSmooth hψ hb)]
    apply intervalIntegral.integral_congr
    intro y hy
    have hn : (y : ℂ) ≠ 0 := by exact_mod_cast (hy₀ y (hJ ▸ hy)).ne'
    change deriv U y * E y = (deriv U y * (y : ℂ)) * E y / (y : ℂ)
    field_simp [hn]
  have h₁ : U (1 / 4) = 0 := by
    have h := hψ.2.1 (1 / 4) (by norm_num : (1 / 4 : ℝ) ∉ Set.Icc (1 / 2 : ℝ) 2)
    change ψ (1 / 4) * _ = 0
    rw [h, zero_mul]
  have h₃ : U 3 = 0 := by
    have h := hψ.2.1 3 (by norm_num : (3 : ℝ) ∉ Set.Icc (1 / 2 : ℝ) 2)
    simp [U, h]
  rw [hleft, hright, h₁, h₃, zero_mul, zero_mul, sub_self, zero_sub, neg_mul, neg_inj] at H
  rw [← H, ← mul_assoc, inv_mul_cancel₀ hR, one_mul]

/-- Repeated integration by parts using the phase derivative and the smooth weight on its support. -/
theorem mellinKernel_nonstationary (bounds : ℕ → ℝ) (A : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (ψ : ℝ → ℂ) (v t : ℝ), SmoothBoxWeight bounds ψ →
      16 * Real.pi * (1 + |v|) ≤ |t| →
      ‖mellinKernel ψ v t‖ ≤ C / (1 + |t|) ^ A := by
  induction A generalizing bounds with
  | zero =>
    let B := max 1 (bounds 0)
    have hB : 0 < B := zero_lt_one.trans_le (le_max_left _ _)
    refine ⟨11 * B, by positivity, ?_⟩
    intro ψ v t hψ _
    rw [pow_zero, div_one, mellinKernel_eq_interval hψ]
    have hb (y : ℝ) (hy : y ∈ Set.uIoc (1 / 4 : ℝ) 3) :
        ‖ψ y * mellinPhase v t y / (y : ℂ)‖ ≤ 4 * B := by
      rw [Set.uIoc_of_le (by norm_num : (1 / 4 : ℝ) ≤ 3)] at hy
      have hy₀ : 0 < y := (by norm_num : (0 : ℝ) < 1 / 4).trans hy.1
      have hψ₀ : ‖ψ y‖ ≤ B := (by simpa using hψ.2.2 0 y : ‖ψ y‖ ≤ bounds 0).trans (le_max_right _ _)
      rw [norm_div, norm_mul, norm_mellinPhase, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hy₀]
      calc
        _ ≤ B / (1 / 4 : ℝ) := div_le_div₀ hB.le hψ₀ (by norm_num) hy.1.le
        _ = _ := by ring
    refine (intervalIntegral.norm_integral_le_of_norm_le_const hb).trans_eq ?_
    rw [abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 3 - 1 / 4)]
    ring
  | succ A ih =>
    obtain ⟨C, hC, hBound⟩ := ih (mellinWeightBounds bounds)
    refine ⟨2 * C, by positivity, ?_⟩
    intro ψ v t hψ ht
    have hp := mul_nonneg Real.pi_pos.le (abs_nonneg v)
    have ht₁ : 1 ≤ |t| := by nlinarith only [Real.pi_gt_three, ht, hp]
    have ht₀ : 0 < |t| := zero_lt_one.trans_le ht₁
    have htne : t ≠ 0 := abs_pos.mp ht₀
    let b := 2 * Real.pi * v / t
    have hbt : 2 * Real.pi * v = t * b := by dsimp [b]; field_simp [htne]
    have hb : |b| ≤ 1 / 8 := by
      dsimp only [b]
      rw [abs_div, abs_mul (2 * Real.pi) v, abs_of_nonneg (by positivity : 0 ≤ 2 * Real.pi), div_le_iff₀ ht₀]
      nlinarith only [ht, Real.pi_pos]
    have hstep := hBound (mellinWeightStep ψ b) v t (mellinWeightStep_isSmooth hψ hb) ht
    rw [mellinKernel_step hψ hb hbt htne, norm_mul, norm_inv, norm_mul, Complex.norm_I, mul_one,
      Complex.norm_real, Real.norm_eq_abs]
    calc
      _ ≤ (2 / (1 + |t|)) * (C / (1 + |t|) ^ A) := by
        refine mul_le_mul ?_ hstep (norm_nonneg _) (by positivity)
        rw [inv_eq_one_div, div_le_div_iff₀ ht₀ (by positivity)]
        linarith only [ht₁]
      _ = _ := by rw [div_mul_div_comm, ← pow_succ']
/-- Integrate the oscillatory Mellin kernel against a spectral weight over [−T,T]. -/
def integratedMellinKernel (ψ F : ℝ → ℂ) (T v : ℝ) : ℂ :=
  ∫ t in Set.Icc (-T) T, F t * mellinKernel ψ v t

/-- Apply Plancherel in the Mellin variable after taking logarithms, then in the additive variable. -/
theorem integratedMellin_twoPlancherel_integrable (bounds : ℕ → ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (ψ F : ℝ → ℂ) (B T : ℝ), SmoothBoxWeight bounds ψ →
      Measurable F → 0 ≤ B → 0 < T → (∀ t ∈ Set.Icc (-T) T, ‖F t‖ ≤ B) →
      Integrable (fun v : ℝ => ‖integratedMellinKernel ψ F T v‖ ^ (2 : ℕ)) ∧
      (∀ v : ℝ, ‖integratedMellinKernel ψ F T v‖ ^ 2 ≤ C * B ^ 2 * T) ∧
      (∫ v : ℝ, ‖integratedMellinKernel ψ F T v‖ ^ 2) ≤ C * B ^ 2 * T := by
  let W := max 1 (bounds 0)
  have hW : 0 < W := zero_lt_one.trans_le (le_max_left _ _)
  refine ⟨16 * Real.pi * W ^ 2, by positivity, ?_⟩
  intro ψ F B T hψ hF hB hT hbound
  let I := Set.Icc (-T) T
  let J := Set.Icc (1 / 2 : ℝ) 2
  let U := I.indicator F
  let V (y : ℝ) := ψ y / (y : ℂ)
  let G (y : ℝ) := 𝓕 U (Real.log y / (2 * Real.pi))
  let A := J.indicator (fun y => V y * G y)
  have hψ₀ (y : ℝ) : ‖ψ y‖ ≤ W := by
    exact (by simpa using hψ.2.2 0 y : ‖ψ y‖ ≤ bounds 0).trans (le_max_right _ _)
  have hf₁ : IntegrableOn F I :=
    IntegrableOn.of_bound (measure_Icc_lt_top) hF.aestronglyMeasurable B
      ((ae_restrict_mem measurableSet_Icc).mono hbound)
  have hU₁ : Integrable U := hf₁.integrable_indicator measurableSet_Icc
  have hU₂ : MemLp U 2 := by
    apply (memLp_indicator_const 2 (s := I) measurableSet_Icc.nullMeasurableSet B
      (Or.inr (by simp [I, Real.volume_Icc]))).mono' (hF.indicator measurableSet_Icc).aestronglyMeasurable
    refine Filter.Eventually.of_forall fun t => ?_
    change ‖I.indicator F t‖ ≤ I.indicator (fun _ => B) t
    by_cases ht : t ∈ I
    · simpa only [Set.indicator_of_mem ht] using hbound t ht
    · simp only [Set.indicator_of_notMem ht, norm_zero, le_refl]
  obtain ⟨hFU₂, hFUEnergy⟩ := realFourier_memLp_and_energy hU₁ hU₂
  have hΥ : (∫ t, ‖U t‖ ^ 2) ≤ 2 * B ^ 2 * T := by
    rw [← setIntegral_eq_integral_of_forall_compl_eq_zero (s := I)
      (fun t ht => by simp only [U, Set.indicator_of_notMem ht, norm_zero, zero_pow two_ne_zero])]
    have hle (t : ℝ) (ht : t ∈ I) : ‖U t‖ ^ 2 ≤ B ^ 2 := by
      change ‖I.indicator F t‖ ^ 2 ≤ B ^ 2
      rw [Set.indicator_of_mem ht]
      exact pow_le_pow_left₀ (norm_nonneg _) (hbound t ht) 2
    refine (setIntegral_mono_on (hU₂.integrable_norm_pow two_ne_zero).integrableOn
      (integrableOn_const (by simp [Real.volume_Icc])) measurableSet_Icc hle).trans_eq ?_
    rw [setIntegral_const, smul_eq_mul, measureReal_def, Real.volume_Icc,
      ENNReal.toReal_ofReal (by linarith : 0 ≤ T - -T)]
    ring
  have hV : ContinuousOn V J := by
    refine hψ.1.continuous.continuousOn.div (by fun_prop) ?_
    intro y hy
    exact_mod_cast (show y ≠ 0 by have := hy.1; linarith)
  have hV₁ : IntegrableOn V J := hV.integrableOn_Icc
  have hFU : Continuous (𝓕 U) :=
    VectorFourier.fourierIntegral_continuous Real.continuous_fourierChar
      (innerSL ℝ).continuous₂ hU₁
  have hG : ContinuousOn G J := by
    intro y hy
    have hy₀ : 0 < y := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hy.1
    exact (hFU.continuousAt.comp ((Real.continuousAt_log hy₀.ne').div_const _)).continuousWithinAt
  have hA₀ : ContinuousOn (fun y => V y * G y) J := hV.mul hG
  have hA₁ : Integrable A := hA₀.integrableOn_Icc.integrable_indicator measurableSet_Icc
  have hA₂ : MemLp A 2 := by
    obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn hA₀
    apply (memLp_indicator_const 2 (s := J) measurableSet_Icc.nullMeasurableSet M
      (Or.inr (by simp [J, Real.volume_Icc]))).mono' hA₁.aestronglyMeasurable
    exact Filter.Eventually.of_forall fun y => by
      by_cases hy : y ∈ J
      · simpa only [A, Set.indicator_of_mem hy] using hM y hy
      · simp only [A, Set.indicator_of_notMem hy, norm_zero, le_refl]
  have hAoutside (y : ℝ) (hy : y ∉ J) : A y = 0 := Set.indicator_of_notMem hy _
  let phase (t y : ℝ) := Complex.exp (-(Real.log y * t : ℝ) * Complex.I)
  have hphase (t y : ℝ) : ‖phase t y‖ = 1 := by
    simp [phase, Complex.norm_exp, Complex.mul_re, Complex.mul_im]
  have he (v : ℝ) : ‖e v‖ = 1 := by
    simp [e, Complex.norm_exp, Complex.mul_re, Complex.mul_im]
  have hGint (y : ℝ) : G y = ∫ t in I, F t * phase t y := by
    change 𝓕 U (Real.log y / (2 * Real.pi)) = _
    rw [Real.fourier_eq', ← integral_indicator measurableSet_Icc]
    apply integral_congr_ae
    refine Filter.Eventually.of_forall fun t => ?_
    have harg : Complex.exp ((↑(-2 * Real.pi * ⟪t, Real.log y / (2 * Real.pi)⟫_ℝ)) * Complex.I)
        = phase t y := by
      unfold phase
      congr 2
      simp only [RCLike.inner_apply', RCLike.conj_to_real]
      push_cast
      field_simp
    change Complex.exp ((↑(-2 * Real.pi * ⟪t, Real.log y / (2 * Real.pi)⟫_ℝ)) * Complex.I)
      • U t = I.indicator (fun t => F t * phase t y) t
    rw [harg, smul_eq_mul]
    change phase t y * I.indicator F t = I.indicator (fun t => F t * phase t y) t
    by_cases ht : t ∈ I
    · simp only [Set.indicator_of_mem ht, mul_comm]
    · simp only [Set.indicator_of_notMem ht, mul_zero]
  have herm (v : ℝ) : integratedMellinKernel ψ F T v = 𝓕 A (-v) := by
    let K (t y : ℝ) := ((F t * V y) * phase t y) * e (v * y)
    have hK : Integrable (Function.uncurry K) ((volume.restrict I).prod (volume.restrict J)) := by
      apply (hf₁.mul_prod hV₁).norm.mono'
      · have hmV : Measurable V := hψ.1.continuous.measurable.div (by fun_prop)
        have hmPhase : Measurable (fun p : ℝ × ℝ => phase p.1 p.2) := by
          unfold phase
          have hm : Measurable (fun p : ℝ × ℝ => Real.log p.2) :=
            Real.measurable_log.comp measurable_snd
          fun_prop
        have hmE : Measurable (fun p : ℝ × ℝ => e (v * p.2)) := by unfold e; fun_prop
        exact (((hF.comp measurable_fst).mul (hmV.comp measurable_snd)).mul hmPhase |>.mul hmE).aestronglyMeasurable
      · exact Filter.Eventually.of_forall fun p => by
          change ‖F p.1 * V p.2 * phase p.1 p.2 * e (v * p.2)‖ ≤ ‖F p.1 * V p.2‖
          simp only [norm_mul, hphase, he, mul_one, le_refl]
    have hmellin (t : ℝ) : mellinKernel ψ v t = ∫ y in J, (V y * phase t y) * e (v * y) := by
      unfold mellinKernel
      rw [setIntegral_eq_integral_of_forall_compl_eq_zero (s := Set.Ioi (0 : ℝ))
        (fun y hy => by
          have hyJ : y ∉ J := fun h => hy (lt_of_lt_of_le (by norm_num) h.1)
          simp [hψ.2.1 y hyJ]),
        ← setIntegral_eq_integral_of_forall_compl_eq_zero (s := J)
          (fun y hy => by simp [hψ.2.1 y hy])]
      apply setIntegral_congr_fun measurableSet_Icc
      intro y hy
      have hy₀ : 0 < y := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hy.1
      have hyC : (y : ℂ) ≠ 0 := by exact_mod_cast hy₀.ne'
      have hpow : (y : ℂ) ^ (-(t : ℂ) * Complex.I) = phase t y := by
        rw [Complex.cpow_def_of_ne_zero hyC, ← Complex.ofReal_log hy₀.le]
        unfold phase
        congr 1
        push_cast
        ring
      change ψ y * e (v * y) * (y : ℂ) ^ (-(t : ℂ) * Complex.I) / (y : ℂ) =
        V y * phase t y * e (v * y)
      rw [hpow]
      dsimp only [V]
      ring
    calc
      integratedMellinKernel ψ F T v = ∫ t in I, ∫ y in J, K t y := by
        apply integral_congr_ae
        refine Filter.Eventually.of_forall fun t => ?_
        change F t * mellinKernel ψ v t = ∫ y in J, K t y
        rw [hmellin, ← integral_const_mul]
        apply integral_congr_ae
        exact Filter.Eventually.of_forall fun y => by dsimp [K]; ring
      _ = ∫ y in J, ∫ t in I, K t y := integral_integral_swap hK
      _ = ∫ y in J, (V y * G y) * e (v * y) := by
        apply integral_congr_ae
        refine Filter.Eventually.of_forall fun y => ?_
        change (∫ t in I, K t y) = (V y * G y) * e (v * y)
        rw [hGint, ← integral_const_mul, ← integral_mul_const]
        apply integral_congr_ae
        exact Filter.Eventually.of_forall fun t => by dsimp [K]; ring
      _ = 𝓕 A (-v) := by
        rw [Real.fourier_eq', ← integral_indicator measurableSet_Icc]
        apply integral_congr_ae
        refine Filter.Eventually.of_forall fun y => ?_
        by_cases hy : y ∈ J
        · dsimp only [A]
          rw [Set.indicator_of_mem hy, Set.indicator_of_mem hy, smul_eq_mul, mul_comm]
          have h : Complex.exp ((↑(-2 * Real.pi * ⟪y, -v⟫_ℝ)) * Complex.I) = e (v * y) := by
            unfold e
            congr 1
            simp only [RCLike.inner_apply', RCLike.conj_to_real]
            push_cast
            ring
          rw [h]
        · change J.indicator (fun y => V y * G y * e (v * y)) y =
            Complex.exp ((↑(-2 * Real.pi * ⟪y, -v⟫_ℝ)) * Complex.I) • A y
          simp only [A, Set.indicator_of_notMem hy, smul_zero]
  let R (t : ℝ) := ‖𝓕 U (t / (2 * Real.pi))‖ ^ 2
  have hp : 0 < 2 * Real.pi := by positivity
  have hR : Integrable R := by
    simp only [R, div_eq_mul_inv]
    exact (integrable_comp_mul_right_iff (fun t => ‖𝓕 U t‖ ^ (2 : ℕ)) (inv_ne_zero hp.ne')).2
      (hFU₂.integrable_norm_pow two_ne_zero)
  have hG₂ : IntegrableOn (fun y : ℝ => y⁻¹ * ‖G y‖ ^ 2) (Set.Ioi 0) :=
    (integrableOn_comp_log_Ioi_zero R).mpr hR
  have henergy : (∫ y, ‖A y‖ ^ 2) ≤ 8 * Real.pi * W ^ 2 * B ^ 2 * T := by
    have hpt (y : ℝ) (hy : y ∈ Set.Ioi (0 : ℝ)) :
        ‖A y‖ ^ 2 ≤ (2 * W ^ 2) * (y⁻¹ * ‖G y‖ ^ 2) := by
      by_cases hyJ : y ∈ J
      · have hy' : 0 < y := hy
        dsimp only [A, V]
        rw [Set.indicator_of_mem hyJ, norm_mul, norm_div, Complex.norm_real, Real.norm_eq_abs,
          abs_of_pos hy', mul_pow, div_pow]
        have hInv : (y ^ 2)⁻¹ ≤ 2 * y⁻¹ := by
          field_simp
          nlinarith [hyJ.1]
        have hψW := pow_le_pow_left₀ (norm_nonneg _) (hψ₀ y) 2
        rw [div_eq_mul_inv]
        calc
          _ ≤ (W ^ 2 * (2 * y⁻¹)) * ‖G y‖ ^ 2 := by gcongr
          _ = _ := by ring
      · have hy' : 0 < y := hy
        simp only [hAoutside y hyJ, norm_zero, zero_pow two_ne_zero]
        positivity
    have hOutside (y : ℝ) (hy : y ∉ Set.Ioi (0 : ℝ)) : ‖A y‖ ^ 2 = 0 := by
      rw [hAoutside y (fun h => hy ((by norm_num : (0 : ℝ) < 1 / 2).trans_le h.1))]
      simp
    rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hOutside]
    calc
      _ ≤ ∫ y in Set.Ioi (0 : ℝ), (2 * W ^ 2) * (y⁻¹ * ‖G y‖ ^ 2) :=
        setIntegral_mono_on (hA₂.integrable_norm_pow two_ne_zero).integrableOn
          (hG₂.const_mul _) measurableSet_Ioi hpt
      _ = (2 * W ^ 2) * (∫ t, R t) := by
        rw [integral_const_mul]
        exact congrArg ((2 * W ^ 2) * ·) (integral_comp_log_Ioi_zero R)
      _ = (2 * W ^ 2) * ((2 * Real.pi) * ∫ t, ‖U t‖ ^ 2) := by
        have h := Measure.integral_comp_div (fun t => ‖𝓕 U t‖ ^ (2 : ℕ)) (2 * Real.pi)
        change (∫ t, R t) = _ at h
        rw [h, abs_of_pos hp, smul_eq_mul, hFUEnergy]
      _ ≤ (2 * W ^ 2) * ((2 * Real.pi) * (2 * B ^ 2 * T)) := by gcongr
      _ = _ := by ring
  have hVolume : (volume : Measure ℝ).real J = 3 / 2 := by
    norm_num [measureReal_def, J, Real.volume_Icc, ENNReal.toReal_ofReal]
  have hpoint (v : ℝ) : ‖𝓕 A (-v)‖ ^ 2 ≤ (3 / 2) * ∫ y, ‖A y‖ ^ 2 := by
    have hnorm : ‖𝓕 A (-v)‖ ≤ ∫ y in J, ‖A y‖ := by
      refine (Real.norm_fourier_le_integral_norm A (-v)).trans_eq ?_
      exact (setIntegral_eq_integral_of_forall_compl_eq_zero (fun y hy => by simp [hAoutside y hy])).symm
    let ν := (volume : Measure ℝ).restrict J
    have : IsFiniteMeasure ν := ⟨by simp [ν, J, Real.volume_Icc]⟩
    have hHolder : (2 : ℝ).HolderConjugate 2 := by
      apply Real.holderConjugate_iff.mpr
      norm_num
    have hLp : MemLp A (ENNReal.ofReal (2 : ℝ)) ν := by
      norm_num
      exact hA₂.restrict J
    have h := integral_mul_norm_le_Lp_mul_Lq (f := A) (g := fun _ => (1 : ℂ))
      hHolder hLp (memLp_const (1 : ℂ))
    have hspecial : (∫ y in J, ‖A y‖) ≤
        Real.sqrt (∫ y in J, ‖A y‖ ^ 2) * Real.sqrt (3 / 2) := by
      rw [show (3 / 2 : ℝ) = ∫ _ : ℝ in J, (1 : ℝ) by
        rw [setIntegral_const, smul_eq_mul, hVolume, mul_one]]
      simpa only [ν, norm_one, mul_one, Real.rpow_two, Real.sqrt_eq_rpow, one_pow] using h
    have hsq := pow_le_pow_left₀ (norm_nonneg _) (hnorm.trans hspecial) 2
    rw [mul_pow, Real.sq_sqrt (integral_nonneg (fun _ => sq_nonneg _)), Real.sq_sqrt (by norm_num),
      setIntegral_eq_integral_of_forall_compl_eq_zero (fun y hy => by simp [hAoutside y hy]), mul_comm] at hsq
    exact hsq
  obtain ⟨hFourier, hFourierEnergy⟩ := realFourier_memLp_and_energy hA₁ hA₂
  refine ⟨?_, ?_, ?_⟩
  · simp_rw [herm]
    have hNeg := (integrable_comp_mul_right_iff (fun v => ‖𝓕 A v‖ ^ (2 : ℕ))
      (by norm_num : (-1 : ℝ) ≠ 0)).mpr (hFourier.integrable_norm_pow two_ne_zero)
    simpa only [mul_neg, mul_one] using hNeg
  · intro v
    rw [herm]
    refine (hpoint v).trans ((mul_le_mul_of_nonneg_left henergy (by norm_num)).trans ?_)
    nlinarith [show 0 ≤ Real.pi * W ^ 2 * B ^ 2 * T by positivity]
  · simp_rw [herm]
    have hneg := Measure.integral_comp_mul_right (fun v => ‖𝓕 A v‖ ^ (2 : ℕ)) (-1)
    norm_num at hneg
    rw [hneg, hFourierEnergy]
    calc
      _ ≤ 8 * Real.pi * W ^ 2 * B ^ 2 * T := henergy
      _ ≤ _ := by nlinarith [show 0 ≤ Real.pi * W ^ 2 * B ^ 2 * T by positivity]
/-- Bound both the pointwise squared norm and the integrated mean square of the truncated Mellin transform. -/
theorem integratedMellin_twoPlancherel (bounds : ℕ → ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (ψ F : ℝ → ℂ) (B T : ℝ), SmoothBoxWeight bounds ψ →
      Measurable F → 0 ≤ B → 0 < T → (∀ t ∈ Set.Icc (-T) T, ‖F t‖ ≤ B) →
      (∀ v : ℝ, ‖integratedMellinKernel ψ F T v‖ ^ 2 ≤ C * B ^ 2 * T) ∧
      (∫ v : ℝ, ‖integratedMellinKernel ψ F T v‖ ^ 2) ≤ C * B ^ 2 * T := by
  obtain ⟨C, hC, h⟩ := integratedMellin_twoPlancherel_integrable bounds
  exact ⟨C, hC, fun ψ F B T hψ hF hB hT hBound => (h ψ F B T hψ hF hB hT hBound).2⟩
/-- The Gauss sum of a character over reduced residue representatives. -/
def characterGauss {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) : ℂ :=
  ∑ a ∈ reducedNumerators q, χ (a : ZMod q) * e ((a : ℝ) / q)
/-- The squared Gauss norms sum over all characters to the square of the totient. -/
theorem characterGauss_squareSum (q : ℕ) [NeZero q] :
    (∑ χ : DirichletCharacter ℂ q, ‖characterGauss χ‖ ^ 2) = (q.totient : ℝ) ^ 2 := by
  classical
  let A := reducedNumerators q
  let w (a : ℕ) := e ((a : ℝ) / q)
  have hu (b : ℕ) (hb : b ∈ A) : IsUnit (b : ZMod q) :=
    (ZMod.isUnit_iff_coprime b q).2 (Finset.mem_filter.mp hb).2
  have hconj (b : ℕ) (hb : b ∈ A) (χ : DirichletCharacter ℂ q) :
      star (χ (b : ZMod q)) = χ ((b : ZMod q)⁻¹) := by
    rw [MulChar.star_apply', MulChar.inv_apply]
    congr 1
    apply (hu b hb).mul_right_cancel
    rw [Ring.inverse_mul_cancel _ (hu b hb)]
    exact ((ZMod.inv_mul_eq_one_of_isUnit (hu b hb) _).2 rfl).symm
  have hcast (a b : ℕ) (ha : a ∈ A) (hb : b ∈ A) :
      ((a : ZMod q) = (b : ZMod q)) ↔ a = b := by
    have hal := Finset.mem_range.mp (Finset.mem_filter.mp ha).1
    have hbl := Finset.mem_range.mp (Finset.mem_filter.mp hb).1
    rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt hal, Nat.mod_eq_of_lt hbl]
  have hw (a : ℕ) : ‖w a‖ = 1 := by
    unfold w e
    rw [Complex.norm_exp]
    simp [Complex.mul_re, Complex.mul_im]
  apply Complex.ofReal_injective
  push_cast
  calc
    (∑ χ : DirichletCharacter ℂ q, (‖characterGauss χ‖ : ℂ) ^ 2) =
        ∑ χ : DirichletCharacter ℂ q, ∑ b ∈ A, ∑ a ∈ A,
          (w a * star (w b)) * (χ ((b : ZMod q)⁻¹) * χ (a : ZMod q)) := by
      apply Finset.sum_congr rfl
      intro χ _
      rw [← Complex.mul_conj', characterGauss]
      change (∑ a ∈ A, χ (a : ZMod q) * w a) * star (∑ b ∈ A, χ (b : ZMod q) * w b) = _
      rw [star_sum, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro b hb
      rw [Finset.sum_mul, star_mul', hconj b hb]
      exact Finset.sum_congr rfl (fun a _ => by ring)
    _ = ∑ b ∈ A, ∑ a ∈ A, (w a * star (w b)) * (if b = a then (q.totient : ℂ) else 0) := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro b hb
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro a ha
      rw [← Finset.mul_sum, DirichletCharacter.sum_char_inv_mul_char_eq ℂ (hu b hb)]
      simp only [hcast b a hb ha]
    _ = (q.totient : ℂ) ^ 2 := by
      have hdiag (b : ℕ) (hb : b ∈ A) :
          (∑ a ∈ A, w a * star (w b) * (if b = a then (q.totient : ℂ) else 0)) = q.totient := by
        rw [Finset.sum_eq_single_of_mem b hb]
        · rw [ite_eq_left (rfl : b = b)]
          change w b * (starRingEnd ℂ) (w b) * (q.totient : ℂ) = _
          rw [Complex.mul_conj', hw]
          norm_num
        · intro a _ hab
          simp [hab.symm]
      rw [Finset.sum_congr rfl hdiag, Finset.sum_const, nsmul_eq_mul]
      rw [show A.card = q.totient from reducedNumerators_card q, pow_two]
/-- The additive exponential sends a sum of real arguments to a product. -/
private theorem e_add_real (u v : ℝ) : e (u + v) = e u * e v := by
  unfold e
  rw [Complex.ofReal_add, mul_add, Complex.exp_add]
/-- The additive exponential is one at every natural number. -/
private theorem e_nat (n : ℕ) : e (n : ℝ) = 1 := by
  unfold e
  rw [Complex.ofReal_natCast, mul_comm _ (n : ℂ), Complex.exp_nat_mul,
    Complex.exp_two_pi_mul_I, one_pow]
/-- Reducing an integer numerator modulo q preserves its additive exponential with denominator q. -/
private theorem e_mod_div {q : ℕ} [NeZero q] (m : ℕ) :
    e ((m % q : ℕ) / (q : ℝ)) = e ((m : ℝ) / q) := by
  have hq : (q : ℝ) ≠ 0 := by exact_mod_cast NeZero.ne q
  have hcast : (m % q : ℕ) + (q : ℝ) * (m / q : ℕ) = m := by exact_mod_cast Nat.mod_add_div m q
  have hdiv : (m : ℝ) / q = (m % q : ℕ) / (q : ℝ) + (m / q : ℕ) := by
    field_simp [hq]
    linarith only [hcast]
  rw [hdiv, e_add_real, e_nat, mul_one]

/-- Invert the multiplicative character transform at a product of residue classes. -/
theorem characterGauss_inversion (q : ℕ) [NeZero q] (a n : ℕ) (ha : a.Coprime q) :
    (∑ χ : DirichletCharacter ℂ q,
      characterGauss χ * (χ⁻¹) (a : ZMod q) * (χ⁻¹) (n : ZMod q)) =
      if n.Coprime q then (q.totient : ℂ) * e ((a : ℝ) * n / q) else 0 := by
  classical
  by_cases hn : n.Coprime q
  · rw [ite_eq_left hn]
    let z : ZMod q := ((a * n : ℕ) : ZMod q)
    have hz : IsUnit z := (ZMod.isUnit_iff_coprime _ _).mpr (ha.mul_left hn)
    have hval : z.val ∈ reducedNumerators q := by
      refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr z.val_lt, ?_⟩
      apply (ZMod.isUnit_iff_coprime _ _).mp
      simpa only [ZMod.natCast_zmod_val] using hz
    have hsum (χ : DirichletCharacter ℂ q) :
        characterGauss χ * (χ⁻¹) (a : ZMod q) * (χ⁻¹) (n : ZMod q) =
          ∑ b ∈ reducedNumerators q, e ((b : ℝ) / q) * (χ z⁻¹ * χ (b : ZMod q)) := by
      rw [mul_assoc, ← map_mul, ← Nat.cast_mul]
      change characterGauss χ * (χ⁻¹) z = _
      rw [characterGauss, Finset.sum_mul, MulChar.inv_apply]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [show Ring.inverse z = z⁻¹ by
        apply hz.mul_right_cancel
        rw [Ring.inverse_mul_cancel _ hz]
        exact ((ZMod.inv_mul_eq_one_of_isUnit hz _).2 rfl).symm]
      ring
    rw [show e ((a : ℝ) * n / q) = e ((z.val : ℝ) / q) by
      rw [show z.val = (a * n) % q by exact ZMod.val_natCast q _,
        e_mod_div (q := q) (a * n), Nat.cast_mul]]
    simp_rw [hsum]
    rw [Finset.sum_comm]
    have hInner (b : ℕ) :
        (∑ χ : DirichletCharacter ℂ q, e ((b : ℝ) / q) * (χ z⁻¹ * χ (b : ZMod q))) =
          e ((b : ℝ) / q) * (if z = (b : ZMod q) then (q.totient : ℂ) else 0) := by
      rw [← Finset.mul_sum, DirichletCharacter.sum_char_inv_mul_char_eq ℂ hz]
    simp_rw [hInner]
    rw [Finset.sum_eq_single_of_mem _ hval]
    · simp only [ZMod.natCast_zmod_val, ite_true]
      exact mul_comm _ _
    · intro b hb hne
      have hbq := Finset.mem_range.mp (Finset.mem_filter.mp hb).1
      have hne' : z ≠ (b : ZMod q) := by
        intro he
        apply hne
        simpa only [ZMod.val_natCast, Nat.mod_eq_of_lt hbq] using (congrArg ZMod.val he).symm
      rw [ite_eq_right hne', mul_zero]
  · rw [ite_eq_right hn]
    refine Finset.sum_eq_zero fun χ _ => ?_
    rw [(χ⁻¹).map_nonunit (fun h => hn ((ZMod.isUnit_iff_coprime n q).mp h)), mul_zero]
/-- Sum a character over reduced numerators by extending it by zero to all residue classes. -/
private theorem sum_reducedNumerators_character {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) :
    (∑ a ∈ reducedNumerators q, χ (a : ZMod q)) = ∑ a : ZMod q, χ a := by
  classical
  calc
    _ = ∑ a ∈ range q, χ (a : ZMod q) := by
      rw [reducedNumerators, Finset.sum_filter]
      refine Finset.sum_congr rfl fun a _ => ?_
      split_ifs with h
      · rfl
      · exact (χ.map_nonunit (fun h' => h ((ZMod.isUnit_iff_coprime a q).mp h'))).symm
    _ = _ := by
      refine Finset.sum_bij' (fun a _ => (a : ZMod q)) (fun a _ => a.val)
        (fun _ _ => Finset.mem_univ _) (fun a _ => Finset.mem_range.mpr a.val_lt) ?_ ?_ ?_
      · intro a ha
        rw [ZMod.val_natCast, Nat.mod_eq_of_lt (Finset.mem_range.mp ha)]
      · exact fun a _ => ZMod.natCast_zmod_val a
      · exact fun _ _ => rfl
/-- Character orthogonality on reduced numerators gives the totient on the diagonal. -/
private theorem sum_reducedNumerators_characters_orthogonal {q : ℕ} [NeZero q]
    (χ ψ : DirichletCharacter ℂ q) :
    (∑ a ∈ reducedNumerators q, (χ⁻¹) (a : ZMod q) * ψ (a : ZMod q)) =
      if χ = ψ then (q.totient : ℂ) else 0 := by
  classical
  simp_rw [← MulChar.mul_apply, sum_reducedNumerators_character]
  split_ifs with h
  · rw [h, inv_mul_cancel, MulChar.sum_one_eq_card_units, ZMod.card_units_eq_totient]
  · exact MulChar.sum_eq_zero_of_ne_one fun he => h (inv_mul_eq_one.mp he)

/-- Multiplicative Parseval with the actual reduced representatives used by the arc bounds. -/
theorem reducedNumerators_character_squareSum (q : ℕ) [NeZero q]
    (C : DirichletCharacter ℂ q → ℂ) :
    (∑ a ∈ reducedNumerators q, ‖∑ χ : DirichletCharacter ℂ q, C χ * (χ⁻¹) (a : ZMod q)‖ ^ 2) =
      (q.totient : ℝ) * ∑ χ : DirichletCharacter ℂ q, ‖C χ‖ ^ 2 := by
  classical
  let A := reducedNumerators q
  apply Complex.ofReal_injective
  push_cast
  calc
    _ = ∑ a ∈ A, ∑ χ : DirichletCharacter ℂ q, ∑ ψ : DirichletCharacter ℂ q,
      (C χ * star (C ψ)) * ((χ⁻¹) (a : ZMod q) * ψ (a : ZMod q)) := by
        apply Finset.sum_congr rfl
        intro a _
        rw [← Complex.mul_conj']
        change (∑ χ, C χ * (χ⁻¹) (a : ZMod q)) *
          star (∑ χ, C χ * (χ⁻¹) (a : ZMod q)) = _
        rw [star_sum, Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro χ _
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro ψ _
        rw [star_mul', MulChar.star_apply', inv_inv]
        ring
    _ = ∑ χ : DirichletCharacter ℂ q, ∑ ψ : DirichletCharacter ℂ q,
      (C χ * star (C ψ)) * (if χ = ψ then (q.totient : ℂ) else 0) := by
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro χ _
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro ψ _
        rw [← Finset.mul_sum, sum_reducedNumerators_characters_orthogonal]
    _ = _ := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro χ _
        rw [Finset.sum_eq_single_of_mem χ (Finset.mem_univ _)]
        · rw [ite_eq_left rfl]
          change C χ * (starRingEnd ℂ) (C χ) * (q.totient : ℂ) = _
          rw [Complex.mul_conj']
          ring
        · intro ψ _ hψ
          rw [ite_eq_right (Ne.symm hψ), mul_zero]
/-- Product of the gcd entries from the coordinates preceding i. -/
def gcdPrefix (g : FourTuple) (i : Fin 4) : ℕ :=
  ∏ j ∈ (Finset.univ : Finset (Fin 4)).filter (fun j => j < i), g j
/-- Divisor patterns recording successive prime-coordinate gcds with a modulus. -/
def gcdLayers (r : ℕ) : Finset FourTuple := by
  classical
  exact (Fintype.piFinset (fun _ : Fin 4 => r.divisors)).filter (fun g =>
    ∀ i : Fin 4, (g i = 1 ∨ (g i).Prime) ∧ gcdPrefix g i * g i ∣ r)
/-- Weighted atomic prime-coordinate measure with a fixed gcd layer. -/
def discretePrimeCoordinate (x : Scale) (s : Savings) (r : ℕ) (g : FourTuple) (i : Fin 4) :
    Measure ℝ :=
  ∑ p ∈ (Finset.Icc 2 ⌊x.L1 s⌋₊).filter
      (fun p => p.Prime ∧ p.gcd (r / gcdPrefix g i) = g i),
    ENNReal.ofReal (primeWeight x s p) • Measure.dirac (p : ℝ)
/-- Continuous prime-coordinate measure with density given by the smooth weight divided by log. -/
def continuousPrimeCoordinate (x : Scale) (s : Savings) : Measure ℝ :=
  volume.withDensity (fun y => ENNReal.ofReal (primeWeight x s y / Real.log y))
/-- For a selected coordinate the measure is continuous when the gcd is one and zero otherwise. Every unselected coordinate retains its atomic prime measure. -/
def mixedPrimeCoordinate (x : Scale) (s : Savings) (r : ℕ) (g : FourTuple)
    (J : Finset (Fin 4)) (i : Fin 4) : Measure ℝ :=
  if i ∈ J then
    if g i = 1 then continuousPrimeCoordinate x s else 0
  else discretePrimeCoordinate x s r g i
/-- The smooth continuous prime-coordinate measure has finite total mass. -/
private theorem finite_continuousPrimeCoordinate (x : Scale) (s : Savings) :
    IsFiniteMeasure (continuousPrimeCoordinate x s) := by
  have hℓ : 0 < s.lowerPrimeExponent := by
    unfold Savings.lowerPrimeExponent
    linarith [s.delta_lt, s.sigma_gap]
  have hL : 1 < x.L0 s := Real.one_lt_rpow (by linarith [x.two_le]) hℓ
  have hlog := Real.log_pos hL
  let I := Set.Icc (x.L0 s) (x.L1 s)
  let g := I.indicator (fun _ => ENNReal.ofReal (Real.log (x.L0 s))⁻¹)
  refine ⟨?_⟩
  rw [continuousPrimeCoordinate, withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ]
  calc
    _ ≤ ∫⁻ y : ℝ, g y := lintegral_mono (fun y => by
      by_cases hy : y ∈ I
      · rw [show g y = _ from Set.indicator_of_mem hy _]
        apply ENNReal.ofReal_le_ofReal
        have hlogy := Real.log_le_log (zero_lt_one.trans hL) hy.1
        exact (div_le_div_of_nonneg_right (primeWeight_le_one _ _ _) (hlog.le.trans hlogy)).trans
          (by rw [← one_div]; exact div_le_div_of_nonneg_left zero_le_one hlog hlogy)
      · rw [show g y = 0 from Set.indicator_of_notMem hy _,
          show primeWeight x s y = 0 from not_ne_iff.mp (fun h => hy (primeWeight_mem_support x s h)),
          zero_div, ENNReal.ofReal_zero])
    _ < ⊤ := by
      dsimp only [g]
      rw [lintegral_indicator_const measurableSet_Icc]
      exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top (by simp [Real.volume_Icc])
/-- Each mixed coordinate measure in the quartic reference has finite mass. -/
private theorem finite_mixedPrimeCoordinate (x : Scale) (s : Savings) (r : ℕ) (g : FourTuple)
    (J : Finset (Fin 4)) (i : Fin 4) : IsFiniteMeasure (mixedPrimeCoordinate x s r g J i) := by
  unfold mixedPrimeCoordinate
  split_ifs
  · exact finite_continuousPrimeCoordinate x s
  · infer_instance
  · unfold discretePrimeCoordinate
    let hFinite (p : ℕ) : IsFiniteMeasure (ENNReal.ofReal (primeWeight x s p) • Measure.dirac (p : ℝ)) :=
      (Measure.dirac (p : ℝ)).smul_finite ENNReal.ofReal_ne_top
    infer_instance

/-- The mixed principal reference. The nonempty subsets are the continuous coordinates. -/
def quarticReference (x : Scale) (s : Savings) (r : ℕ) (β : ℝ) : ℂ :=
  -(1 / 4 : ℂ) * ∑ g ∈ gcdLayers r,
    gaussPrincipal (r / tupleProduct g) *
      ∑ J ∈ (Finset.univ : Finset (Fin 4)).powerset.erase ∅,
        (-1 : ℂ) ^ (J.card + 1) *
          ∫ p : Fin 4 → ℝ,
            (let n := ∏ i, p i
             (Real.log n * x.damping n : ℝ) * e (β * n))
              ∂(Measure.pi (mixedPrimeCoordinate x s r g J))
/-- The quartic rational-arc reference is measurable in the real offset. -/
theorem measurable_quarticReference (x : Scale) (s : Savings) (r : ℕ) :
    Measurable (quarticReference x s r) := by
  unfold quarticReference
  apply Measurable.const_mul
  apply Finset.measurable_sum
  intro g _
  apply Measurable.const_mul
  apply Finset.measurable_sum
  intro J _
  apply Measurable.const_mul
  let hFinite (i : Fin 4) := finite_mixedPrimeCoordinate x s r g J i
  let n (z : ℝ × (Fin 4 → ℝ)) := ∏ i, z.2 i
  have hn : Measurable n := Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).comp measurable_snd)
  have hd : Continuous (x.damping) := by unfold Scale.damping; fun_prop
  have he : Continuous e := by unfold e; fun_prop
  have h := (Complex.measurable_ofReal.comp ((Real.measurable_log.comp hn).mul (hd.measurable.comp hn))).mul
    (he.measurable.comp (measurable_fst.mul hn))
  exact (h.stronglyMeasurable.integral_prod_right' (ν := Measure.pi (mixedPrimeCoordinate x s r g J))).measurable

/-- The density after all four prime measures are replaced by continuous measures.
The logarithm on the fourth coordinate cancels its logarithmic denominator. -/
def quarticDensity (x : Scale) (s : Savings) (t : ℝ) : ℝ := by
  classical
  exact if 0 < t then
    x.damping t *
      ∫ u in Set.Icc (x.L0 s) (x.L1 s), ∫ v in Set.Icc (x.L0 s) (x.L1 s),
        ∫ w in Set.Icc (x.L0 s) (x.L1 s),
          primeWeight x s (t / (u * v * w)) *
            (primeWeight x s u / (u * Real.log u)) *
            (primeWeight x s v / (v * Real.log v)) *
            (primeWeight x s w / (w * Real.log w))
  else 0
/-- Additive Fourier transform of the real quartic density. -/
def densityTransform (x : Scale) (s : Savings) (β : ℝ) : ℂ :=
  ∫ t : ℝ, (quarticDensity x s t : ℂ) * e (β * t)
/-- Self-convolution of the real quartic density. -/
def densityConvolution (x : Scale) (s : Savings) (t : ℝ) : ℝ :=
  ∫ u : ℝ, quarticDensity x s u * quarticDensity x s (t - u)

/-- These are the three inequalities of (A1), with one constant for every numerator and band. -/
def ArcBounds (x : Scale) (f : Circle → ℂ) (ref : ℕ → ℝ → ℂ) (ε C : ℝ) : Prop :=
  ∀ (q : ℕ) (H : ℝ), 1 ≤ q → (q : ℝ) ≤ 2 * x.X → 1 ≤ H →
    (∀ β ∈ arcBand x H, ‖ref q β‖ ≤ C * x.X ^ (1 + ε) / ((q : ℝ) * H)) ∧
    (∀ a ∈ reducedNumerators q, ∀ β ∈ arcBand x H,
      ‖arcError f ref q a β‖ ^ 2 ≤ C * x.X ^ (1 + ε) * q * H) ∧
    (∑ a ∈ reducedNumerators q, ∫ β in arcBand x H, ‖arcError f ref q a β‖ ^ 2) ≤
      C * x.X ^ ε * q * H
/-- Extract the bound for the local reference from the rational-arc estimates. -/
theorem ArcBounds.reference_le {x : Scale} {f : Circle → ℂ} {ref : ℕ → ℝ → ℂ}
    {ε C : ℝ} (h : ArcBounds x f ref ε C) {q : ℕ} {β : ℝ}
    (hq : 1 ≤ q) (hqX : (q : ℝ) ≤ 2 * x.X) (hβ : |β| ≤ 1) :
    ‖ref q β‖ ≤ C * x.X ^ (1 + ε) / ((q : ℝ) * (1 + x.X * |β|)) := by
  let H := 1 + x.X * |β|
  have hH : 1 ≤ H := le_add_of_nonneg_right (mul_nonneg (by linarith [x.two_le]) (abs_nonneg β))
  exact (h q H hq hqX hH).1 β ⟨hβ, le_rfl, by linarith⟩
/-- Cover [1,T] by consecutive dyadic height bands. -/
theorem dyadic_cover (T : ℝ) (hT : 1 ≤ T) :
    ∃ k : ℕ, (2 : ℝ) ^ k ≤ T ∧ ∀ t ∈ Set.Icc 1 T,
      ∃ j ∈ Finset.range (k + 1), (2 : ℝ) ^ j ≤ t ∧ t < 2 * (2 : ℝ) ^ j := by
  have hunbounded (B : ℝ) : ∃ k : ℕ, B < (2 : ℝ) ^ (k + 1) := by
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt B (by norm_num : (1 : ℝ) < 2)
    exact ⟨n, hn.trans_le (pow_le_pow_right₀ (by norm_num) (Nat.le_succ _))⟩
  have hlower (t : ℝ) (ht : 1 ≤ t) : (2 : ℝ) ^ (Nat.find (hunbounded t)) ≤ t := by
    cases hk : Nat.find (hunbounded t) with
    | zero => simpa using ht
    | succ j =>
        exact le_of_not_gt (Nat.find_min (hunbounded t) (by rw [hk]; exact Nat.lt_succ_self _))
  refine ⟨Nat.find (hunbounded T), hlower T hT, ?_⟩
  intro t ht
  let j := Nat.find (hunbounded t)
  have hu : t < (2 : ℝ) ^ (j + 1) := Nat.find_spec (hunbounded t)
  refine ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.find_min' (hunbounded t) ?_)), hlower t ht.1, ?_⟩
  · exact ht.2.trans_lt (Nat.find_spec (hunbounded T))
  · simpa only [pow_succ'] using hu
/-- A finite sum of dyadic scales is at most twice its largest scale. -/
private theorem sum_dyadic_le (k : ℕ) :
    (∑ j ∈ Finset.range (k + 1), (2 : ℝ) ^ j) ≤ 2 * (2 : ℝ) ^ k := by
  induction k with
  | zero => norm_num
  | succ k ih =>
      rw [Finset.sum_range_succ, pow_succ]
      linarith
/-- Bound the arc-error square integral summed over the reduced numerators at one denominator. -/
theorem arcError_squareIntegral (x : Scale) (f : Circle → ℂ) (ref : ℕ → ℝ → ℂ) (ε C : ℝ)
    (hC : 0 < C) (hf : Measurable f) (href : ∀ q, Measurable (ref q)) (h : ArcBounds x f ref ε C)
    (q : ℕ) (hq : 1 ≤ q) (hqX : (q : ℝ) ≤ 2 * x.X) (Δ : ℝ) (hΔ : 0 ≤ Δ) (hΔ₁ : Δ ≤ 1) :
    (∑ a ∈ reducedNumerators q, ∫ β in Set.Icc (-Δ) Δ, ‖arcError f ref q a β‖ ^ 2) ≤
      2 * C * x.X ^ ε * q * (1 + x.X * Δ) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  obtain ⟨k, hk, hcover⟩ := dyadic_cover (1 + x.X * Δ) (by linarith [mul_nonneg hX.le hΔ])
  let S := Finset.range (k + 1)
  let B (j : ℕ) := arcBand x ((2 : ℝ) ^ j)
  let I := Set.Icc (-Δ) Δ
  let U := ⋃ j ∈ S, B j
  have hcover' : I ⊆ U := by
    intro β hβ
    have hb := abs_le.mpr hβ
    obtain ⟨j, hj, hlo, hhi⟩ := hcover (1 + x.X * |β|)
      ⟨by linarith [mul_nonneg hX.le (abs_nonneg β)], by gcongr⟩
    exact Set.mem_iUnion.mpr ⟨j, Set.mem_iUnion.mpr ⟨hj, ⟨hb.trans hΔ₁, hlo, hhi⟩⟩⟩
  have hmeas (j : ℕ) : MeasurableSet (B j) := measurableSet_arcBand x _
  have hsep {i j : ℕ} (hij : i < j) : Disjoint (B i) (B j) := by
    refine Set.disjoint_left.mpr (fun β hi hj => ?_)
    have hi' : 1 + x.X * |β| < (2 : ℝ) ^ (i + 1) := by
      rw [pow_succ']; exact hi.2.2
    exact (not_lt_of_ge ((pow_le_pow_right₀ (by norm_num) (Nat.succ_le_of_lt hij)).trans hj.2.1)) hi'
  have hpair : Set.Pairwise (↑S) (fun i j => Disjoint (B i) (B j)) := by
    intro i _ j _ hij
    rcases lt_or_gt_of_ne hij with hlt | hlt
    · exact hsep hlt
    · exact (hsep hlt).symm
  let E (a : ℕ) (β : ℝ) := ‖arcError f ref q a β‖ ^ 2
  have hint (a : ℕ) (ha : a ∈ reducedNumerators q) (j : ℕ) : IntegrableOn (E a) (B j) := by
    have hfin : volume (B j) ≠ ⊤ :=
      ne_top_of_le_ne_top (by simp [Real.volume_Icc] : volume (Set.Icc (-1 : ℝ) 1) ≠ ⊤)
        (measure_mono (fun β hβ => abs_le.mp hβ.1))
    have hpoint : Measurable (arcPoint q a) :=
      (continuous_const.add (AddCircle.continuous_mk' (1 : ℝ))).measurable
    have hE : Measurable (E a) := ((hf.comp hpoint).sub (href q)).norm.pow_const 2
    refine (integrableOn_const (C := C * x.X ^ (1 + ε) * q * (2 : ℝ) ^ j) hfin).mono'
      hE.aestronglyMeasurable ?_
    refine (ae_restrict_mem (hmeas j)).mono (fun β hβ => ?_)
    rw [Real.norm_of_nonneg (sq_nonneg _)]
    exact (h q ((2 : ℝ) ^ j) hq hqX (one_le_pow₀ (by norm_num))).2.1 a ha β hβ
  have htotal (a : ℕ) (ha : a ∈ reducedNumerators q) :
      (∫ β in I, E a β) ≤ ∑ j ∈ S, ∫ β in B j, E a β := by
    have hU : IntegrableOn (E a) U := integrableOn_finset_iUnion.mpr (fun j _ => hint a ha j)
    calc
      _ ≤ ∫ β in U, E a β := setIntegral_mono_set hU (Filter.Eventually.of_forall (fun _ => sq_nonneg _))
        (Filter.Eventually.of_forall (fun β hβ => hcover' (show β ∈ I from hβ)))
      _ = _ := integral_biUnion_finset S (fun j _ => hmeas j) hpair (fun j _ => hint a ha j)
  calc
    _ ≤ ∑ a ∈ reducedNumerators q, ∑ j ∈ S, ∫ β in B j, E a β := Finset.sum_le_sum htotal
    _ = ∑ j ∈ S, ∑ a ∈ reducedNumerators q, ∫ β in B j, E a β := Finset.sum_comm
    _ ≤ ∑ j ∈ S, C * x.X ^ ε * (q : ℝ) * (2 : ℝ) ^ j := by
      exact Finset.sum_le_sum (fun j _ => (h q _ hq hqX (one_le_pow₀ (by norm_num))).2.2)
    _ = C * x.X ^ ε * q * ∑ j ∈ S, (2 : ℝ) ^ j := by rw [Finset.mul_sum]
    _ ≤ C * x.X ^ ε * q * (2 * (1 + x.X * Δ)) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact (sum_dyadic_le k).trans (mul_le_mul_of_nonneg_left hk (by norm_num))
    _ = _ := by ring
/-- A single exponentially damped von Mangoldt term with arc phase. -/
private def dampedMangoldtTerm (x : Scale) (β : ℝ) (n : ℕ) : ℂ :=
  (Λ n : ℂ) * Complex.exp (-laplaceZ x β * (n : ℂ))
/-- The modulus of a damped Mangoldt term is its untwisted damped weight. -/
private theorem norm_dampedMangoldtTerm (x : Scale) (β : ℝ) (n : ℕ) :
    ‖dampedMangoldtTerm x β n‖ = Λ n * x.damping n := by
  have hre : (laplaceZ x β).re = x.X⁻¹ := by
    simp [laplaceZ, Complex.sub_re, Complex.mul_re, Complex.mul_im]
  rw [dampedMangoldtTerm, norm_mul, Complex.norm_of_nonneg ArithmeticFunction.vonMangoldt_nonneg,
    Complex.norm_exp, Scale.damping, Complex.mul_re, Complex.neg_re, Complex.natCast_re,
    Complex.natCast_im, hre, mul_zero, sub_zero]
  congr 2
  rw [div_eq_mul_inv]
  ring
/-- Expand the twisted Mangoldt signal as a sum of damped terms times character values. -/
private theorem twistedMangoldt_eq_tsum_damped {q : ℕ} [NeZero q]
    (x : Scale) (χ : DirichletCharacter ℂ q) (β : ℝ) :
    twistedMangoldt x χ β = ∑' n : ℕ, dampedMangoldtTerm x β n * χ (n : ZMod q) := by
  unfold twistedMangoldt dampedMangoldtTerm
  exact tsum_congr fun _ => by ring
/-- Multiplying by a character does not increase the absolute bound for a damped Mangoldt term. -/
private theorem norm_dampedMangoldtTerm_mul_character_le {q : ℕ} [NeZero q]
    (x : Scale) (χ : DirichletCharacter ℂ q) (β : ℝ) (n : ℕ) :
    ‖dampedMangoldtTerm x β n * χ (n : ZMod q)‖ ≤ Λ n * x.damping n := by
  rw [norm_mul, ← norm_dampedMangoldtTerm x β n]
  exact mul_le_of_le_one_right (norm_nonneg _) (χ.norm_le_one _)
/-- The damped Mangoldt terms multiplied by character values form a summable series. -/
private theorem summable_dampedMangoldtTerm_mul_character {q : ℕ} [NeZero q]
    (x : Scale) (χ : DirichletCharacter ℂ q) (β : ℝ) :
    Summable (fun n : ℕ => dampedMangoldtTerm x β n * χ (n : ZMod q)) :=
  ((summable_mangoldtDamped x).of_nonneg_of_le (fun _ => norm_nonneg _)
    (norm_dampedMangoldtTerm_mul_character_le x χ β)).of_norm
/-- The character-twisted Mangoldt series varies continuously with the real offset. -/
theorem continuous_twistedMangoldt {q : ℕ} [NeZero q]
    (x : Scale) (χ : DirichletCharacter ℂ q) : Continuous (twistedMangoldt x χ) := by
  rw [funext (twistedMangoldt_eq_tsum_damped x χ)]
  apply continuous_tsum (u := fun n : ℕ => Λ n * x.damping n)
  · intro n
    unfold dampedMangoldtTerm laplaceZ
    fun_prop
  · exact summable_mangoldtDamped x
  · intro n β
    exact norm_dampedMangoldtTerm_mul_character_le x χ β n
/-- The real additive exponential has complex norm one. -/
private theorem norm_e (t : ℝ) : ‖e t‖ = 1 := by
  unfold e
  rw [Complex.norm_exp]
  simp [Complex.mul_re, Complex.mul_im]
/-- Split a circle character on a rational arc into its rational phase and offset phase. -/
private theorem frequency_nat_arcPoint (q a n : ℕ) (β : ℝ) :
    frequency n (arcPoint q a β) = e (((a : ℝ) * n) / q + β * n) := by
  unfold frequency arcPoint rationalPoint
  rw [← QuotientAddGroup.mk_add, fourier_coe_apply]
  unfold e
  push_cast
  rw [div_one]
  congr 1
  ring
/-- Evaluate the smoothed Mangoldt signal at a rational arc using damped additive twists. -/
private theorem smoothedMangoldt_arcPoint_eq (x : Scale) (q a : ℕ) (β : ℝ) :
    smoothedMangoldt x (arcPoint q a β) =
      ∑' n : ℕ, dampedMangoldtTerm x β n * e ((a : ℝ) * n / q) := by
  unfold smoothedMangoldt
  apply tsum_congr
  intro n
  have he (u v : ℝ) : e (u + v) = e u * e v := by
    unfold e
    rw [Complex.ofReal_add, mul_add, Complex.exp_add]
  have hw : (x.damping n : ℂ) * e (β * n) = Complex.exp (-laplaceZ x β * (n : ℂ)) := by
    rw [Scale.damping, e, Complex.ofReal_exp, ← Complex.exp_add, laplaceZ]
    push_cast
    congr 1
    ring
  rw [frequency_nat_arcPoint, he, Complex.ofReal_mul, dampedMangoldtTerm, ← hw]
  ring

/-- The sum over classes outside the unit group, with the original additive phase. -/
def mangoldtNonunitSum (x : Scale) (q a : ℕ) (β : ℝ) : ℂ :=
  ∑' n : ℕ, if n.Coprime q then 0 else dampedMangoldtTerm x β n * e ((a : ℝ) * n / q)

/-- Total weight of the damped von Mangoldt terms on classes outside the unit group. -/
def mangoldtNonunitMass (x : Scale) (q : ℕ) : ℝ :=
  ∑' n : ℕ, if n.Coprime q then 0 else Λ n * x.damping n
/-- The damped Mangoldt mass supported on nonunits modulo q is summable. -/
private theorem summable_mangoldtNonunitMass (x : Scale) (q : ℕ) :
    Summable (fun n : ℕ => if n.Coprime q then 0 else Λ n * x.damping n) := by
  have hn (n : ℕ) : 0 ≤ Λ n * x.damping n :=
    mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_pos _).le
  exact (summable_mangoldtDamped x).of_nonneg_of_le
    (fun n => by split_ifs <;> first | exact le_rfl | exact hn n)
    (fun n => by split_ifs <;> first | exact le_rfl | exact hn n)
/-- Bound the oscillating nonunit contribution by its unsigned damped mass. -/
theorem norm_mangoldtNonunitSum_le (x : Scale) (q a : ℕ) (β : ℝ) :
    ‖mangoldtNonunitSum x q a β‖ ≤ mangoldtNonunitMass x q := by
  unfold mangoldtNonunitSum mangoldtNonunitMass
  have hn (n : ℕ) :
      ‖if n.Coprime q then 0 else dampedMangoldtTerm x β n * e ((a : ℝ) * n / q)‖ =
        if n.Coprime q then 0 else Λ n * x.damping n := by
    split_ifs <;> simp [norm_dampedMangoldtTerm, norm_e]
  refine (norm_tsum_le_tsum_norm ?_).trans_eq (tsum_congr hn)
  simp_rw [hn]
  exact summable_mangoldtNonunitMass x q
/-- The Gauss sum of the principal character equals the Möbius function of the modulus. -/
private theorem characterGauss_trivial (q : ℕ) [NeZero q] :
    characterGauss (1 : DirichletCharacter ℂ q) = (μ q : ℂ) := by
  rw [← TauCeti.ramanujanSum_one_right q]
  unfold characterGauss TauCeti.ramanujanSum
  have heq : reducedNumerators q = (Finset.range q).filter (fun a => q.Coprime a) :=
    Finset.filter_congr (fun _ _ => Nat.coprime_comm)
  rw [← heq]
  apply Finset.sum_congr rfl
  intro a ha
  have hUnit := (ZMod.isUnit_iff_coprime a q).mpr (Finset.mem_filter.mp ha).2
  have hχ : (1 : DirichletCharacter ℂ q) (a : ZMod q) = 1 := by
    rw [← hUnit.unit_spec]
    exact MulChar.one_apply_coe _
  simp [hχ, e]

/-- The finite character transform with Gauss coefficients and totient normalization. -/
def gaussArcExpansion {q : ℕ} [NeZero q] (v : DirichletCharacter ℂ q → ℂ) (a : ℕ) : ℂ :=
  (q.totient : ℂ)⁻¹ *
    ∑ χ : DirichletCharacter ℂ q, characterGauss χ * (χ⁻¹) (a : ZMod q) * v χ⁻¹
/-- The Gauss-sum arc expansion is additive under subtraction of character profiles. -/
private theorem gaussArcExpansion_sub {q : ℕ} [NeZero q] (v w : DirichletCharacter ℂ q → ℂ)
    (a : ℕ) :
    gaussArcExpansion (fun χ => v χ - w χ) a = gaussArcExpansion v a - gaussArcExpansion w a := by
  simp_rw [gaussArcExpansion, mul_sub, Finset.sum_sub_distrib]
  exact mul_sub _ _ _
/-- Decompose the rational-arc Mangoldt sum into its character expansion and the nonunit contribution. -/
theorem smoothedMangoldt_eq_gaussArcExpansion_add_nonunit (x : Scale) (q a : ℕ) [NeZero q]
    (ha : a.Coprime q) (β : ℝ) :
    smoothedMangoldt x (arcPoint q a β) =
      gaussArcExpansion (fun χ : DirichletCharacter ℂ q => twistedMangoldt x χ β) a +
        mangoldtNonunitSum x q a β := by
  classical
  let t (χ : DirichletCharacter ℂ q) (n : ℕ) := dampedMangoldtTerm x β n * χ (n : ZMod q)
  let G (χ : DirichletCharacter ℂ q) := characterGauss χ * (χ⁻¹) (a : ZMod q)
  let U (n : ℕ) := if n.Coprime q then dampedMangoldtTerm x β n * e ((a : ℝ) * n / q) else 0
  let V (n : ℕ) := if n.Coprime q then 0 else dampedMangoldtTerm x β n * e ((a : ℝ) * n / q)
  have hsum (n : ℕ) : dampedMangoldtTerm x β n * e ((a : ℝ) * n / q) = U n + V n := by
    dsimp only [U, V]
    split_ifs <;> simp
  have hnormU (n : ℕ) : ‖U n‖ ≤ Λ n * x.damping n := by
    dsimp only [U]
    split_ifs <;> simp [norm_dampedMangoldtTerm, norm_e,
      mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _), Scale.damping]
  have hnormV (n : ℕ) : ‖V n‖ ≤ Λ n * x.damping n := by
    dsimp only [V]
    split_ifs <;> simp [norm_dampedMangoldtTerm, norm_e,
      mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _), Scale.damping]
  have hU : Summable U := ((summable_mangoldtDamped x).of_nonneg_of_le (fun _ => norm_nonneg _) hnormU).of_norm
  have hV : Summable V := ((summable_mangoldtDamped x).of_nonneg_of_le (fun _ => norm_nonneg _) hnormV).of_norm
  have ht (χ : DirichletCharacter ℂ q) : Summable (t χ) :=
    summable_dampedMangoldtTerm_mul_character x χ β
  have hφ : (q.totient : ℂ) ≠ 0 := by exact_mod_cast (Nat.totient_pos.mpr (NeZero.pos q)).ne'
  have hUnit (n : ℕ) : U n = (q.totient : ℂ)⁻¹ * ∑ χ : DirichletCharacter ℂ q, G χ * t χ⁻¹ n := by
    have hsum :
        (∑ χ : DirichletCharacter ℂ q, G χ * t χ⁻¹ n) =
          (∑ χ : DirichletCharacter ℂ q, characterGauss χ * (χ⁻¹) (a : ZMod q) * (χ⁻¹) (n : ZMod q)) *
            dampedMangoldtTerm x β n := by
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun χ _ => by dsimp only [G, t]; ring
    rw [hsum, characterGauss_inversion q a n ha]
    dsimp only [U]
    split_ifs
    · rw [mul_assoc (q.totient : ℂ), ← mul_assoc (q.totient : ℂ)⁻¹ (q.totient : ℂ),
        inv_mul_cancel₀ hφ, one_mul, mul_comm]
    · rw [zero_mul, mul_zero]
  have hsplit : (∑' n : ℕ, dampedMangoldtTerm x β n * e ((a : ℝ) * n / q)) =
      (∑' n : ℕ, (U n + V n)) := tsum_congr hsum
  rw [smoothedMangoldt_arcPoint_eq, hsplit, hU.tsum_add hV]
  change (∑' n, U n) + (∑' n, V n) = _ + (∑' n, V n)
  congr 1
  simp_rw [hUnit, tsum_mul_left, Summable.tsum_finsetSum (fun χ _ => (ht χ⁻¹).mul_left (G χ))]
  unfold gaussArcExpansion
  apply congrArg ((q.totient : ℂ)⁻¹ * ·)
  apply Finset.sum_congr rfl
  intro χ _
  rw [tsum_mul_left]
  exact congrArg (G χ * ·) (twistedMangoldt_eq_tsum_damped x (χ⁻¹) β).symm

/-- The primitive or induced character after subtracting its principal term. -/
def centeredTwistedMangoldt {q : ℕ} [NeZero q] (x : Scale) (χ : DirichletCharacter ℂ q) (β : ℝ) : ℂ :=
  twistedMangoldt x χ β - if χ = 1 then (laplaceZ x β)⁻¹ else 0

/-- The reduced arc error is the finite transform of the centered twists plus the nonunit terms. -/
theorem mangoldt_arcError_eq_gaussArcExpansion_add_nonunit (x : Scale) (q a : ℕ) [NeZero q]
    (ha : a.Coprime q) (β : ℝ) :
    arcError (smoothedMangoldt x) (mangoldtReference x) q a β =
      gaussArcExpansion (fun χ : DirichletCharacter ℂ q => centeredTwistedMangoldt x χ β) a +
        mangoldtNonunitSum x q a β := by
  classical
  have hMain : gaussArcExpansion
      (fun χ : DirichletCharacter ℂ q => if χ = 1 then (laplaceZ x β)⁻¹ else 0) a =
        mangoldtReference x q β := by
    unfold gaussArcExpansion
    rw [Finset.sum_eq_single_of_mem 1 (Finset.mem_univ _)]
    · have hUnit := (ZMod.isUnit_iff_coprime a q).mpr ha
      have hχ : (1 : DirichletCharacter ℂ q) (a : ZMod q) = 1 := by
        rw [← hUnit.unit_spec]
        exact MulChar.one_apply_coe _
      simp only [inv_one, ite_true, hχ, characterGauss_trivial, mul_one, mangoldtReference,
        gaussPrincipal, div_eq_mul_inv]
      ring
    · intro χ _ hχ
      dsimp only
      rw [ite_eq_right (fun h => hχ (inv_eq_one.mp h)), mul_zero]
  rw [arcError, smoothedMangoldt_eq_gaussArcExpansion_add_nonunit x q a ha β]
  simp only [centeredTwistedMangoldt, gaussArcExpansion_sub, hMain]
  ring
/-- The Laplace parameter is nonzero throughout the real arc. -/
private theorem laplaceZ_ne_zero (x : Scale) (β : ℝ) : laplaceZ x β ≠ 0 := by
  intro hz
  have hh := congrArg Complex.re hz
  have hx : 0 < x.X := by linarith only [x.two_le]
  simp [laplaceZ, Complex.sub_re, Complex.mul_re, Complex.mul_im, hx.ne'] at hh
/-- Subtracting the principal term preserves continuity of the twisted Mangoldt signal. -/
theorem continuous_centeredTwistedMangoldt {q : ℕ} [NeZero q]
    (x : Scale) (χ : DirichletCharacter ℂ q) : Continuous (centeredTwistedMangoldt x χ) := by
  have hZ : Continuous (laplaceZ x) := by unfold laplaceZ; fun_prop
  unfold centeredTwistedMangoldt
  apply (continuous_twistedMangoldt x χ).sub
  by_cases hχ : χ = 1
  · simp only [hχ, ite_true]
    exact hZ.inv₀ (laplaceZ_ne_zero x)
  · simp only [hχ, ite_false]
    exact continuous_const

/-- Replacing a character by its primitive inducing character only changes its nonunit terms. -/
theorem norm_centeredTwistedMangoldt_sub_primitive_le (x : Scale) (q : ℕ) [NeZero q]
    (χ : DirichletCharacter ℂ q) (β : ℝ) :
    letI : NeZero χ.conductor := ⟨χ.conductor_ne_zero⟩
    ‖centeredTwistedMangoldt x χ β - centeredTwistedMangoldt x χ.primitiveCharacter β‖ ≤
      mangoldtNonunitMass x q := by
  let hconductor : NeZero χ.conductor := ⟨χ.conductor_ne_zero⟩
  have hMain : χ = 1 ↔ χ.primitiveCharacter = 1 := by
    have h := DirichletCharacter.changeLevel_eq_one_iff (χ := χ.primitiveCharacter) χ.conductor_dvd_level
    rwa [χ.changeLevel_primitiveCharacter] at h
  have hEq : centeredTwistedMangoldt x χ β - centeredTwistedMangoldt x χ.primitiveCharacter β =
      twistedMangoldt x χ β - twistedMangoldt x χ.primitiveCharacter β := by
    simp only [centeredTwistedMangoldt, hMain]
    ring
  let f (n : ℕ) := dampedMangoldtTerm x β n * χ (n : ZMod q)
  let g (n : ℕ) := dampedMangoldtTerm x β n * χ.primitiveCharacter (n : ZMod χ.conductor)
  have hf : Summable f := summable_dampedMangoldtTerm_mul_character x χ β
  have hg : Summable g := summable_dampedMangoldtTerm_mul_character x χ.primitiveCharacter β
  have hpoint (n : ℕ) :
      ‖f n - g n‖ ≤ if n.Coprime q then 0 else Λ n * x.damping n := by
    by_cases hn : n.Coprime q
    · have he : χ.primitiveCharacter (n : ZMod χ.conductor) = χ (n : ZMod q) := by
        simpa only [Int.cast_natCast] using
          χ.primitiveCharacter_apply_of_isCoprime (Nat.isCoprime_iff_coprime.mpr hn)
      rw [ite_eq_left hn]
      simp [f, g, he]
    · have he : χ (n : ZMod q) = 0 := χ.map_nonunit (fun h => hn ((ZMod.isUnit_iff_coprime n q).mp h))
      simp only [hn, ite_false, f, g, he, mul_zero, zero_sub, norm_neg]
      exact norm_dampedMangoldtTerm_mul_character_le x χ.primitiveCharacter β n
  rw [hEq, twistedMangoldt_eq_tsum_damped, twistedMangoldt_eq_tsum_damped]
  change ‖(∑' n : ℕ, f n) - (∑' n : ℕ, g n)‖ ≤ mangoldtNonunitMass x q
  rw [← hf.tsum_sub hg]
  have hmass := summable_mangoldtNonunitMass x q
  have hs := hmass.of_nonneg_of_le (fun _ => norm_nonneg _) hpoint
  exact (norm_tsum_le_tsum_norm hs).trans (hs.tsum_le_tsum hpoint hmass)
/-- Bound k² by twice 2^k for every natural k. -/
private theorem nat_sq_le_twice_two_pow (k : ℕ) : k ^ 2 ≤ 2 * (2 : ℕ) ^ k := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    by_cases hk : 3 ≤ k
    · have hStep : (k + 1) ^ 2 ≤ 2 * k ^ 2 := by
        nlinarith only [hk, Nat.mul_le_mul_left k hk]
      rw [pow_succ (2 : ℕ)]
      exact hStep.trans (by omega)
    · interval_cases k <;> norm_num
/-- Sum the damping weights of prime powers with an upper bound of order √X. -/
private theorem damping_primePowers_sum_le (x : Scale) {p : ℕ} (hp : 2 ≤ p) :
    Summable (fun k : ℕ => x.damping (p ^ k : ℕ)) ∧
      (∑' k : ℕ, x.damping (p ^ k : ℕ)) ≤ 3 * Real.exp 1 * Real.sqrt x.X := by
  let s := Real.sqrt x.X
  let d := s⁻¹
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hs : 0 < s := Real.sqrt_pos.2 hX
  have hs1 : 1 ≤ s := by
    simpa only [Real.sqrt_one] using (Real.sqrt_le_sqrt (by linarith only [x.two_le] : 1 ≤ x.X))
  have hsq : s ^ 2 = x.X := Real.sq_sqrt hX.le
  have hd : 0 < d := inv_pos.mpr hs
  have hd1 : d ≤ 1 := by
    dsimp only [d]
    exact (inv_le_one₀ hs).mpr hs1
  let r := Real.exp (-d / 2)
  have hgeom : Summable (fun k : ℕ => r ^ k) :=
    summable_geometric_of_lt_one (Real.exp_pos _).le (Real.exp_lt_one_iff.mpr (by linarith only [hd]))
  have hbound (k : ℕ) : x.damping (p ^ k : ℕ) ≤ Real.exp 1 * r ^ k := by
    have hNat : k ^ 2 ≤ 2 * p ^ k :=
      (nat_sq_le_twice_two_pow k).trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hp k))
    have hcast : (k : ℝ) ^ 2 ≤ 2 * ((p ^ k : ℕ) : ℝ) := by exact_mod_cast hNat
    have hquad : (k : ℝ) / s - 1 / 2 ≤ (k : ℝ) ^ 2 / (2 * x.X) := by
      apply (le_div_iff₀ (by positivity : 0 < 2 * x.X)).mpr
      rw [show ((k : ℝ) / s - 1 / 2) * (2 * x.X) = 2 * (k : ℝ) * s - x.X by
        rw [← hsq]; field_simp [hs.ne']]
      nlinarith only [sq_nonneg ((k : ℝ) - s), hsq]
    have hpow : (k : ℝ) ^ 2 / (2 * x.X) ≤ ((p ^ k : ℕ) : ℝ) / x.X := by
      rw [← div_div]
      exact div_le_div_of_nonneg_right ((div_le_iff₀ (by norm_num : (0 : ℝ) < 2)).mpr
        (by linarith only [hcast])) hX.le
    rw [Scale.damping, show -(↑(p ^ k : ℕ) : ℝ) / x.X = -(↑(p ^ k : ℕ) / x.X) by ring]
    calc
      _ ≤ Real.exp (1 / 2 - (k : ℝ) / s) := Real.exp_le_exp.mpr (by linarith only [hquad.trans hpow])
      _ ≤ Real.exp (1 + (k : ℝ) * (-d / 2)) := by
        apply Real.exp_le_exp.mpr
        dsimp only [d]
        simp only [div_eq_mul_inv]
        nlinarith only [mul_nonneg (Nat.cast_nonneg k) (inv_pos.mpr hs).le]
      _ = _ := by rw [Real.exp_add, Real.exp_nat_mul]
  have hsummable : Summable (fun k : ℕ => x.damping (p ^ k : ℕ)) :=
    (hgeom.mul_left (Real.exp 1)).of_nonneg_of_le (fun _ => Real.exp_nonneg _) hbound
  refine ⟨hsummable, ?_⟩
  calc
    _ ≤ ∑' k : ℕ, Real.exp 1 * r ^ k := hsummable.tsum_le_tsum hbound (hgeom.mul_left _)
    _ = Real.exp 1 * ∑' k : ℕ, r ^ k := tsum_mul_left
    _ ≤ Real.exp 1 * (3 / d) :=
      mul_le_mul_of_nonneg_left (geometric_exp_bound hd hd1) (Real.exp_nonneg _)
    _ = _ := by dsimp only [d, s]; rw [div_inv_eq_mul]; ring

/-- Nonunit classes contribute at most square-root mass times the logarithm of the modulus. -/
theorem mangoldtNonunitMass_le (x : Scale) (q : ℕ) [NeZero q] :
    mangoldtNonunitMass x q ≤ 3 * Real.exp 1 * Real.sqrt x.X * Real.log q := by
  classical
  let F (p n : ℕ) := if n.minFac = p then Λ n * x.damping n else 0
  let K := 3 * Real.exp 1 * Real.sqrt x.X
  have hΛ (n : ℕ) : 0 ≤ Λ n * x.damping n :=
    mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _)
  have hF₀ (p n : ℕ) : 0 ≤ F p n := by
    dsimp only [F]
    split_ifs <;> first | exact hΛ n | exact le_rfl
  have hF (p : ℕ) : Summable (F p) :=
    (summable_mangoldtDamped x).of_nonneg_of_le (hF₀ p) (fun n => by
      dsimp only [F]
      split_ifs <;> first | exact le_rfl | exact hΛ n)
  have hpoint (n : ℕ) : (if n.Coprime q then 0 else Λ n * x.damping n) ≤
      ∑ p ∈ q.primeFactors, F p n := by
    by_cases hcop : n.Coprime q
    · rw [ite_eq_left hcop]
      exact Finset.sum_nonneg (fun p _ => hF₀ p n)
    rw [ite_eq_right hcop]
    by_cases hn₀ : Λ n = 0
    · rw [hn₀, zero_mul]
      exact Finset.sum_nonneg (fun p _ => hF₀ p n)
    obtain ⟨p, k, hp, hk, rfl⟩ := (isPrimePow_nat_iff n).mp (ArithmeticFunction.vonMangoldt_ne_zero_iff.mp hn₀)
    have hdvd : p ∣ q := by
      by_contra h
      exact hcop ((hp.coprime_iff_not_dvd.mpr h).pow_left k)
    have hpq : p ∈ q.primeFactors := Nat.mem_primeFactors.mpr ⟨hp, hdvd, NeZero.ne q⟩
    have heq : F p (p ^ k) = Λ (p ^ k) * x.damping (p ^ k : ℕ) := by simp [F, hp.pow_minFac hk.ne']
    rw [← heq]
    exact Finset.single_le_sum (fun r _ => hF₀ r _) hpq
  have hlocal (p : ℕ) (hpq : p ∈ q.primeFactors) : (∑' n : ℕ, F p n) ≤ K * Real.log p := by
    have hp : Nat.Prime p := Nat.prime_of_mem_primeFactors hpq
    have hsupport (n : ℕ) (hn : n ∉ Set.range (fun k : ℕ => p ^ k)) : F p n = 0 := by
      dsimp only [F]
      split_ifs with h
      · have hΛ₀ : Λ n = 0 := by
          by_contra hΛ₀
          apply hn
          have hpow := (ArithmeticFunction.vonMangoldt_ne_zero_iff.mp hΛ₀).minFac_pow_factorization_eq
          rw [h] at hpow
          exact ⟨_, hpow⟩
        rw [hΛ₀, zero_mul]
      · rfl
    have hReindex := ((Nat.pow_right_injective hp.two_le).hasSum_iff hsupport).2 (hF p).hasSum
    obtain ⟨hdamp, hsum⟩ := damping_primePowers_sum_le x hp.two_le
    have hterm (k : ℕ) : F p (p ^ k) ≤ Real.log p * x.damping (p ^ k : ℕ) := by
      cases k with
      | zero =>
        simp only [pow_zero, F, ArithmeticFunction.vonMangoldt_apply_one, zero_mul, ite_self]
        exact mul_nonneg (Real.log_nonneg (by exact_mod_cast hp.one_lt.le : (1 : ℝ) ≤ p)) (Real.exp_nonneg _)
      | succ k =>
        simp [F, hp.pow_minFac (Nat.succ_ne_zero _), ArithmeticFunction.vonMangoldt_apply_pow
          (Nat.succ_ne_zero _), ArithmeticFunction.vonMangoldt_apply_prime hp]
    rw [← hReindex.tsum_eq]
    calc
      _ ≤ ∑' k : ℕ, Real.log p * x.damping (p ^ k : ℕ) :=
        hReindex.summable.tsum_le_tsum hterm (hdamp.mul_left _)
      _ = Real.log p * ∑' k : ℕ, x.damping (p ^ k : ℕ) := tsum_mul_left
      _ ≤ Real.log p * K := mul_le_mul_of_nonneg_left hsum (Real.log_nonneg (by exact_mod_cast hp.one_lt.le))
      _ = _ := mul_comm _ _
  have hlog : (∑ p ∈ q.primeFactors, Real.log (p : ℝ)) ≤ Real.log q := by
    have hprime (p : ℕ) (hp : p ∈ q.primeFactors) : (0 : ℝ) < p := by
      exact_mod_cast (Nat.prime_of_mem_primeFactors hp).pos
    rw [← Real.log_prod (fun p hp => (hprime p hp).ne')]
    apply Real.log_le_log (Finset.prod_pos hprime)
    rw [← Nat.cast_prod]
    exact_mod_cast Nat.le_of_dvd (NeZero.pos q) (Nat.prod_primeFactors_dvd q)
  unfold mangoldtNonunitMass
  calc
    _ ≤ ∑' n : ℕ, ∑ p ∈ q.primeFactors, F p n :=
      (summable_mangoldtNonunitMass x q).tsum_le_tsum hpoint
        (summable_sum (fun p _ => hF p))
    _ = ∑ p ∈ q.primeFactors, ∑' n : ℕ, F p n :=
      Summable.tsum_finsetSum (fun p _ => hF p)
    _ ≤ ∑ p ∈ q.primeFactors, K * Real.log p := Finset.sum_le_sum hlocal
    _ = K * ∑ p ∈ q.primeFactors, Real.log p := (Finset.mul_sum _ _ _).symm
    _ ≤ _ := mul_le_mul_of_nonneg_left hlog (by dsimp only [K]; positivity)
/-- Every dyadic arc band lies in an interval of length two. -/
private theorem arcBand_measureReal_le_two (x : Scale) (H : ℝ) : volume.real (arcBand x H) ≤ 2 := by
  change (volume (arcBand x H)).toReal ≤ 2
  calc
    _ ≤ (volume (Icc (-1 : ℝ) 1)).toReal :=
      ENNReal.toReal_mono (by simp [Real.volume_Icc]) (measure_mono (fun β hβ => abs_le.mp hβ.1))
    _ = 2 := by norm_num [Real.volume_Icc]
/-- The set of all nontrivial zeros of a Dirichlet L-function is countable. -/
private theorem countable_nontrivialZeros {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) :
    Countable (nontrivialZeros χ) := by
  have hCover : nontrivialZeros χ ⊆ ⋃ k : ℤ, zeroWindow χ k := by
    intro z hz
    let k := ⌊z.im⌋
    refine Set.mem_iUnion.mpr ⟨k, hz, abs_le.mpr ⟨?_, ?_⟩⟩
    · have h := Int.floor_le z.im
      linarith only [h]
    · have h := Int.lt_floor_add_one z.im
      linarith only [h]
  exact ((Set.countable_iUnion fun k : ℤ => (zeroWindow_finite χ k).countable).mono hCover).to_subtype
/-- The full Laplace zero sum is measurable in the real arc offset. -/
theorem measurable_laplaceZeroSum {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (x : Scale) :
    Measurable (laplaceZeroSum x χ) := by
  let hCount : Countable (nontrivialZeros χ) := countable_nontrivialZeros χ
  unfold laplaceZeroSum
  apply Measurable.tsum
  intro ρ
  have hZ : Continuous (laplaceZ x) := by unfold laplaceZ; fun_prop
  have hn (β : ℝ) : laplaceZ x β ≠ 0 := by
    intro hz
    have hh := congrArg Complex.re hz
    have hx : 0 < x.X := by linarith only [x.two_le]
    simp [laplaceZ, Complex.sub_re, Complex.mul_re, Complex.mul_im, hx.ne'] at hh
  have hpow : Measurable (fun β => laplaceZ x β ^ (-(ρ : ℂ))) := by
    simp_rw [Complex.cpow_def_of_ne_zero (hn _)]
    exact Complex.continuous_exp.measurable.comp ((Complex.measurable_log.comp hZ.measurable).mul_const _)
  exact hpow.const_mul _

/-- The zero contribution and the left-line remainder bound the centered primitive twist. -/
theorem centeredTwistedMangoldt_primitive_bandBounds (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, ∃ B : ℕ, 0 < C ∧
      ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (H : ℝ),
        32 ≤ x.X → (q : ℝ) ≤ 2 * x.X → χ.IsPrimitive → 1 ≤ H →
        (∀ β ∈ arcBand x H, ‖centeredTwistedMangoldt x χ β‖ ^ 2 ≤ C * x.X * H * x.log ^ B) ∧
        (∫ β in arcBand x H, ‖centeredTwistedMangoldt x χ β‖ ^ 2) ≤ C * H * x.log ^ B := by
  obtain ⟨A, B, hA, hzero⟩ := laplaceZeroSum_bandBounds hGRH
  obtain ⟨R, hR, hrem⟩ := laplaceRemainder_bound hGRH
  let C := 2 * (A + 4 * R ^ 2)
  let M := max B 6
  refine ⟨C, M, by dsimp only [C]; positivity, ?_⟩
  intro x q _ χ H hx hq hp hH
  let I := arcBand x H
  let W := 2 * R ^ 2 * H * x.log ^ 6
  have hx₀ : (1 : ℝ) ≤ x.X := by linarith only [x.two_le]
  have hH₀ : 0 ≤ H := zero_le_one.trans hH
  have hL := one_le_scale_log x
  have hWB : x.log ^ B ≤ x.log ^ M := pow_le_pow_right₀ hL (le_max_left _ _)
  have hWR : x.log ^ 6 ≤ x.log ^ M := pow_le_pow_right₀ hL (le_max_right _ _)
  have hW₀ : 0 ≤ W := by dsimp only [W]; positivity
  obtain ⟨hPoint, hMean⟩ := hzero x q χ H hq hp hH
  have hRPoint (β : ℝ) (hβ : β ∈ I) : ‖laplaceRemainder x χ β‖ ^ 2 ≤ W := by
    have hh : 0 ≤ 1 + x.X * |β| := by positivity
    have h := pow_le_pow_left₀ (norm_nonneg _) (hrem x q χ β hx hq hp hβ.1).2 2
    rw [mul_pow, mul_pow, Real.sq_sqrt hh, ← pow_mul] at h
    norm_num only [Nat.reduceMul] at h
    exact h.trans (by
      dsimp only [W]
      have hm := mul_le_mul_of_nonneg_right hβ.2.2.le (by positivity : 0 ≤ R ^ 2 * x.log ^ 6)
      linarith only [hm])
  have hcompare (β : ℝ) (hβ : β ∈ I) :
      ‖centeredTwistedMangoldt x χ β‖ ^ 2 ≤ 2 * (‖laplaceZeroSum x χ β‖ ^ 2 + W) := by
    have hEq : centeredTwistedMangoldt x χ β = -laplaceZeroSum x χ β + laplaceRemainder x χ β := by
      rw [centeredTwistedMangoldt, twistedMangoldt_contourShift hGRH x q χ β hx hq hp hβ.1]
      abel
    rw [hEq]
    exact (norm_add_sq_le_two _ _).trans (by rw [norm_neg]; gcongr; exact hRPoint β hβ)
  constructor
  · intro β hβ
    have hzero' : ‖laplaceZeroSum x χ β‖ ^ 2 ≤ A * x.X * H * x.log ^ M :=
      (hPoint β hβ).trans (mul_le_mul_of_nonneg_left hWB (by positivity))
    have hrem' : W ≤ 2 * R ^ 2 * x.X * H * x.log ^ M := by
      have hW := mul_le_mul_of_nonneg_left hWR (by positivity : 0 ≤ 2 * R ^ 2 * H)
      have hX := le_mul_of_one_le_left (by positivity : 0 ≤ 2 * R ^ 2 * H * x.log ^ M) hx₀
      dsimp only [W]
      linarith only [hW, hX]
    refine (hcompare β hβ).trans ?_
    have hbase := add_le_add hzero' hrem'
    dsimp only [C]
    nlinarith only [hbase, show 0 ≤ R ^ 2 * x.X * H * x.log ^ M by positivity]
  · have hZInt : IntegrableOn (fun β => ‖laplaceZeroSum x χ β‖ ^ 2) I :=
      (integrableOn_const (C := A * x.X * H * x.log ^ B) (arcBand_volume_ne_top x H)).mono'
        (((measurable_laplaceZeroSum χ x).norm.pow_const 2).aestronglyMeasurable)
        ((ae_restrict_mem (measurableSet_arcBand x H)).mono fun β hβ => by
          rw [Real.norm_of_nonneg (sq_nonneg _)]
          exact hPoint β hβ)
    have hConst : IntegrableOn (fun _ : ℝ => W) I := integrableOn_const (arcBand_volume_ne_top x H)
    have hBound := integral_mono_of_nonneg
      (Filter.Eventually.of_forall fun β => sq_nonneg ‖centeredTwistedMangoldt x χ β‖)
      ((hZInt.add hConst).const_mul 2)
      ((ae_restrict_mem (measurableSet_arcBand x H)).mono hcompare)
    change (∫ β in I, ‖centeredTwistedMangoldt x χ β‖ ^ 2) ≤
      ∫ β in I, (2 : ℝ) * (‖laplaceZeroSum x χ β‖ ^ 2 + W) at hBound
    rw [integral_const_mul, integral_add hZInt hConst, setIntegral_const, smul_eq_mul] at hBound
    have hμ := mul_le_mul_of_nonneg_right (arcBand_measureReal_le_two x H) hW₀
    have hMean' := hMean.trans (mul_le_mul_of_nonneg_left hWB (by positivity : 0 ≤ A * H))
    have hR' := mul_le_mul_of_nonneg_left hWR (by positivity : 0 ≤ 2 * R ^ 2 * H)
    refine hBound.trans ?_
    dsimp only [C, W] at *
    linarith only [hμ, hMean', hR']
/-- Bound one squared Gauss expansion by the sum of squared character coefficients. -/
theorem gaussArcExpansion_square_le {q : ℕ} [NeZero q]
    (v : DirichletCharacter ℂ q → ℂ) (a : ℕ) (ha : a.Coprime q) :
    ‖gaussArcExpansion v a‖ ^ 2 ≤ ∑ χ : DirichletCharacter ℂ q, ‖v χ⁻¹‖ ^ 2 := by
  have hunit := (ZMod.isUnit_iff_coprime a q).mpr ha
  have hn (χ : DirichletCharacter ℂ q) : ‖(χ⁻¹) (a : ZMod q)‖ = 1 := by
    rw [← hunit.unit_spec]
    exact (χ⁻¹).unit_norm_eq_one hunit.unit
  have hφ : (0 : ℝ) < q.totient := by exact_mod_cast (Nat.totient_pos.mpr (NeZero.pos q))
  have hm : ‖∑ χ : DirichletCharacter ℂ q, characterGauss χ * (χ⁻¹) (a : ZMod q) * v χ⁻¹‖ ≤
      ∑ χ : DirichletCharacter ℂ q, ‖characterGauss χ‖ * ‖v χ⁻¹‖ := by
    simpa only [norm_mul, hn, mul_one] using (norm_sum_le Finset.univ
      (fun χ : DirichletCharacter ℂ q => characterGauss χ * (χ⁻¹) (a : ZMod q) * v χ⁻¹))
  rw [gaussArcExpansion, norm_mul, norm_inv, Complex.norm_natCast, mul_pow]
  calc
    _ ≤ (q.totient : ℝ)⁻¹ ^ 2 * (∑ χ : DirichletCharacter ℂ q, ‖characterGauss χ‖ * ‖v χ⁻¹‖) ^ 2 :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) hm 2) (sq_nonneg _)
    _ ≤ (q.totient : ℝ)⁻¹ ^ 2 *
        ((∑ χ : DirichletCharacter ℂ q, ‖characterGauss χ‖ ^ 2) *
          (∑ χ : DirichletCharacter ℂ q, ‖v χ⁻¹‖ ^ 2)) :=
      mul_le_mul_of_nonneg_left (Finset.sum_mul_sq_le_sq_mul_sq _ _ _) (sq_nonneg _)
    _ = _ := by rw [characterGauss_squareSum q]; field_simp [hφ.ne']
/-- Evaluate the sum of squared Gauss expansions over the reduced numerators by character orthogonality. -/
theorem gaussArcExpansion_squareSum {q : ℕ} [NeZero q] (v : DirichletCharacter ℂ q → ℂ) :
    (∑ a ∈ reducedNumerators q, ‖gaussArcExpansion v a‖ ^ 2) =
      (q.totient : ℝ)⁻¹ *
        ∑ χ : DirichletCharacter ℂ q, ‖characterGauss χ‖ ^ 2 * ‖v χ⁻¹‖ ^ 2 := by
  have hφ : (0 : ℝ) < q.totient := by exact_mod_cast (Nat.totient_pos.mpr (NeZero.pos q))
  have hm (a : ℕ) :
      (∑ χ : DirichletCharacter ℂ q, characterGauss χ * (χ⁻¹) (a : ZMod q) * v χ⁻¹) =
        ∑ χ : DirichletCharacter ℂ q, (characterGauss χ * v χ⁻¹) * (χ⁻¹) (a : ZMod q) :=
    Finset.sum_congr rfl (fun χ _ => by ring)
  simp_rw [gaussArcExpansion, hm, norm_mul, norm_inv, Complex.norm_natCast, mul_pow]
  rw [← Finset.mul_sum]
  have hParseval := reducedNumerators_character_squareSum q (fun χ => characterGauss χ * v χ⁻¹)
  simp only [norm_mul, mul_pow] at hParseval
  rw [hParseval]
  field_simp [hφ.ne']

/-- Gauss inversion for an additive sum in which every frequency has the same gcd with the modulus. -/
theorem gaussArcExpansion_eq_sum_frequency_gcd {ι : Type*} (S : Finset ι) (w : ι → ℂ)
    (n : ι → ℕ) {q d a : ℕ} (hq : 0 < q) [NeZero (q / d)] (hd : d ∣ q) (ha : a.Coprime q)
    (hG : ∀ i ∈ S, (n i).gcd q = d) (β : ℝ) :
    gaussArcExpansion (q := q / d) (fun χ =>
      ∑ i ∈ S, (w i * e (β * n i)) * χ ((n i / d : ℕ) : ZMod (q / d))) a =
      ∑ i ∈ S, w i * frequency (n i) (arcPoint q a β) := by
  let Q := q / d
  let C (i : ι) := w i * e (β * n i)
  let n' (i : ι) := n i / d
  have hQdvd : Q ∣ q := Nat.div_dvd_of_dvd hd
  have hA := ha.coprime_dvd_right hQdvd
  have hφ : (Q.totient : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.totient_pos.mpr (NeZero.pos Q)).ne'
  have hSum : (∑ χ : DirichletCharacter ℂ Q,
      characterGauss χ * (χ⁻¹) (a : ZMod Q) * ∑ i ∈ S, C i * (χ⁻¹) (n' i : ZMod Q)) =
      ∑ i ∈ S, C i * ∑ χ : DirichletCharacter ℂ Q,
        characterGauss χ * (χ⁻¹) (a : ZMod Q) * (χ⁻¹) (n' i : ZMod Q) := by
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring))
  rw [gaussArcExpansion, hSum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hn : d ∣ n i := hG i hi ▸ Nat.gcd_dvd_left _ _
  have hCo : (n' i).Coprime Q := by
    simpa only [n', Q, ← hG i hi] using Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_right (n i) hq)
  have hPhase : (a : ℝ) * (n' i : ℝ) / Q = (a : ℝ) * (n i : ℝ) / q := by
    have hN : (n' i : ℝ) * (d : ℝ) = (n i : ℝ) := by exact_mod_cast Nat.div_mul_cancel hn
    have hQ : (Q : ℝ) * (d : ℝ) = (q : ℝ) := by exact_mod_cast Nat.div_mul_cancel hd
    have hQR : (Q : ℝ) ≠ 0 := by exact_mod_cast NeZero.ne Q
    have hdR : (d : ℝ) ≠ 0 := by exact_mod_cast (Nat.pos_of_dvd_of_pos hd hq).ne'
    rw [← hN, ← hQ]
    field_simp [hQR, hdR]
  rw [characterGauss_inversion Q a (n' i) hA, ite_eq_left hCo, hPhase,
    frequency_nat_arcPoint, e_add_real]
  dsimp only [C, Q] at hφ ⊢
  field_simp [hφ]

/-- Subtracting a reference term amounts to subtracting that term on the principal character. -/
theorem gaussArcExpansion_sub_reference {q a : ℕ} [NeZero q]
    (v : DirichletCharacter ℂ q → ℂ) (w : ℂ) (ha : a.Coprime q) :
    gaussArcExpansion v a - gaussPrincipal q * w =
      gaussArcExpansion (fun χ => v χ - if χ = 1 then w else 0) a := by
  classical
  have hMain : gaussArcExpansion (fun χ : DirichletCharacter ℂ q => if χ = 1 then w else 0) a =
      gaussPrincipal q * w := by
    unfold gaussArcExpansion
    rw [Finset.sum_eq_single_of_mem 1 (Finset.mem_univ _)]
    · have hUnit := (ZMod.isUnit_iff_coprime a q).mpr ha
      have hχ : (1 : DirichletCharacter ℂ q) (a : ZMod q) = 1 := by
        rw [← hUnit.unit_spec]
        exact MulChar.one_apply_coe _
      simp only [inv_one, ite_true, hχ, characterGauss_trivial, mul_one, gaussPrincipal, div_eq_mul_inv]
      ring
    · intro χ _ hχ
      simp only [inv_eq_one, ite_eq_right hχ, mul_zero]
  rw [gaussArcExpansion_sub, hMain]

/-- Reduced residues of the original modulus have at most its quotient many lifts per residue. -/
theorem sum_reducedNumerators_mod_le {q Q : ℕ} (hq : 0 < q) (hQ : Q ∣ q) (F : ℕ → ℝ)
    (hF : ∀ a ∈ reducedNumerators Q, 0 ≤ F a) :
    (∑ a ∈ reducedNumerators q, F (a % Q)) ≤
      (q / Q : ℕ) * ∑ a ∈ reducedNumerators Q, F a := by
  have hQ₀ : 0 < Q := Nat.pos_of_dvd_of_pos hQ hq
  let S := (reducedNumerators Q).product (Finset.range (q / Q))
  let f (a : ℕ) := (a % Q, a / Q)
  have hMap (a : ℕ) (ha : a ∈ reducedNumerators q) : f a ∈ S := by
    rcases Finset.mem_filter.mp ha with ⟨haRange, haCo⟩
    have hCo := haCo.coprime_dvd_right hQ
    refine Finset.mem_product.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.mod_lt _ hQ₀), ?_⟩, ?_⟩
    · rw [Nat.coprime_iff_gcd_eq_one, ← Nat.gcd_rec, Nat.gcd_comm]
      exact hCo.gcd_eq_one
    · exact Finset.mem_range.mpr ((Nat.div_lt_iff_lt_mul hQ₀).mpr
        (by simpa only [Nat.div_mul_cancel hQ] using Finset.mem_range.mp haRange))
  have hInjective : Set.InjOn f (reducedNumerators q : Set ℕ) := by
    intro a _ b _ h
    have hMod := congrArg Prod.fst h
    have hDiv := congrArg Prod.snd h
    change a % Q = b % Q at hMod
    change a / Q = b / Q at hDiv
    rw [← Nat.mod_add_div a Q, hMod, hDiv, Nat.mod_add_div]
  calc
    _ ≤ ∑ p ∈ S, F p.1 :=
      Finset.sum_le_sum_of_injOn f hInjective
        (fun p hp => by obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hp; exact hMap a ha) (fun _ _ => le_rfl)
        (fun p hp _ => hF p.1 (Finset.mem_product.mp hp).1)
    _ = _ := by
      change (∑ p ∈ reducedNumerators Q ×ˢ Finset.range (q / Q), F p.1) = _
      rw [Finset.sum_product (reducedNumerators Q) (Finset.range (q / Q)) (fun p : ℕ × ℕ => F p.1)]
      simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Finset.mul_sum]
/-- The Gauss expansion depends only on the numerator modulo its modulus. -/
theorem gaussArcExpansion_mod {q : ℕ} [NeZero q] (v : DirichletCharacter ℂ q → ℂ) (a : ℕ) :
    gaussArcExpansion v (a % q) = gaussArcExpansion v a := by
  simp only [gaussArcExpansion, ZMod.natCast_mod]

/-- Character bounds at a divisor modulus give bounds at the original reduced numerators. -/
theorem gaussArcExpansion_lift_bounds {q Q : ℕ} [NeZero Q] (hq : 0 < q) (hQ : Q ∣ q)
    (v : DirichletCharacter ℂ Q → ℝ → ℂ) (I : Set ℝ) {P M : ℝ}
    (hP : 0 ≤ P) (hM : 0 ≤ M) (hv : ∀ χ, Measurable (v χ))
    (hInt : ∀ χ, IntegrableOn (fun β => ‖v χ β‖ ^ 2) I)
    (hPoint : ∀ χ, ∀ β ∈ I, ‖v χ β‖ ^ 2 ≤ P)
    (hMean : ∀ χ, (∫ β in I, ‖v χ β‖ ^ 2) ≤ M) :
    (∀ a ∈ reducedNumerators q, ∀ β ∈ I,
      ‖gaussArcExpansion (fun χ => v χ β) a‖ ^ 2 ≤ (q : ℝ) * P) ∧
    (∑ a ∈ reducedNumerators q, ∫ β in I, ‖gaussArcExpansion (fun χ => v χ β) a‖ ^ 2) ≤
      (q : ℝ) * M := by
  let E (a : ℕ) (β : ℝ) := gaussArcExpansion (fun χ => v χ β) a
  have hBound (a : ℕ) (ha : a.Coprime Q) (β : ℝ) :
      ‖E a β‖ ^ 2 ≤ ∑ χ : DirichletCharacter ℂ Q, ‖v χ⁻¹ β‖ ^ 2 :=
    gaussArcExpansion_square_le _ a ha
  constructor
  · intro a ha β hβ
    refine (hBound a ((Finset.mem_filter.mp ha).2.coprime_dvd_right hQ) β).trans ?_
    calc
      _ ≤ ∑ _χ : DirichletCharacter ℂ Q, P := Finset.sum_le_sum (fun χ _ => hPoint χ⁻¹ β hβ)
      _ = (Q.totient : ℝ) * P := by
        have hCard : Fintype.card (DirichletCharacter ℂ Q) = Q.totient := by
          rw [← Nat.card_eq_fintype_card]
          exact DirichletCharacter.card_eq_totient_of_hasEnoughRootsOfUnity ℂ Q
        simp only [Finset.sum_const, Finset.card_univ, hCard, nsmul_eq_mul]
      _ ≤ (q : ℝ) * P := by
        apply mul_le_mul_of_nonneg_right _ hP
        exact_mod_cast (Nat.totient_le Q).trans (Nat.le_of_dvd hq hQ)
  · have hEMeas (a : ℕ) : Measurable (E a) := by
      unfold E gaussArcExpansion
      exact (Finset.measurable_sum _ (fun χ _ => (hv χ⁻¹).const_mul _)).const_mul _
    have hIntegrable (a : ℕ) (ha : a ∈ reducedNumerators Q) :
        IntegrableOn (fun β => ‖E a β‖ ^ 2) I := by
      refine (integrable_finsetSum Finset.univ
        (fun χ _ => hInt (χ⁻¹ : DirichletCharacter ℂ Q))).mono'
        ((hEMeas a).norm.pow_const 2).aestronglyMeasurable (Filter.Eventually.of_forall fun β => ?_)
      rw [Real.norm_of_nonneg (sq_nonneg _)]
      exact hBound a (Finset.mem_filter.mp ha).2 β
    have hParseval :
        (∑ a ∈ reducedNumerators Q, ∫ β in I, ‖E a β‖ ^ 2) ≤ (Q.totient : ℝ) * M := by
      rw [← integral_finsetSum _ hIntegrable]
      change (∫ β in I, ∑ a ∈ reducedNumerators Q, ‖gaussArcExpansion (fun χ => v χ β) a‖ ^ 2) ≤ _
      simp_rw [gaussArcExpansion_squareSum, integral_const_mul]
      rw [integral_finsetSum _ (fun χ _ => (hInt (χ⁻¹ : DirichletCharacter ℂ Q)).const_mul _)]
      simp_rw [integral_const_mul]
      calc
        _ ≤ (Q.totient : ℝ)⁻¹ *
              (∑ χ : DirichletCharacter ℂ Q, ‖characterGauss χ‖ ^ 2 * M) := by
            apply mul_le_mul_of_nonneg_left _ (by positivity)
            exact Finset.sum_le_sum (fun χ _ => mul_le_mul_of_nonneg_left (hMean χ⁻¹) (sq_nonneg _))
        _ = _ := by
            rw [← Finset.sum_mul, characterGauss_squareSum]
            have hφ : (Q.totient : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.totient_pos.mpr (NeZero.pos Q)).ne'
            field_simp [hφ]
    have hLift := sum_reducedNumerators_mod_le hq hQ (fun a => ∫ β in I, ‖E a β‖ ^ 2)
      (fun _ _ => integral_nonneg (fun _ => sq_nonneg _))
    calc
      _ = ∑ a ∈ reducedNumerators q, ∫ β in I, ‖E (a % Q) β‖ ^ 2 := by simp only [E, gaussArcExpansion_mod]
      _ ≤ (q / Q : ℕ) * (∑ a ∈ reducedNumerators Q, ∫ β in I, ‖E a β‖ ^ 2) := hLift
      _ ≤ (q / Q : ℕ) * ((Q.totient : ℝ) * M) := mul_le_mul_of_nonneg_left hParseval (by positivity)
      _ ≤ (q : ℝ) * M := by
        rw [← mul_assoc]
        apply mul_le_mul_of_nonneg_right _ hM
        exact_mod_cast (Nat.mul_le_mul_left (q / Q) (Nat.totient_le Q)).trans_eq (Nat.div_mul_cancel hQ)
/-- A continuous function is integrable over each dyadic arc band. -/
private theorem arcBand_integrableOn_continuous {E : Type*}
    [NormedAddCommGroup E] {f : ℝ → E} (hf : Continuous f) (x : Scale) (H : ℝ) :
    IntegrableOn f (arcBand x H) :=
  hf.integrableOn_Icc.mono_set (fun _β hβ => abs_le.mp hβ.1)
/-- Bound a perturbed signal's band mean square using the original mean square and a uniform squared error. -/
private theorem integral_arcBand_norm_sq_le_of_perturbation (x : Scale) {H W : ℝ} (hH : 0 ≤ H)
    (hW : 0 ≤ W) {f g : ℝ → ℂ} (hg : IntegrableOn (fun β => ‖g β‖ ^ 2) (arcBand x H))
    (h : ∀ β ∈ arcBand x H, ‖f β‖ ^ 2 ≤ 2 * (‖g β‖ ^ 2 + W)) :
    (∫ β in arcBand x H, ‖f β‖ ^ 2) ≤
      2 * ((∫ β in arcBand x H, ‖g β‖ ^ 2) + (4 * H / x.X) * W) := by
  let I := arcBand x H
  have hConst : IntegrableOn (fun _ : ℝ => W) I := integrableOn_const (arcBand_volume_ne_top x H)
  have hBound := integral_mono_of_nonneg
    (Filter.Eventually.of_forall fun β : ℝ => sq_nonneg ‖f β‖)
    ((hg.add hConst).const_mul 2)
    ((ae_restrict_mem (measurableSet_arcBand x H)).mono h)
  change (∫ β in I, ‖f β‖ ^ 2) ≤ ∫ β in I, (2 : ℝ) * (‖g β‖ ^ 2 + W) at hBound
  rw [integral_const_mul, integral_add hg hConst, setIntegral_const, smul_eq_mul] at hBound
  exact hBound.trans (by gcongr; exact arcBand_measureReal_le x hH)
/-- Uniformly bound the damped nonunit Mangoldt mass by a constant times √X log(2X). -/
private theorem mangoldtNonunitMass_le_scale (x : Scale) (q : ℕ) [NeZero q]
    (hq : (q : ℝ) ≤ 2 * x.X) :
    mangoldtNonunitMass x q ≤ 3 * Real.exp 1 * Real.sqrt x.X * x.log := by
  have hq₀ : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  exact (mangoldtNonunitMass_le x q).trans (mul_le_mul_of_nonneg_left (Real.log_le_log hq₀ hq) (by positivity))

/-- The centered character estimate holds for every modulus up to twice the scale. -/
theorem centeredTwistedMangoldt_bandBounds (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, ∃ B : ℕ, 0 < C ∧
      ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (H : ℝ),
        32 ≤ x.X → (q : ℝ) ≤ 2 * x.X → 1 ≤ H →
        (∀ β ∈ arcBand x H, ‖centeredTwistedMangoldt x χ β‖ ^ 2 ≤ C * x.X * H * x.log ^ B) ∧
        (∫ β in arcBand x H, ‖centeredTwistedMangoldt x χ β‖ ^ 2) ≤ C * H * x.log ^ B := by
  obtain ⟨A, B, hA, hprim⟩ := centeredTwistedMangoldt_primitive_bandBounds hGRH
  let K := 3 * Real.exp 1
  let C := 2 * (A + 4 * K ^ 2)
  let M := max B 2
  refine ⟨C, M, by dsimp only [C]; positivity, ?_⟩
  intro x q _ χ H hx hq hH
  let hc : NeZero χ.conductor := ⟨χ.conductor_ne_zero⟩
  let ψ := χ.primitiveCharacter
  let W := K ^ 2 * x.X * x.log ^ 2
  have hx₀ : 0 < x.X := by linarith only [x.two_le]
  have hH₀ : 0 ≤ H := zero_le_one.trans hH
  have hL := one_le_scale_log x
  have hW₀ : 0 ≤ W := by dsimp only [W]; positivity
  have hq' : (χ.conductor : ℝ) ≤ 2 * x.X := by
    have ht : (χ.conductor : ℝ) ≤ q := by
      exact_mod_cast Nat.le_of_dvd (NeZero.pos q) χ.conductor_dvd_level
    exact ht.trans hq
  obtain ⟨hPrimPoint, hPrimMean⟩ := hprim x χ.conductor ψ H hx hq' χ.primitiveCharacter_isPrimitive hH
  have hcompare (β : ℝ) (_hβ : β ∈ arcBand x H) :
      ‖centeredTwistedMangoldt x χ β‖ ^ 2 ≤ 2 * (‖centeredTwistedMangoldt x ψ β‖ ^ 2 + W) := by
    have hm : ‖centeredTwistedMangoldt x χ β - centeredTwistedMangoldt x ψ β‖ ≤
        K * Real.sqrt x.X * x.log :=
      (norm_centeredTwistedMangoldt_sub_primitive_le x q χ β).trans (mangoldtNonunitMass_le_scale x q hq)
    have hm' := pow_le_pow_left₀ (norm_nonneg _) hm 2
    rw [mul_pow, mul_pow, Real.sq_sqrt hx₀.le] at hm'
    conv_lhs => rw [show centeredTwistedMangoldt x χ β = centeredTwistedMangoldt x ψ β +
      (centeredTwistedMangoldt x χ β - centeredTwistedMangoldt x ψ β) by abel]
    exact (norm_add_sq_le_two _ _).trans
      (mul_le_mul_of_nonneg_left (add_le_add le_rfl hm') (by norm_num))
  have hWB : x.log ^ B ≤ x.log ^ M := pow_le_pow_right₀ hL (le_max_left _ _)
  have hW₂ : x.log ^ 2 ≤ x.log ^ M := pow_le_pow_right₀ hL (le_max_right _ _)
  constructor
  · intro β hβ
    have hprim' := (hPrimPoint β hβ).trans (mul_le_mul_of_nonneg_left hWB
      (by positivity : 0 ≤ A * x.X * H))
    have hrem' : W ≤ K ^ 2 * x.X * H * x.log ^ M := by
      calc
        _ ≤ K ^ 2 * x.X * x.log ^ M := mul_le_mul_of_nonneg_left hW₂ (by positivity)
        _ ≤ K ^ 2 * x.X * x.log ^ M * H := le_mul_of_one_le_right (by positivity) hH
        _ = _ := by ring
    dsimp only [C]
    refine (hcompare β hβ).trans ?_
    nlinarith only [hprim', hrem', show 0 ≤ K ^ 2 * x.X * H * x.log ^ M by positivity]
  · have hInt : IntegrableOn (fun β => ‖centeredTwistedMangoldt x ψ β‖ ^ 2) (arcBand x H) :=
      arcBand_integrableOn_continuous ((continuous_centeredTwistedMangoldt x ψ).norm.pow 2) x H
    have hi := integral_arcBand_norm_sq_le_of_perturbation x hH₀ hW₀ hInt hcompare
    have hprim' := hPrimMean.trans (mul_le_mul_of_nonneg_left hWB (by positivity : 0 ≤ A * H))
    have hrem' : (4 * H / x.X) * W ≤ 4 * K ^ 2 * H * x.log ^ M := by
      calc
        _ = 4 * K ^ 2 * H * x.log ^ 2 := by dsimp only [W]; field_simp [hx₀.ne']
        _ ≤ _ := mul_le_mul_of_nonneg_left hW₂ (by positivity)
    dsimp only [C]
    exact hi.trans (by linarith only [hprim', hrem'])

set_option maxHeartbeats 1100000 in
/-- Bound the pointwise and reduced-numerator mean-square errors of the Mangoldt arc approximation on a dyadic band. -/ theorem mangoldt_arcError_bandBounds (hGRH : DirichletLZerosOnLine) :
    ∃ C : ℝ, ∃ B : ℕ, 0 < C ∧
      ∀ (x : Scale) (q : ℕ) [NeZero q] (H : ℝ),
        32 ≤ x.X → (q : ℝ) ≤ 2 * x.X → 1 ≤ H →
        (∀ a ∈ reducedNumerators q, ∀ β ∈ arcBand x H,
          ‖arcError (smoothedMangoldt x) (mangoldtReference x) q a β‖ ^ 2 ≤
            C * x.X * q * H * x.log ^ B) ∧
        (∑ a ∈ reducedNumerators q, ∫ β in arcBand x H,
          ‖arcError (smoothedMangoldt x) (mangoldtReference x) q a β‖ ^ 2) ≤
            C * q * H * x.log ^ B := by
  obtain ⟨A, B, hA, hχ⟩ := centeredTwistedMangoldt_bandBounds hGRH
  let K := 3 * Real.exp 1
  let C := 2 * (A + 4 * K ^ 2)
  let M := max B 2
  refine ⟨C, M, by dsimp only [C]; positivity, ?_⟩
  intro x q _ H hx hq hH
  let I := arcBand x H
  let W := K ^ 2 * x.X * x.log ^ 2
  let G (a : ℕ) (β : ℝ) :=
    gaussArcExpansion (fun χ : DirichletCharacter ℂ q => centeredTwistedMangoldt x χ β) a
  let E := arcError (smoothedMangoldt x) (mangoldtReference x) q
  have hx₀ : 0 < x.X := by linarith only [x.two_le]
  have hH₀ : 0 ≤ H := zero_le_one.trans hH
  have hq₁ : (1 : ℝ) ≤ q := by exact_mod_cast NeZero.pos q
  have hφ : (0 : ℝ) < q.totient := by exact_mod_cast (Nat.totient_pos.mpr (NeZero.pos q))
  have hφq : (q.totient : ℝ) ≤ q := by exact_mod_cast Nat.totient_le q
  have hL := one_le_scale_log x
  have hW₀ : 0 ≤ W := by dsimp only [W]; positivity
  have hWB : x.log ^ B ≤ x.log ^ M := pow_le_pow_right₀ hL (le_max_left _ _)
  have hW₂ : x.log ^ 2 ≤ x.log ^ M := pow_le_pow_right₀ hL (le_max_right _ _)
  have hcop (a : ℕ) (ha : a ∈ reducedNumerators q) : a.Coprime q := (Finset.mem_filter.mp ha).2
  have hcompare (a : ℕ) (ha : a ∈ reducedNumerators q) (β : ℝ) (_hβ : β ∈ I) :
      ‖E a β‖ ^ 2 ≤ 2 * (‖G a β‖ ^ 2 + W) := by
    have hm : ‖mangoldtNonunitSum x q a β‖ ≤ K * Real.sqrt x.X * x.log :=
      (norm_mangoldtNonunitSum_le x q a β).trans (mangoldtNonunitMass_le_scale x q hq)
    have hm' := pow_le_pow_left₀ (norm_nonneg _) hm 2
    rw [mul_pow, mul_pow, Real.sq_sqrt hx₀.le] at hm'
    dsimp only [E]
    rw [mangoldt_arcError_eq_gaussArcExpansion_add_nonunit x q a (hcop a ha) β]
    exact (norm_add_sq_le_two _ _).trans
      (mul_le_mul_of_nonneg_left (add_le_add le_rfl hm') (by norm_num))
  have hcard : Fintype.card (DirichletCharacter ℂ q) = q.totient := by
    rw [← Nat.card_eq_fintype_card]
    exact DirichletCharacter.card_eq_totient_of_hasEnoughRootsOfUnity ℂ q
  constructor
  · intro a ha β hβ
    have hχPoint (χ : DirichletCharacter ℂ q) :
        ‖centeredTwistedMangoldt x χ β‖ ^ 2 ≤ A * x.X * H * x.log ^ B :=
      (hχ x q χ H hx hq hH).1 β hβ
    have hv : ‖G a β‖ ^ 2 ≤ A * x.X * (q : ℝ) * H * x.log ^ M := by
      calc
        _ ≤ ∑ χ : DirichletCharacter ℂ q, ‖centeredTwistedMangoldt x (χ⁻¹) β‖ ^ 2 :=
          gaussArcExpansion_square_le (fun χ : DirichletCharacter ℂ q => centeredTwistedMangoldt x χ β) a (hcop a ha)
        _ ≤ ∑ _χ : DirichletCharacter ℂ q, A * x.X * H * x.log ^ B :=
          Finset.sum_le_sum (fun χ _ => hχPoint χ⁻¹)
        _ = (q.totient : ℝ) * (A * x.X * H * x.log ^ B) := by
          rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hcard]
        _ ≤ (q : ℝ) * (A * x.X * H * x.log ^ M) :=
          mul_le_mul hφq (mul_le_mul_of_nonneg_left hWB (by positivity)) (by positivity) (by positivity)
        _ = _ := by ring
    have hrem : W ≤ K ^ 2 * x.X * (q : ℝ) * H * x.log ^ M := by
      calc
        _ ≤ K ^ 2 * x.X * x.log ^ M := mul_le_mul_of_nonneg_left hW₂ (by positivity)
        _ ≤ K ^ 2 * x.X * x.log ^ M * ((q : ℝ) * H) := le_mul_of_one_le_right (by positivity)
          (one_le_mul_of_one_le_of_one_le hq₁ hH)
        _ = _ := by ring
    refine (hcompare a ha β hβ).trans ?_
    dsimp only [C]
    nlinarith only [hv, hrem, show 0 ≤ K ^ 2 * x.X * (q : ℝ) * H * x.log ^ M by positivity]
  · have hGInt (a : ℕ) : IntegrableOn (fun β => ‖G a β‖ ^ 2) I := by
      have hGC : Continuous (G a) := by
        unfold G gaussArcExpansion
        apply continuous_const.mul
        exact continuous_finsetSum _ (fun χ _ => continuous_const.mul (continuous_centeredTwistedMangoldt x χ⁻¹))
      exact arcBand_integrableOn_continuous (hGC.norm.pow 2) x H
    have hCoeffInt (χ : DirichletCharacter ℂ q) :
        IntegrableOn (fun β => ‖characterGauss χ‖ ^ 2 *
          ‖centeredTwistedMangoldt x (χ⁻¹) β‖ ^ 2) I :=
      (arcBand_integrableOn_continuous ((continuous_centeredTwistedMangoldt x χ⁻¹).norm.pow 2) x H).const_mul _
    have hv : (∑ a ∈ reducedNumerators q, ∫ β in I, ‖G a β‖ ^ 2) ≤
        (q.totient : ℝ) * (A * H * x.log ^ M) := by
      rw [← integral_finsetSum _ (fun a _ => hGInt a)]
      have hParseval (β : ℝ) : (∑ a ∈ reducedNumerators q, ‖G a β‖ ^ 2) =
          (q.totient : ℝ)⁻¹ * ∑ χ : DirichletCharacter ℂ q, ‖characterGauss χ‖ ^ 2 *
            ‖centeredTwistedMangoldt x (χ⁻¹) β‖ ^ 2 := gaussArcExpansion_squareSum _
      simp_rw [hParseval, integral_const_mul]
      rw [integral_finsetSum _ (fun χ _ => hCoeffInt χ)]
      simp_rw [integral_const_mul]
      calc
        _ ≤ (q.totient : ℝ)⁻¹ *
            ∑ χ : DirichletCharacter ℂ q, ‖characterGauss χ‖ ^ 2 * (A * H * x.log ^ M) :=
          mul_le_mul_of_nonneg_left (Finset.sum_le_sum (fun χ _ =>
            mul_le_mul_of_nonneg_left ((hχ x q (χ⁻¹) H hx hq hH).2.trans
              (mul_le_mul_of_nonneg_left hWB (by positivity : 0 ≤ A * H))) (sq_nonneg _))) (by positivity)
        _ = _ := by
          rw [← Finset.sum_mul, characterGauss_squareSum q]
          field_simp [hφ.ne']
    have hrem : (4 * H / x.X) * W ≤ 4 * K ^ 2 * H * x.log ^ M := by
      calc
        _ = 4 * K ^ 2 * H * x.log ^ 2 := by dsimp only [W]; field_simp [hx₀.ne']
        _ ≤ _ := mul_le_mul_of_nonneg_left hW₂ (by positivity)
    change (∑ a ∈ reducedNumerators q, ∫ β in I, ‖E a β‖ ^ 2) ≤ _
    calc
      _ ≤ ∑ a ∈ reducedNumerators q, 2 * ((∫ β in I, ‖G a β‖ ^ 2) + (4 * H / x.X) * W) :=
        Finset.sum_le_sum (fun a ha =>
          integral_arcBand_norm_sq_le_of_perturbation x hH₀ hW₀ (hGInt a) (hcompare a ha))
      _ = 2 * ((∑ a ∈ reducedNumerators q, ∫ β in I, ‖G a β‖ ^ 2) +
          (q.totient : ℝ) * ((4 * H / x.X) * W)) := by
        rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, reducedNumerators_card]
      _ ≤ 2 * ((q.totient : ℝ) * (A * H * x.log ^ M) +
          (q.totient : ℝ) * (4 * K ^ 2 * H * x.log ^ M)) := by
        exact mul_le_mul_of_nonneg_left (add_le_add hv (mul_le_mul_of_nonneg_left hrem hφ.le)) (by norm_num)
      _ = C * (q.totient : ℝ) * H * x.log ^ M := by dsimp only [C]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left hφq (by dsimp only [C]; positivity)) hH₀) (by positivity)
/-- Bound a nonzero modulus by its totient times its number of divisors. -/
private theorem modulus_le_totient_mul_divisorCount (q : ℕ) (hq : q ≠ 0) :
    q ≤ q.totient * q.divisors.card := by
  have hφ : q.totient = ∏ p ∈ q.primeFactors, p ^ (q.factorization p - 1) * (p - 1) := by
    rw [Nat.totient_eq_prod_factorization hq, Nat.prod_primeFactors_prod_factorization]
    rfl
  rw [hφ, Nat.card_divisors hq, ← Finset.prod_mul_distrib]
  calc
    q = ∏ p ∈ q.primeFactors, p ^ q.factorization p := Nat.prod_primeFactors_pow_factorization hq
    _ ≤ ∏ p ∈ q.primeFactors, p ^ (q.factorization p - 1) * (p - 1) * (q.factorization p + 1) := by
      refine Finset.prod_le_prod fun p hp => ?_
      have hp' := Nat.prime_of_mem_primeFactors hp
      have hp₂ := hp'.two_le
      have hk := hp'.factorization_pos_of_dvd hq (Nat.dvd_of_mem_primeFactors hp)
      have hb : p ≤ (p - 1) * (q.factorization p + 1) :=
        (show p ≤ (p - 1) * 2 by omega).trans (Nat.mul_le_mul_left _ (by omega))
      rw [mul_assoc]
      calc
        p ^ q.factorization p = p ^ (q.factorization p - 1) * p := by
          rw [← pow_succ, Nat.sub_add_cancel (by omega)]
        _ ≤ _ := Nat.mul_le_mul_left _ hb
/-- Bound the Mangoldt reference on a dyadic band in terms of its denominator and height. -/
private theorem mangoldtReference_bandBounds (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (q : ℕ) (H β : ℝ),
      1 ≤ q → (q : ℝ) ≤ 2 * x.X → 1 ≤ H → β ∈ arcBand x H →
      ‖mangoldtReference x q β‖ ≤ C * x.X ^ (1 + ε) / ((q : ℝ) * H) := by
  obtain ⟨D, hD, hDiv⟩ := TauCeti.exists_pos_card_divisors_le_rpow hε
  refine ⟨2 * D * (2 : ℝ) ^ ε, by positivity, ?_⟩
  intro x q H β hq hqX hH hβ
  have hx₀ : 0 < x.X := by linarith only [x.two_le]
  have hq₀ : 0 < q := Nat.succ_le_iff.mp hq
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq₀
  have hφ : (0 : ℝ) < q.totient := by exact_mod_cast (Nat.totient_pos.mpr hq₀)
  have hH₀ : 0 < H := zero_lt_one.trans_le hH
  have hN : (q : ℝ) ≤ (q.totient : ℝ) * q.divisors.card := by
    exact_mod_cast modulus_le_totient_mul_divisorCount q hq₀.ne'
  have hInv : (q.totient : ℝ)⁻¹ ≤ D * (q : ℝ) ^ ε / q := by
    calc
      _ = ((q : ℝ) / (q.totient : ℝ)) / q := by field_simp [hqR.ne', hφ.ne']
      _ ≤ _ := by
        apply div_le_div_of_nonneg_right _ hqR.le
        apply (div_le_iff₀ hφ).mpr
        rw [mul_comm]
        exact hN.trans (mul_le_mul_of_nonneg_left (hDiv q) hφ.le)
  have hZ : ‖laplaceZ x β‖⁻¹ ≤ 2 * x.X / H := by
    have hi := (laplaceZ_norm_bounds x β).1
    have hbase : H / (2 * x.X) ≤ ‖laplaceZ x β‖ :=
      (div_le_div_of_nonneg_right hβ.2.1 (by positivity)).trans hi
    simpa only [inv_div] using inv_anti₀ (by positivity : 0 < H / (2 * x.X)) hbase
  have hμ : ‖((μ q : ℤ) : ℂ)‖ ≤ 1 := by
    exact_mod_cast ArithmeticFunction.abs_moebius_le_one (n := q)
  have hpow : (q : ℝ) ^ ε ≤ (2 : ℝ) ^ ε * x.X ^ ε := by
    rw [← Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 2) hx₀.le]
    exact Real.rpow_le_rpow hqR.le hqX hε.le
  unfold mangoldtReference gaussPrincipal
  rw [norm_div, norm_div, Complex.norm_natCast]
  calc
    _ = ‖((μ q : ℤ) : ℂ)‖ * (q.totient : ℝ)⁻¹ * ‖laplaceZ x β‖⁻¹ := by simp only [div_eq_mul_inv]
    _ ≤ (1 * (D * (q : ℝ) ^ ε / q)) * (2 * x.X / H) :=
      mul_le_mul (mul_le_mul hμ hInv (inv_nonneg.mpr hφ.le) zero_le_one) hZ (by positivity) (by positivity)
    _ ≤ (1 * (D * ((2 : ℝ) ^ ε * x.X ^ ε) / q)) * (2 * x.X / H) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
        (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hpow hD.le) hqR.le) zero_le_one) (by positivity)
    _ = _ := by
      rw [Real.rpow_add hx₀, Real.rpow_one]
      field_simp [hqR.ne', hH₀.ne']
/-- Under Dirichlet GRH the damped Mangoldt signal and its reference satisfy the full rational-arc estimates. -/
theorem mangoldt_arcBounds (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      ArcBounds x (smoothedMangoldt x) (mangoldtReference x) ε C := by
  obtain ⟨A, B, hA, hError⟩ := mangoldt_arcError_bandBounds hGRH
  obtain ⟨D, hD, hRef⟩ := mangoldtReference_bandBounds ε hε
  obtain ⟨Y, hY, hlog⟩ := Scale.eventually_log_pow_le_rpow B ε hε
  refine ⟨max A D, max 32 Y, hA.trans_le (le_max_left _ _), hY.trans (le_max_right _ _), ?_⟩
  intro x hx q H hq hqX hH
  let hqNe : NeZero q := ⟨(Nat.succ_le_iff.mp hq).ne'⟩
  have hx₀ : 0 < x.X := by linarith only [x.two_le]
  have hH₀ : 0 < H := zero_lt_one.trans_le hH
  have hq₀ : (0 : ℝ) < q := by exact_mod_cast Nat.succ_le_iff.mp hq
  have hAmax : A ≤ max A D := le_max_left _ _
  have hDmax : D ≤ max A D := le_max_right _ _
  have hL := one_le_scale_log x
  have hlog' := hlog x ((le_max_right 32 Y).trans hx)
  obtain ⟨hPoint, hMean⟩ := hError x q H ((le_max_left 32 Y).trans hx) hqX hH
  refine ⟨?_, ?_, ?_⟩
  · intro β hβ
    exact (hRef x q H β hq hqX hH hβ).trans (by gcongr)
  · intro a ha β hβ
    refine (hPoint a ha β hβ).trans ?_
    rw [Real.rpow_add hx₀ 1 ε, Real.rpow_one]
    calc
      _ ≤ (max A D) * x.X * q * H * x.X ^ ε := by gcongr
      _ = _ := by ring
  · refine hMean.trans ?_
    calc
      _ ≤ (max A D) * q * H * x.X ^ ε := by gcongr
      _ = _ := by ring

/- Archived historical estimate. theorem quartic_arcBounds (hGRH : DirichletLZerosOnLine) (s : Savings) (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      ArcBounds x (quarticPrimeSum x s) (quarticReference x s) ε C := by
  sorry -/

/- Archived historical estimate. /-- (A2) is used below a prime-coordinate scale, so all four coordinates are units. -/
theorem quarticReference_continuous (hGRH : DirichletLZerosOnLine)
    (s : Savings) (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale) (q : ℕ) (β : ℝ), X₀ ≤ x.X →
      1 ≤ q → (q : ℝ) < x.L0 s → |β| ≤ 1 →
      ‖quarticReference x s q β + gaussPrincipal q * densityTransform x s β‖ ≤
        C * x.X ^ (1 - s.lowerPrimeExponent / 2 + ε) / ((q : ℝ) * (1 + x.X * |β|)) := by
  sorry -/

/-- A circle sum and its local reference on reduced rational arcs. -/
structure ArcSignal where
  value : Scale → Circle → ℂ
  reference : Scale → ℕ → ℝ → ℂ
  continuous_value : ∀ x, Continuous (value x)
  measurable_reference : ∀ x q, Measurable (reference x q)

namespace ArcSignal
/-- A signal and its reference satisfy the rational-arc bounds eventually for every positive exponent loss. -/
def HasArcBounds (f : ArcSignal) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
    ArcBounds x (f.value x) (f.reference x) ε C
/-- Subtract both the circle values and the local references of two arc signals. -/
def sub (f g : ArcSignal) : ArcSignal where
  value x θ := f.value x θ - g.value x θ
  reference x q β := f.reference x q β - g.reference x q β
  continuous_value x := (f.continuous_value x).sub (g.continuous_value x)
  measurable_reference x q := (f.measurable_reference x q).sub (g.measurable_reference x q)
/-- Negate both the circle values and the local reference of an arc signal. -/
def neg (f : ArcSignal) : ArcSignal where
  value x θ := -f.value x θ
  reference x q β := -f.reference x q β
  continuous_value x := (f.continuous_value x).neg
  measurable_reference x q := (f.measurable_reference x q).neg
/-- Negating an arc signal preserves its rational-arc bounds. -/
theorem HasArcBounds.neg {f : ArcSignal} (hf : f.HasArcBounds) : f.neg.HasArcBounds := by
  intro ε hε
  obtain ⟨C, X₀, hC, hX₀, h⟩ := hf ε hε
  refine ⟨C, X₀, hC, hX₀, fun x hx q H hq hqX hH => ?_⟩
  have he (a : ℕ) (β : ℝ) : arcError (f.neg.value x) (f.neg.reference x) q a β =
      -arcError (f.value x) (f.reference x) q a β := by
    dsimp [ArcSignal.neg, arcError]
    ring
  simp only [he]
  simpa only [ArcSignal.neg, norm_neg] using h x hx q H hq hqX hH
/-- Subtract two arc signals with rational-arc bounds to obtain a signal satisfying the same estimates. -/
theorem HasArcBounds.sub {f g : ArcSignal} (hf : f.HasArcBounds) (hg : g.HasArcBounds) :
    (f.sub g).HasArcBounds := by
  intro ε hε
  obtain ⟨A, XA, hA, hXA, hF⟩ := hf ε hε
  obtain ⟨B, XB, hB, _, hG⟩ := hg ε hε
  refine ⟨2 * (A + B), max XA XB, by positivity, hXA.trans (le_max_left _ _), ?_⟩
  intro x hx q H hq hqX hH
  let I := arcBand x H
  have hX : 0 < x.X := by linarith [x.two_le]
  have hA' := hF x ((le_max_left _ _).trans hx) q H hq hqX hH
  have hB' := hG x ((le_max_right _ _).trans hx) q H hq hqX hH
  have hpoint (a : ℕ) (β : ℝ) :
      ‖arcError ((f.sub g).value x) ((f.sub g).reference x) q a β‖ ^ 2 ≤
        2 * (‖arcError (f.value x) (f.reference x) q a β‖ ^ 2 +
          ‖arcError (g.value x) (g.reference x) q a β‖ ^ 2) := by
    let u := arcError (f.value x) (f.reference x) q a β
    let v := arcError (g.value x) (g.reference x) q a β
    have heq : arcError ((f.sub g).value x) ((f.sub g).reference x) q a β = u - v := by
      dsimp [ArcSignal.sub, arcError, u, v]
      ring
    rw [heq]
    exact (pow_le_pow_left₀ (norm_nonneg _) (norm_sub_le u v) 2).trans
      (by nlinarith only [sq_nonneg (‖u‖ - ‖v‖)])
  refine ⟨?_, ?_, ?_⟩
  · intro β hβ
    change ‖f.reference x q β - g.reference x q β‖ ≤ _
    refine (norm_sub_le _ _).trans ((add_le_add (hA'.1 β hβ) (hB'.1 β hβ)).trans ?_)
    rw [← add_div, ← add_mul]
    gcongr
    linarith
  · intro a ha β hβ
    refine (hpoint a β).trans ?_
    have h := add_le_add (hA'.2.1 a ha β hβ) (hB'.2.1 a ha β hβ)
    nlinarith only [h]
  · have hfinite : volume I ≠ ⊤ :=
      ne_top_of_le_ne_top (by simp [Real.volume_Icc] : volume (Set.Icc (-1 : ℝ) 1) ≠ ⊤)
        (measure_mono (fun β hβ => abs_le.mp hβ.1))
    have hInt (F : ArcSignal) (C : ℝ) (a : ℕ)
        (hsup : ∀ β ∈ I, ‖arcError (F.value x) (F.reference x) q a β‖ ^ 2 ≤ C) :
        IntegrableOn (fun β => ‖arcError (F.value x) (F.reference x) q a β‖ ^ 2) I := by
      have hc : Continuous (arcPoint q a) :=
        continuous_const.add (AddCircle.continuous_mk' 1)
      have hm := (((F.continuous_value x).measurable.comp hc.measurable).sub
        (F.measurable_reference x q)).norm.pow_const 2
      refine (integrableOn_const (C := C) hfinite).mono' hm.aestronglyMeasurable ?_
      exact (ae_restrict_mem (measurableSet_arcBand x H)).mono (fun β hβ =>
        (Real.norm_of_nonneg (sq_nonneg ‖arcError (F.value x) (F.reference x) q a β‖)).symm ▸ hsup β hβ)
    let ef (a : ℕ) (β : ℝ) := ‖arcError (f.value x) (f.reference x) q a β‖ ^ 2
    let eg (a : ℕ) (β : ℝ) := ‖arcError (g.value x) (g.reference x) q a β‖ ^ 2
    have hfI (a) (ha : a ∈ reducedNumerators q) : IntegrableOn (ef a) I := hInt f _ a (hA'.2.1 a ha)
    have hgI (a) (ha : a ∈ reducedNumerators q) : IntegrableOn (eg a) I := hInt g _ a (hB'.2.1 a ha)
    calc
      _ ≤ ∑ a ∈ reducedNumerators q, 2 * ((∫ β in I, ef a β) + (∫ β in I, eg a β)) := by
        apply Finset.sum_le_sum
        intro a ha
        rw [← integral_add (hfI a ha) (hgI a ha), ← integral_const_mul]
        exact integral_mono_of_nonneg (Filter.Eventually.of_forall (fun _ => sq_nonneg _))
          (((hfI a ha).add (hgI a ha)).const_mul 2) (Filter.Eventually.of_forall (hpoint a))
      _ = 2 * ((∑ a ∈ reducedNumerators q, ∫ β in I, ef a β) +
          ∑ a ∈ reducedNumerators q, ∫ β in I, eg a β) := by
        rw [← Finset.mul_sum, Finset.sum_add_distrib]
      _ ≤ _ := by nlinarith only [add_le_add hA'.2.2 hB'.2.2]

end ArcSignal
/-- Package the damped Mangoldt sum with its principal reference as an arc signal. -/
def mangoldtSignal : ArcSignal where
  value := smoothedMangoldt
  reference := mangoldtReference
  continuous_value := continuous_smoothedMangoldt
  measurable_reference x q := (continuous_mangoldtReference x q).measurable
/-- Package the weighted quartic prime sum and its rational-arc reference as an arc signal. -/
def quarticSignal (s : Savings) : ArcSignal where
  value x := quarticPrimeSum x s
  reference x := quarticReference x s
  continuous_value x := continuous_quarticPrimeSum x s
  measurable_reference x := measurable_quarticReference x s

end LeanGoldbach
