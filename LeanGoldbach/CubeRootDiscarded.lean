/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCollisions

/-! The zero-residual and large row-gcd losses in the double-height window. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Residual size cutoff for collisions at a specified gcd and denominator scale. -/
def BilinearBox.collisionResidualBound (b : BilinearBox) (x : Scale) (g : ℕ) (γ η : ℝ) : ℝ :=
  20 * (b.M / (g : ℝ) ^ 2) * x.X ^ (max (-γ) (b.deficit x - 2 * γ) + η)
/-- Threshold for discarding rows with a large residual gcd in a dual-height layer. -/
def DualHeightLayer.collisionRowGcdCutoff {p : DualHeightParameters} (l : DualHeightLayer p)
    (x : Scale) (b : BilinearBox) (γ : ℝ) : ℝ :=
  x.X ^ (max 0 (p.delta + min l.a l.b - l.b + max (-γ) (b.deficit x - 2 * γ) - 2 * b.deficit x) + p.sigma / 4)

namespace DualHeightSamples

set_option maxHeartbeats 950000 in
/-- The discarded pairs have a fixed saving after the weighted Cauchy–Schwarz sum over divisors. -/
theorem has_discardedPairs_bound (p : DualHeightParameters) {η : ℝ} (hη : 0 < η)
    (hησ : η ≤ p.sigma / 100) (C₁ : ℝ) (hC₁ : 0 < C₁) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type*} (S : DualHeightSamples x p ι) (b : BilinearBox) (γ : ℝ),
        X₀ ≤ x.X → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
        DualHeightSampleBound S η C₁ → b.productScale ≤ x.X * x.log ^ 2 → b.cubeRootWindow x p →
        (∑ g ∈ Icc 1 ⌊p.gcdCutoff x⌋₊, Real.sqrt (∑ i ∈ S.divisibleIndices g, ∑ j ∈ S.divisibleIndices g,
          ((S.discardedPairs b g (b.collisionResidualBound x g γ η) (S.layer.collisionRowGcdCutoff x b γ) i j).card : ℝ))) ≤
            C * S.indices.card * (x.dualHeight S.layer.a / b.P) * x.X ^ (-p.sigma / 16) := by
  classical
  have hη' : η ≤ p.sigma / 4 := by linarith only [hησ, p.sigma_pos]
  obtain ⟨XShort, hXShort, hShort⟩ := has_shortLength_below_denominatorBlock p hη hη' C₁ hC₁
  obtain ⟨XLog, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 2 η hη
  obtain ⟨A, hA, hDivLayers⟩ := has_sum_divisibleIndices_card_le hη
  obtain ⟨D, hD, hDiv⟩ := TauCeti.exists_pos_card_divisors_le_rpow hη
  let C := 8 * A * (C₁ + 1) * (1 + 40 * D)
  have hC : 0 < C := by dsimp [C]; positivity
  refine ⟨Real.sqrt C, max XShort (max XLog (Real.exp 1)), Real.sqrt_pos_of_pos hC,
    hXShort.trans (le_max_left _ _), ?_⟩
  intro x ι S b γ hx hBlock hR hFold hProduct hWindow
  let u := min S.layer.a S.layer.b
  let s := b.deficit x
  let v := max (-γ) (s - 2 * γ)
  let r₀ := max 0 (p.delta + u - S.layer.b + v - 2 * s)
  let G := S.layer.collisionRowGcdCutoff x b γ
  let B (g : ℕ) := b.collisionResidualBound x g γ η
  let I := Icc 1 ⌊p.gcdCutoff x⌋₊
  let U := ⌈C₁ * x.X ^ (u + η)⌉₊
  let R : ℝ := S.indices.card
  let H := x.dualHeight S.layer.a
  let F := (C₁ + 1) * x.X ^ (u + η)
  let T := 4 * b.M * F * (1 + 40 * D * (b.M / G) * x.X ^ (v + 2 * η))
  let cnt (g : ℕ) : ℝ := ∑ i ∈ S.divisibleIndices g, ∑ j ∈ S.divisibleIndices g,
    ((S.discardedPairs b g (B g) G i j).card : ℝ)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hM : 0 < b.M := zero_lt_one.trans_le b.one_le_M
  have hG : 0 < G := Real.rpow_pos_of_pos hX _
  have hF : 0 ≤ F := mul_nonneg (by positivity) (Real.rpow_nonneg hX.le _)
  have hT : 0 ≤ T := by dsimp only [T]; positivity
  have hR₀ : 0 ≤ R := Nat.cast_nonneg _
  have hH : 0 ≤ H := (x.dualHeight_pos _).le
  have hShort' := hShort x S b γ ((le_max_left _ _).trans hx) hBlock hR hFold hWindow
  have hLogPow := hLog x ((le_max_left XLog _).trans ((le_max_right XShort _).trans hx))
  have hLog₁ : 1 ≤ x.log := by
    have h := (le_max_right XLog _).trans ((le_max_right XShort _).trans hx)
    unfold Scale.log
    simpa only [Real.log_exp] using Real.log_le_log (Real.exp_pos 1) (by linarith : Real.exp 1 ≤ 2 * x.X)
  have hU : (U : ℝ) ≤ F := by
    have hceil := Nat.ceil_lt_add_one (mul_nonneg hC₁.le (Real.rpow_nonneg hX.le (u + η)))
    have h := Real.one_le_rpow hX₁ (add_nonneg (le_min S.layer.a_nonneg S.layer.b_nonneg) hη.le)
    dsimp only [U, F]
    rw [add_mul, one_mul]
    linarith only [hceil, h]
  have hFiber (q : ℕ) : (S.denominatorFiber q).card ≤ U := by
    exact_mod_cast (hFold.1 q).trans (Nat.le_ceil (C₁ * x.X ^ (u + η)))
  have hPos : (0 : ℝ) < S.indices.card := (Real.rpow_pos_of_pos hX _).trans_le hR
  obtain ⟨i, hi⟩ := Finset.card_pos.mp (Nat.cast_pos.mp hPos)
  have hMX : 2 * b.M ≤ x.X := by
    have hqX : (S.denominator i : ℝ) ≤ x.X :=
      (Nat.cast_le.mpr (mem_Icc.mp (S.dirichlet i hi).1).2).trans (x.D_le_sqrt.trans x.sqrt_le_X)
    linarith only [hShort', (hBlock i hi).1, hqX, hM]
  have hDiv' (m : ℕ) (hm : m ∈ b.shortIndices) (g : ℕ) : (((m / g).divisors).card : ℝ) ≤ D * x.X ^ η := by
    have h : ((m / g : ℕ) : ℝ) ≤ x.X := (Nat.cast_le.mpr (Nat.div_le_self _ _)).trans
      ((Nat.lt_ceil.mp (mem_Ico.mp hm).2).le.trans hMX)
    exact (hDiv _).trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (Nat.cast_nonneg _) h hη.le) hD.le)
  have hCount (g : ℕ) (hg : g ∈ I) : cnt g ≤ T * (((S.divisibleIndices g).card : ℝ) * (g : ℝ)⁻¹) := by
    have hg₀ : 0 < g := (mem_Icc.mp hg).1
    have hgR : (1 : ℝ) ≤ g := by exact_mod_cast hg₀
    have hB : 0 ≤ B g := by dsimp [B, BilinearBox.collisionResidualBound]; positivity
    have hRaw := S.discardedPairs_total_card_le b hg₀ hBlock hShort' hB hG
      (mul_nonneg hD.le (Real.rpow_nonneg hX.le _)) hFiber (fun i _ m hm => hDiv' m (mem_filter.mp hm).1 g)
    have hBound : D * x.X ^ η * (2 * B g / G) ≤ 40 * D * (b.M / G) * x.X ^ (v + 2 * η) := by
      have hBg : B g ≤ 20 * b.M * x.X ^ (v + η) := by
        dsimp only [B, BilinearBox.collisionResidualBound, v, s]
        refine mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left ?_ (by norm_num)) (Real.rpow_nonneg hX.le _)
        exact div_le_self hM.le (one_le_pow₀ hgR)
      calc
        _ ≤ D * x.X ^ η * (2 * (20 * b.M * x.X ^ (v + η)) / G) := by gcongr
        _ = _ := by
          rw [show v + 2 * η = η + (v + η) by ring, Real.rpow_add hX η (v + η)]
          ring
    calc
      _ ≤ 2 * ((S.divisibleIndices g).card : ℝ) *
          ((2 * b.M / (g : ℝ)) * (F * (1 + 40 * D * (b.M / G) * x.X ^ (v + 2 * η)))) := by
        refine hRaw.trans ?_
        gcongr
      _ = _ := by dsimp only [T]; ring
  have hHarmonic : (∑ g ∈ I, (g : ℝ)⁻¹) ≤ 2 * x.X ^ η := by
    have hg₁ : 1 ≤ p.gcdCutoff x := Real.one_le_rpow hX₁ (by linarith only [p.delta_ge, p.sigma_pos])
    have hgX : p.gcdCutoff x ≤ x.X := by
      rw [← Real.rpow_one x.X, DualHeightParameters.gcdCutoff]
      exact Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [p.sigma_gap, p.sigma_pos])
    have hLogCut : Real.log (p.gcdCutoff x) ≤ x.log :=
      Real.log_le_log (zero_lt_one.trans_le hg₁) (hgX.trans (by linarith))
    have hLogX : x.log ≤ x.X ^ η := (le_mul_of_one_le_right (zero_le_one.trans hLog₁) hLog₁).trans
      (by simpa only [pow_two] using hLogPow)
    calc
      _ = (harmonic ⌊p.gcdCutoff x⌋₊ : ℝ) := by
        simp only [I, harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast]
      _ ≤ 1 + Real.log (p.gcdCutoff x) := harmonic_floor_le_one_add_log _ hg₁
      _ ≤ _ := by linarith only [hLogCut, hLogX, Real.one_le_rpow hX₁ hη.le]
  have hCnt₀ (g : ℕ) : 0 ≤ cnt g := sum_nonneg (fun i _ => sum_nonneg fun j _ => Nat.cast_nonneg _)
  let f (g : ℕ) := Real.sqrt ((S.divisibleIndices g).card : ℝ)
  let w (g : ℕ) := Real.sqrt ((g : ℝ)⁻¹)
  have hTotal : (∑ g ∈ I, Real.sqrt (cnt g)) ^ 2 ≤ (2 * A * R) * (T * x.X ^ (2 * η)) := by
    have hPoint : (∑ g ∈ I, Real.sqrt (cnt g)) ≤ Real.sqrt T * ∑ g ∈ I, f g * w g := by
      rw [Finset.mul_sum]
      apply sum_le_sum
      intro g hg
      dsimp only [f, w]
      rw [← Real.sqrt_mul (Nat.cast_nonneg _), ← Real.sqrt_mul hT]
      exact Real.sqrt_le_sqrt (hCount g hg)
    have hCS := Finset.sum_mul_sq_le_sq_mul_sq I f w
    have hf (g : ℕ) : f g ^ 2 = ((S.divisibleIndices g).card : ℝ) := Real.sq_sqrt (Nat.cast_nonneg _)
    have hw (g : ℕ) : w g ^ 2 = (g : ℝ)⁻¹ := Real.sq_sqrt (inv_nonneg.mpr (Nat.cast_nonneg _))
    simp only [hf, hw] at hCS
    calc
      _ ≤ (Real.sqrt T * ∑ g ∈ I, f g * w g) ^ 2 :=
        pow_le_pow_left₀ (sum_nonneg fun g _ => Real.sqrt_nonneg _) hPoint _
      _ ≤ T * ((∑ g ∈ I, ((S.divisibleIndices g).card : ℝ)) * (∑ g ∈ I, (g : ℝ)⁻¹)) := by
        rw [mul_pow, Real.sq_sqrt hT]
        exact mul_le_mul_of_nonneg_left hCS hT
      _ ≤ T * ((A * R * x.X ^ η) * (2 * x.X ^ η)) := by
        apply mul_le_mul_of_nonneg_left _ hT
        exact mul_le_mul (hDivLayers x p S I) hHarmonic (sum_nonneg fun g _ => inv_nonneg.mpr (Nat.cast_nonneg _))
          (by positivity)
      _ = _ := by rw [show 2 * η = η + η by ring, Real.rpow_add hX η η]; ring
  have hProduct' : b.productScale ≤ x.X ^ (1 - s + η) := by
    rw [Real.rpow_add hX]
    exact (b.productScale_le_rpow x hLog₁ hProduct).trans
      (mul_le_mul_of_nonneg_left hLogPow (Real.rpow_nonneg hX.le _))
  have hY₂ : b.productScale ^ 2 ≤ x.X ^ (2 - 2 * s + 2 * η) := by
    have hh := pow_le_pow_left₀ (mul_nonneg hM.le hP.le) hProduct' 2
    rw [← Real.rpow_mul_natCast hX.le] at hh
    exact hh.trans_eq (congrArg (fun a : ℝ => x.X ^ a) (by push_cast; ring))
  have hPay : x.X ^ (2 - p.delta + S.layer.b) * x.X ^ (-p.sigma / 8) ≤
      R * H ^ 2 * x.X ^ (-p.sigma / 8) := by
    apply mul_le_mul_of_nonneg_right _ (Real.rpow_nonneg hX.le _)
    rw [← S.layer.sampleCutoff_mul_left_sq x]
    exact mul_le_mul_of_nonneg_right hR (sq_nonneg _)
  have hDiag : b.productScale ^ 2 / b.M * x.X ^ (u + 3 * η) ≤ R * H ^ 2 * x.X ^ (-p.sigma / 8) := by
    calc
      _ ≤ (x.X ^ (2 - 2 * s + 2 * η) / x.X ^ p.lower) * x.X ^ (u + 3 * η) := by
        gcongr
        exact hWindow.1
      _ = x.X ^ (2 - 2 * s + u + 5 * η - p.lower) := by
        rw [← Real.rpow_sub hX, ← Real.rpow_add hX]
        congr 1
        ring
      _ ≤ x.X ^ ((2 - p.delta + S.layer.b) + (-p.sigma / 8)) := by
        apply Real.rpow_le_rpow_of_exponent_le hX₁
        have hs : 0 ≤ s := le_max_left _ _
        unfold DualHeightParameters.lower
        linarith only [hs, hησ, p.delta_ge, p.sigma_pos, min_le_right S.layer.a S.layer.b]
      _ ≤ _ := (Real.rpow_add hX _ _).trans_le hPay
  have hHigh : b.productScale ^ 2 * x.X ^ (u + v + 5 * η) / G ≤ R * H ^ 2 * x.X ^ (-p.sigma / 8) := by
    calc
      _ ≤ x.X ^ (2 - 2 * s + 2 * η) * x.X ^ (u + v + 5 * η) / G := by gcongr
      _ = x.X ^ (2 - 2 * s + u + v + 7 * η - (r₀ + p.sigma / 4)) := by
        change _ / x.X ^ (r₀ + p.sigma / 4) = _
        rw [← Real.rpow_add hX, ← Real.rpow_sub hX]
        congr 1
        ring
      _ ≤ x.X ^ ((2 - p.delta + S.layer.b) + (-p.sigma / 8)) := by
        apply Real.rpow_le_rpow_of_exponent_le hX₁
        have hr₀ : p.delta + u - S.layer.b + v - 2 * s ≤ r₀ := le_max_right _ _
        linarith only [hr₀, hησ, p.sigma_pos]
      _ ≤ _ := (Real.rpow_add hX _ _).trans_le hPay
  have hEq : T * x.X ^ (2 * η) * b.P ^ 2 = 4 * (C₁ + 1) *
      (b.productScale ^ 2 / b.M * x.X ^ (u + 3 * η) + 40 * D * (b.productScale ^ 2 * x.X ^ (u + v + 5 * η) / G)) := by
    have hE₁ : x.X ^ (u + 3 * η) = x.X ^ (u + η) * x.X ^ (2 * η) := by
      rw [← Real.rpow_add hX]; congr 1; ring
    have hE₂ : x.X ^ (u + v + 5 * η) = x.X ^ (u + η) * x.X ^ (2 * η) * x.X ^ (v + 2 * η) := by
      rw [← Real.rpow_add hX, ← Real.rpow_add hX]; congr 1; ring
    rw [hE₁, hE₂]
    dsimp only [T, F, BilinearBox.productScale]
    field_simp [hM.ne', hG.ne']
  have hNormalize : T * x.X ^ (2 * η) * b.P ^ 2 ≤
      (4 * (C₁ + 1) * (1 + 40 * D)) * (R * H ^ 2 * x.X ^ (-p.sigma / 8)) := by
    rw [hEq]
    calc
      _ ≤ 4 * (C₁ + 1) * ((R * H ^ 2 * x.X ^ (-p.sigma / 8)) +
          40 * D * (R * H ^ 2 * x.X ^ (-p.sigma / 8))) := by gcongr
      _ = _ := by ring
  change (∑ g ∈ I, Real.sqrt (cnt g)) ≤ Real.sqrt C * R * (H / b.P) * x.X ^ (-p.sigma / 16)
  apply (sq_le_sq₀ (sum_nonneg fun g _ => Real.sqrt_nonneg _) (by positivity)).mp
  apply le_of_mul_le_mul_right _ (sq_pos_of_pos hP)
  calc
    _ ≤ (2 * A * R) * (T * x.X ^ (2 * η)) * b.P ^ 2 := mul_le_mul_of_nonneg_right hTotal (sq_nonneg _)
    _ = (2 * A * R) * (T * x.X ^ (2 * η) * b.P ^ 2) := by ring
    _ ≤ (2 * A * R) * ((4 * (C₁ + 1) * (1 + 40 * D)) * (R * H ^ 2 * x.X ^ (-p.sigma / 8))) :=
      mul_le_mul_of_nonneg_left hNormalize (by positivity)
    _ = _ := by
      simp only [mul_pow, Real.sq_sqrt hC.le, div_pow]
      rw [← Real.rpow_mul_natCast hX.le, show -p.sigma / 16 * ((2 : ℕ) : ℝ) = -p.sigma / 8 by push_cast; ring]
      dsimp only [C]
      field_simp [hP.ne']
      ring

end DualHeightSamples

end LeanGoldbach
