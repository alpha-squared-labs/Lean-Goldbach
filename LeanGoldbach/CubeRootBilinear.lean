/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRankOneLayers

/-! The separated large sieve for the small-product part of (DLV-E57). -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

namespace BilinearBox
/-- For a positive box deficit express the product scale as X raised to one minus that deficit. -/
theorem productScale_eq_rpow_of_deficit_pos (b : BilinearBox) (x : Scale)
    (h : 0 < b.deficit x) : b.productScale = x.X ^ (1 - b.deficit x) := by
  have hx : 1 < x.X := by linarith [x.two_le]
  have hx₀ : 0 < x.X := zero_lt_one.trans hx
  have hy : 0 < b.productScale := mul_pos (zero_lt_one.trans_le b.one_le_M) (zero_lt_one.trans_le b.one_le_P)
  have hlog := Real.log_pos hx
  have hs : b.deficit x = Real.log (x.X / b.productScale) / Real.log x.X := by
    unfold deficit at h ⊢
    exact max_eq_right (by linarith only [lt_max_iff.mp h |>.resolve_left (lt_irrefl 0)])
  apply Real.log_injOn_pos hy (Real.rpow_pos_of_pos hx₀ _)
  rw [Real.log_rpow hx₀, hs, Real.log_div hx₀.ne' hy.ne']
  field_simp [hlog.ne']
  ring

set_option maxHeartbeats 650000 in
/-- Parseval and the separated large sieve keep the true bandwidth `M * P`. -/
theorem exponentialSum_squareSampling_of_separated (η : ℝ) (hη : 0 < η) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (b : BilinearBox) (c w : ℕ → ℂ)
      {ι : Type} (indices : Finset ι) (θ : ι → Circle), b.productScale ≤ x.X →
      b.CoefficientsBounded c w (x.X ^ η) →
      (∀ i ∈ indices, ∀ j ∈ indices, i ≠ j → 1 / x.X ≤ ‖θ i - θ j‖) →
      (∑ i ∈ indices, ‖b.exponentialSum x c w (θ i)‖ ^ 2) ≤
        C * x.X * b.productScale * x.X ^ (6 * η) := by
  classical
  obtain ⟨C₁, hC₁, hLarge⟩ := squareSampling
  obtain ⟨D, hD, hDiv⟩ := TauCeti.exists_pos_card_divisors_le_rpow hη
  let B := D * (4 : ℝ) ^ η
  have hB : 0 < B := by dsimp [B]; positivity
  refine ⟨72 * C₁ * B ^ 2, by positivity, ?_⟩
  intro x b c w ι indices θ hW hcw hsep
  let W := b.productScale
  let H := ⌊4 * W⌋₊
  let S := b.shortIndices ×ˢ b.longIndices
  let k (i : ℕ × ℕ) : ℤ := ((i.1 * i.2 : ℕ) : ℤ)
  let a (i : ℕ × ℕ) : ℂ := c i.1 * w i.2 * (x.damping (i.1 * i.2 : ℕ) : ℂ)
  let f (n : ℤ) := ∑ i ∈ S.filter (fun i => k i = n), a i
  let J := Icc (-(H : ℤ)) (H : ℤ)
  let Jpos := Icc (1 : ℤ) (H : ℤ)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hW₀ : 0 < W := mul_pos (zero_lt_one.trans_le b.one_le_M) (zero_lt_one.trans_le b.one_le_P)
  have hH : (H : ℝ) ≤ 4 * W := Nat.floor_le (by positivity)
  have hSupport (i : ℕ × ℕ) (hi : i ∈ S) : 0 < i.1 ∧ 0 < i.2 ∧ k i ∈ Jpos := by
    obtain ⟨hm, hn⟩ := mem_product.mp hi
    obtain ⟨hmlo, hmhi⟩ := mem_Ico.mp hm
    obtain ⟨hnlo, hnhi⟩ := mem_Ico.mp hn
    have hm₀ : 0 < i.1 := (Nat.ceil_pos.mpr (zero_lt_one.trans_le b.one_le_M)).trans_le hmlo
    have hn₀ : 0 < i.2 := (Nat.ceil_pos.mpr (zero_lt_one.trans_le b.one_le_P)).trans_le hnlo
    have hmn : ((i.1 * i.2 : ℕ) : ℝ) ≤ 4 * W := by
      rw [Nat.cast_mul]
      calc
        _ ≤ (2 * b.M) * (2 * b.P) := mul_le_mul (Nat.lt_ceil.mp hmhi).le
          (Nat.lt_ceil.mp hnhi).le (Nat.cast_nonneg _) (by linarith [b.one_le_M])
        _ = _ := by dsimp [W, BilinearBox.productScale]; ring
    have hk₀ : 1 ≤ i.1 * i.2 := Nat.mul_pos hm₀ hn₀
    have hkH : i.1 * i.2 ≤ H := Nat.le_floor hmn
    exact ⟨hm₀, hn₀, mem_Icc.mpr
      ⟨by change (1 : ℤ) ≤ ((i.1 * i.2 : ℕ) : ℤ); exact_mod_cast hk₀,
        by change ((i.1 * i.2 : ℕ) : ℤ) ≤ (H : ℤ); exact_mod_cast hkH⟩⟩
  have hSub : Jpos ⊆ J := by
    intro n hn
    exact mem_Icc.mpr ⟨by linarith [(mem_Icc.mp hn).1], (mem_Icc.mp hn).2⟩
  have hPoly (α : Circle) : b.exponentialSum x c w α = trigPolynomial H f α := by
    change (∑ m ∈ b.shortIndices, ∑ j ∈ b.longIndices, a (m, j) * frequency (k (m, j)) α) =
      ∑ n ∈ J, f n * frequency n α
    calc
      _ = ∑ i ∈ S, a i * frequency (k i) α := by simp only [S, Finset.sum_product]
      _ = _ := by
        rw [← Finset.sum_fiberwise_of_maps_to (s := S) (t := J) (g := k)
          (fun i hi => hSub (hSupport i hi).2.2) (fun i => a i * frequency (k i) α)]
        apply Finset.sum_congr rfl
        intro n _
        unfold f
        rw [Finset.sum_mul]
        exact Finset.sum_congr rfl (fun i hi => by rw [(mem_filter.mp hi).2])
  have hCoeff (n : ℤ) (hn : n ∈ Jpos) : ‖f n‖ ≤ B * x.X ^ (3 * η) := by
    let F := S.filter (fun i => k i = n)
    have hn₀ : 0 < n := (mem_Icc.mp hn).1
    have hnN : 0 < n.toNat := by omega
    have hnH : (n.toNat : ℝ) ≤ H := by
      exact_mod_cast (by simpa only [Int.toNat_natCast] using Int.toNat_le_toNat ((mem_Icc.mp hn).2))
    have hk (i : ℕ × ℕ) (hi : i ∈ F) : i.1 * i.2 = n.toNat := by
      simpa only [k, Int.toNat_natCast] using congrArg Int.toNat (mem_filter.mp hi).2
    have hcard : F.card ≤ n.toNat.divisors.card := by
      apply Finset.card_le_card_of_injOn Prod.fst
      · intro i hi
        exact Nat.mem_divisors.mpr ⟨⟨i.2, (hk i hi).symm⟩, hnN.ne'⟩
      · intro i hi j hj heq
        change i.1 = j.1 at heq
        have hfirst := (hSupport i (mem_filter.mp hi).1).1
        exact Prod.ext heq (Nat.mul_left_cancel hfirst ((hk i hi).trans (by rw [heq]; exact (hk j hj).symm)))
    have hCard : (F.card : ℝ) ≤ B * x.X ^ η := calc
      _ ≤ D * (n.toNat : ℝ) ^ η := (Nat.cast_le.mpr hcard).trans (hDiv _)
      _ ≤ D * (4 * x.X) ^ η := by
        apply mul_le_mul_of_nonneg_left _ hD.le
        exact Real.rpow_le_rpow (Nat.cast_nonneg _) (hnH.trans (hH.trans (mul_le_mul_of_nonneg_left hW (by norm_num)))) hη.le
      _ = _ := by rw [Real.mul_rpow (by norm_num) hX.le]; dsimp [B]; ring
    have hWeight (i : ℕ × ℕ) (hi : i ∈ F) : ‖a i‖ ≤ x.X ^ η * x.X ^ η := by
      obtain ⟨hm, hj⟩ := mem_product.mp (mem_filter.mp hi).1
      have hDamping : x.damping (i.1 * i.2 : ℕ) ≤ 1 :=
        Real.exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (Nat.cast_nonneg _)) hX.le)
      have hDamping₀ : 0 ≤ x.damping (i.1 * i.2 : ℕ) := Real.exp_nonneg _
      dsimp only [a]
      rw [norm_mul, norm_mul, Complex.norm_of_nonneg hDamping₀]
      exact (mul_le_of_le_one_right (by positivity) hDamping).trans
        (mul_le_mul (hcw.1 _ hm) (hcw.2 _ hj) (norm_nonneg _) (by positivity))
    change ‖∑ i ∈ F, a i‖ ≤ _
    calc
      _ ≤ ∑ i ∈ F, ‖a i‖ := norm_sum_le _ _
      _ ≤ ∑ _ ∈ F, x.X ^ η * x.X ^ η := Finset.sum_le_sum hWeight
      _ ≤ (B * x.X ^ η) * (x.X ^ η * x.X ^ η) := by
        rw [Finset.sum_const, nsmul_eq_mul]
        exact mul_le_mul_of_nonneg_right hCard (by positivity)
      _ = _ := by
        rw [mul_assoc B, ← Real.rpow_add hX, ← Real.rpow_add hX]
        congr 2
        ring
  have hEnergy : squareIntegral (trigPolynomial H f) Set.univ ≤ 4 * W * (B ^ 2 * x.X ^ (6 * η)) := by
    rw [squareIntegral_trigPolynomial]
    have hZero (n : ℤ) (hn : n ∈ J \ Jpos) : ‖f n‖ ^ 2 = 0 := by
      have hEmpty : S.filter (fun i => k i = n) = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun i hi =>
        (mem_sdiff.mp hn).2 ((mem_filter.mp hi).2 ▸ (hSupport i (mem_filter.mp hi).1).2.2)
      simp [f, hEmpty]
    change (∑ n ∈ J, ‖f n‖ ^ 2) ≤ _
    rw [← Finset.sum_sdiff (f := fun n => ‖f n‖ ^ 2) hSub, Finset.sum_eq_zero hZero, zero_add]
    have hSq : (B * x.X ^ (3 * η)) ^ 2 = B ^ 2 * x.X ^ (6 * η) := by
      rw [mul_pow, pow_two (x.X ^ (3 * η)), ← Real.rpow_add hX]
      congr 2
      ring
    calc
      _ ≤ ∑ _ ∈ Jpos, (B * x.X ^ (3 * η)) ^ 2 :=
        Finset.sum_le_sum (fun n hn => pow_le_pow_left₀ (norm_nonneg _) (hCoeff n hn) _)
      _ = (H : ℝ) * (B ^ 2 * x.X ^ (6 * η)) := by simp [Jpos, Int.card_Icc, hSq, nsmul_eq_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_right hH (by positivity)
  let r := 1 / (2 * x.X)
  have hr : 0 < r := by positivity
  have hrInv : r⁻¹ = 2 * x.X := by simp [r]
  have hrSmall : r < 1 / 2 := by
    apply (div_lt_div_iff_of_pos_left one_pos (mul_pos (by norm_num) hX) (by norm_num)).2
    linarith [x.two_le]
  have hMultiplicity (α : Circle) : arcMultiplicity indices θ r α ≤ 3 := by
    have hRatio : r / (1 / x.X) = 1 / 2 := by dsimp [r]; field_simp [hX.ne']
    have h := arcMultiplicity_le_of_separated indices θ r (1 / x.X) (one_div_pos.mpr hX) hsep α
    rw [hRatio] at h
    norm_num at h
    exact h
  simp_rw [hPoly]
  calc
    _ ≤ C₁ * (3 : ℝ) * (r⁻¹ + H) * squareIntegral (trigPolynomial H f) Set.univ :=
      hLarge indices θ r 3 H f hr hrSmall hMultiplicity
    _ ≤ C₁ * 3 * (6 * x.X) * (4 * W * (B ^ 2 * x.X ^ (6 * η))) := by
      have hl : r⁻¹ + H ≤ 6 * x.X := by rw [hrInv]; linarith only [hH, hW]
      have hEnergy₀ : 0 ≤ squareIntegral (trigPolynomial H f) Set.univ :=
        integral_nonneg (fun _ => sq_nonneg _)
      gcongr
    _ = _ := by dsimp [W]; ring

end BilinearBox

/-- The small-product alternative in (DLV-E57) uses only separation. -/
theorem DualHeightParameters.smallProductEstimate (p : DualHeightParameters) {η : ℝ}
    (hη : 0 < η) (hηsmall : η ≤ p.sigma / 12) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι)
      (b : BilinearBox) (c w : ℕ → ℂ),
      S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) → b.CoefficientsBounded c w (x.X ^ η) →
      p.delta - S.layer.b + p.sigma < b.deficit x →
      (∑ i ∈ S.indices, ‖b.exponentialSum x c w (S.point i)‖) ≤
        C * S.indices.card * x.dualHeight S.layer.a * x.X ^ (-p.sigma / 4) := by
  obtain ⟨C, hC, hSieve⟩ := BilinearBox.exponentialSum_squareSampling_of_separated η hη
  refine ⟨Real.sqrt C, Real.sqrt_pos.2 hC, ?_⟩
  intro x ι S b c w hR hcw hs
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hSmall : 0 < b.deficit x := by linarith only [hs, S.layer.b_le_delta, p.sigma_pos]
  have hProd := b.productScale_eq_rpow_of_deficit_pos x hSmall
  have hW : b.productScale ≤ x.X := by
    rw [hProd]
    simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le hX₁
      (show 1 - b.deficit x ≤ 1 by linarith)
  have hSq := hSieve x b c w S.indices S.point hW hcw S.separated
  have hf : x.X * b.productScale * x.X ^ (6 * η) ≤
      (S.indices.card : ℝ) * x.dualHeight S.layer.a ^ 2 * (x.X ^ (-p.sigma / 4)) ^ 2 := by
    calc
      _ = x.X ^ (2 - b.deficit x + 6 * η) := by
        calc
          _ = x.X ^ (1 : ℝ) * x.X ^ (1 - b.deficit x) * x.X ^ (6 * η) := by rw [hProd, Real.rpow_one]
          _ = _ := by rw [← Real.rpow_add hX, ← Real.rpow_add hX]; congr 1; ring
      _ ≤ x.X ^ (2 - p.delta + S.layer.b - p.sigma / 2) :=
        Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hs, hηsmall])
      _ = S.layer.sampleCutoff x * x.dualHeight S.layer.a ^ 2 * (x.X ^ (-p.sigma / 4)) ^ 2 := by
        rw [S.layer.sampleCutoff_mul_left_sq, pow_two (x.X ^ (-p.sigma / 4)),
          ← Real.rpow_add hX, ← Real.rpow_add hX]
        congr 1
        ring
      _ ≤ _ := by gcongr
  have hCS := Finset.sum_mul_sq_le_sq_mul_sq S.indices (fun _ => (1 : ℝ))
    (fun i => ‖b.exponentialSum x c w (S.point i)‖)
  simp only [one_mul, one_pow, Finset.sum_const, nsmul_eq_mul, mul_one] at hCS
  have hL : 0 ≤ ∑ i ∈ S.indices, ‖b.exponentialSum x c w (S.point i)‖ :=
    Finset.sum_nonneg (fun _ _ => norm_nonneg _)
  have hRhs : 0 ≤ Real.sqrt C * (S.indices.card : ℝ) * x.dualHeight S.layer.a * x.X ^ (-p.sigma / 4) :=
    mul_nonneg (mul_nonneg (mul_nonneg (Real.sqrt_nonneg _) (Nat.cast_nonneg _)) (x.dualHeight_pos _).le)
      (Real.rpow_nonneg hX.le _)
  apply (pow_le_pow_iff_left₀ hL hRhs (by decide : (2 : ℕ) ≠ 0)).mp
  calc
    _ ≤ (S.indices.card : ℝ) * ∑ i ∈ S.indices, ‖b.exponentialSum x c w (S.point i)‖ ^ 2 := hCS
    _ ≤ (S.indices.card : ℝ) * (C * (x.X * b.productScale * x.X ^ (6 * η))) := by
      simpa only [mul_assoc] using mul_le_mul_of_nonneg_left hSq (Nat.cast_nonneg (α := ℝ) S.indices.card)
    _ ≤ (S.indices.card : ℝ) * (C *
        ((S.indices.card : ℝ) * x.dualHeight S.layer.a ^ 2 * (x.X ^ (-p.sigma / 4)) ^ 2)) := by gcongr
    _ = _ := by rw [mul_pow, mul_pow, mul_pow, Real.sq_sqrt hC.le]; ring

/-- The remaining comparison window after the separated large-sieve case. -/
def HasCubeRootWindowBilinearEstimate (p : DualHeightParameters) : Prop :=
  ∃ η ρ : ℝ, 0 < η ∧ 0 < ρ ∧ ∀ C₁ : ℝ, 0 < C₁ →
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι) (b : BilinearBox)
        (c w : ℕ → ℂ) (γ : ℝ), X₀ ≤ x.X → S.inDenominatorBlock γ →
        S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) → DualHeightSampleBound S η C₁ →
        b.productScale ≤ x.X * x.log ^ 2 → b.CoefficientsBounded c w (x.X ^ η) →
        b.deficit x ≤ p.delta - S.layer.b + p.sigma → b.cubeRootWindow x p →
          (∑ i ∈ S.indices, ‖b.exponentialSum x c w (S.point i)‖) ≤
            C * S.indices.card * x.dualHeight S.layer.a * x.X ^ (-ρ)

/-- The small-gcd Gram count in the remaining parameter window of (DLV-E57). -/
def HasCubeRootNearPairBound (p : DualHeightParameters) : Prop :=
  ∃ η₀ ρ : ℝ, 0 < η₀ ∧ 0 < ρ ∧ ∀ η C₁ : ℝ, 0 < η → η ≤ η₀ → 0 < C₁ →
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι) (b : BilinearBox) (γ : ℝ),
        X₀ ≤ x.X → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
        DualHeightSampleBound S η C₁ → b.productScale ≤ x.X * x.log ^ 2 →
        b.deficit x ≤ p.delta - S.layer.b + p.sigma → b.cubeRootWindow x p →
        (∑ g ∈ Icc 1 ⌊p.gcdCutoff x⌋₊, Real.sqrt (S.gcdLayerNearPairCount b g η : ℝ)) ≤
          C * S.indices.card * (x.dualHeight S.layer.a / b.P) * x.X ^ (-ρ)

/-- The remaining collision estimates after the rank-two and full-rank bounds. -/
def HasCubeRootRankOneAndDiscardedBounds (p : DualHeightParameters) : Prop :=
  ∃ η₀ ρ : ℝ, 0 < η₀ ∧ 0 < ρ ∧ ∀ η C₁ : ℝ, 0 < η → η ≤ η₀ → 0 < C₁ →
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι) (b : BilinearBox) (γ : ℝ),
        X₀ ≤ x.X → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
        DualHeightSampleBound S η C₁ → b.productScale ≤ x.X * x.log ^ 2 →
        b.deficit x ≤ p.delta - S.layer.b + p.sigma → b.cubeRootWindow x p →
        ∃ (B G : ℕ → ℝ) (discarded : ℕ → ι → ι → Finset (ℕ × ℕ)),
          (∀ g ∈ Icc 1 ⌊p.gcdCutoff x⌋₊, ∀ i ∈ S.divisibleIndices g, ∀ j ∈ S.divisibleIndices g,
            (S.nearPairsAt b g η i j).card ≤ (discarded g i j).card + (S.collisionRows b g (B g) (G g) η i j).card) ∧
          (∑ g ∈ Icc 1 ⌊p.gcdCutoff x⌋₊, Real.sqrt (∑ i ∈ S.divisibleIndices g,
            ∑ j ∈ S.divisibleIndices g, ((discarded g i j).card : ℝ))) ≤
              C * S.indices.card * (x.dualHeight S.layer.a / b.P) * x.X ^ (-ρ) ∧
          (∑ g ∈ Icc 1 ⌊p.gcdCutoff x⌋₊, Real.sqrt (S.rankOneRows b g (B g) (G g) η : ℝ)) ≤
              C * S.indices.card * (x.dualHeight S.layer.a / b.P) * x.X ^ (-ρ)
/-- Require a power saving for the sum of square-root rank-one row counts over gcds in the cube-root window. -/
def HasCubeRootRankOneRowsBound (p : DualHeightParameters) : Prop :=
  ∃ η₀ ρ : ℝ, 0 < η₀ ∧ 0 < ρ ∧ ∀ η C₁ : ℝ, 0 < η → η ≤ η₀ → 0 < C₁ →
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι) (b : BilinearBox) (γ : ℝ),
        X₀ ≤ x.X → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
        DualHeightSampleBound S η C₁ → b.productScale ≤ x.X * x.log ^ 2 →
        b.deficit x ≤ p.delta - S.layer.b + p.sigma → b.cubeRootWindow x p →
        (∑ g ∈ Icc 1 ⌊p.gcdCutoff x⌋₊, Real.sqrt (S.rankOneRows b g (b.collisionResidualBound x g γ η)
          (S.layer.collisionRowGcdCutoff x b γ) η : ℝ)) ≤
          C * S.indices.card * (x.dualHeight S.layer.a / b.P) * x.X ^ (-ρ)
/-- Combine a uniform rank-one row estimate with the estimates for discarded pairs. -/
theorem hasCubeRootRankOneAndDiscardedBounds_of_rankOne (p : DualHeightParameters)
    (hRankOne : HasCubeRootRankOneRowsBound p) : HasCubeRootRankOneAndDiscardedBounds p := by
  obtain ⟨η₀, ρ₁, hη₀, hρ₁, hRankOne⟩ := hRankOne
  let η₁ := min η₀ (p.sigma / 100)
  let ρ := min ρ₁ (p.sigma / 16)
  have hη₁ : 0 < η₁ := lt_min hη₀ (div_pos p.sigma_pos (by norm_num))
  have hρ : 0 < ρ := lt_min hρ₁ (div_pos p.sigma_pos (by norm_num))
  refine ⟨η₁, ρ, hη₁, hρ, ?_⟩
  intro η C₁ hη hη₁' hC₁
  obtain ⟨A, X₁, hA, hX₁, hOne⟩ := hRankOne η C₁ hη (hη₁'.trans (min_le_left _ _)) hC₁
  obtain ⟨D, X₂, hD, _, hBad⟩ := DualHeightSamples.has_discardedPairs_bound p hη
    (hη₁'.trans (min_le_right _ _)) C₁ hC₁
  refine ⟨max A D, max X₁ X₂, hA.trans_le (le_max_left _ _), hX₁.trans (le_max_left _ _), ?_⟩
  intro x ι S b γ hx hBlock hCard hSamples hProduct hDeficit hWindow
  let B (g : ℕ) := b.collisionResidualBound x g γ η
  let G := S.layer.collisionRowGcdCutoff x b γ
  have hCoeff : 0 ≤ max A D * (S.indices.card : ℝ) * (x.dualHeight S.layer.a / b.P) :=
    mul_nonneg (mul_nonneg (hA.le.trans (le_max_left _ _)) (Nat.cast_nonneg _))
      (div_nonneg (x.dualHeight_pos _).le (zero_le_one.trans b.one_le_P))
  refine ⟨B, fun _ => G, fun g => S.discardedPairs b g (B g) G, ?_, ?_, ?_⟩
  · intro g hg i hi j hj
    exact S.nearPairsAt_card_le_discarded_add_rows b hBlock hη.le (mem_Icc.mp hg).1 hi hj le_rfl
  · have h := hBad x S b γ ((le_max_right _ _).trans hx) hBlock hCard hSamples hProduct hWindow
    have hρ' : ρ ≤ p.sigma / 16 := min_le_right _ _
    have hX : 1 ≤ x.X := by linarith [x.two_le]
    refine h.trans ?_
    rw [neg_div]
    exact mul_le_mul (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (le_max_right A D) (Nat.cast_nonneg _))
      (div_nonneg (x.dualHeight_pos _).le (zero_le_one.trans b.one_le_P)))
      (Real.rpow_le_rpow_of_exponent_le hX (neg_le_neg hρ')) (Real.rpow_nonneg (zero_le_one.trans hX) _)
      hCoeff
  · refine (hOne x S b γ ((le_max_left _ _).trans hx) hBlock hCard hSamples hProduct hDeficit hWindow).trans ?_
    have hρ' : ρ ≤ ρ₁ := min_le_left _ _
    have hX : 1 ≤ x.X := by linarith [x.two_le]
    exact mul_le_mul (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (le_max_left A D) (Nat.cast_nonneg _))
      (div_nonneg (x.dualHeight_pos _).le (zero_le_one.trans b.one_le_P)))
      (Real.rpow_le_rpow_of_exponent_le hX (neg_le_neg hρ')) (Real.rpow_nonneg (zero_le_one.trans hX) _)
      hCoeff
/-- Combine the rank-one and discarded bounds with the other collision estimates to bound near pairs. -/
theorem hasCubeRootNearPairBound_of_rankOneAndDiscarded (p : DualHeightParameters)
    (hRemaining : HasCubeRootRankOneAndDiscardedBounds p) : HasCubeRootNearPairBound p := by
  obtain ⟨η₁, ρ₁, hη₁, hρ₁, hRemaining⟩ := hRemaining
  obtain ⟨η₂, ρ₂, hη₂, hρ₂, hRankTwo⟩ := DualHeightSamples.has_rankTwoRows_bound p
  let η₀ := min η₁ (min η₂ (p.sigma / 8))
  let ρ := min ρ₁ (min ρ₂ (p.sigma / 4))
  have hη₀ : 0 < η₀ := lt_min hη₁ (lt_min hη₂ (div_pos p.sigma_pos (by norm_num)))
  have hρ : 0 < ρ := lt_min hρ₁ (lt_min hρ₂ (div_pos p.sigma_pos (by norm_num)))
  refine ⟨η₀, ρ, hη₀, hρ, ?_⟩
  intro η C₁ hη hη₀ hC₁
  have hη₁' : η ≤ η₁ := hη₀.trans (min_le_left _ _)
  have hη₂' : η ≤ η₂ := (hη₀.trans (min_le_right _ _)).trans (min_le_left _ _)
  have hη₃' : η ≤ p.sigma / 8 := (hη₀.trans (min_le_right _ _)).trans (min_le_right _ _)
  obtain ⟨A, X₁, hA, hX₁, hRest⟩ := hRemaining η C₁ hη hη₁' hC₁
  obtain ⟨D, X₂, hD, _, hTwo⟩ := hRankTwo η C₁ hη hη₂' hC₁
  obtain ⟨E, X₃, hE, _, hThree⟩ := DualHeightSamples.has_rankThreeRowCount_sum_bound p hη hη₃'
  refine ⟨2 * A + D + E, max X₁ (max X₂ X₃), by positivity, hX₁.trans (le_max_left _ _), ?_⟩
  intro x ι S b γ hx hBlock hCard hSamples hProduct hDeficit hWindow
  have hx₁ : X₁ ≤ x.X := (le_max_left _ _).trans hx
  have hx₂ : X₂ ≤ x.X := (le_max_left _ _).trans ((le_max_right _ _).trans hx)
  have hx₃ : X₃ ≤ x.X := (le_max_right _ _).trans ((le_max_right _ _).trans hx)
  obtain ⟨B, G, bad, hCover, hBad, hOne⟩ :=
    hRest x S b γ hx₁ hBlock hCard hSamples hProduct hDeficit hWindow
  let I := Icc 1 ⌊p.gcdCutoff x⌋₊
  let Cbad (g : ℕ) : ℝ := ∑ i ∈ S.divisibleIndices g, ∑ j ∈ S.divisibleIndices g, ((bad g i j).card : ℝ)
  let C₁rank (g : ℕ) := (S.rankOneRows b g (B g) (G g) η : ℝ)
  let C₂rank (g : ℕ) := (S.rankTwoRows b g (B g) (G g) η : ℝ)
  let C₃rank (g : ℕ) := (S.rankThreeRowCount b g (B g) (G g) η : ℝ)
  let R := (S.indices.card : ℝ) * (x.dualHeight S.layer.a / b.P)
  have hX : 1 ≤ x.X := by linarith [x.two_le]
  have hR : 0 ≤ R := mul_nonneg (Nat.cast_nonneg _)
    (div_nonneg (x.dualHeight_pos _).le (zero_le_one.trans b.one_le_P))
  have hNorm {M τ : ℝ} (hM : 0 ≤ M) (hτ : ρ ≤ τ) : M * R * x.X ^ (-τ) ≤ M * R * x.X ^ (-ρ) :=
    mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX (neg_le_neg hτ)) (mul_nonneg hM hR)
  have hLocal (g : ℕ) (hg : g ∈ I) : Real.sqrt (S.gcdLayerNearPairCount b g η : ℝ) ≤
      Real.sqrt (Cbad g) + Real.sqrt (C₁rank g) + Real.sqrt (C₂rank g) + Real.sqrt (C₃rank g) := by
    have hc : 0 ≤ Cbad g := sum_nonneg fun i _ => sum_nonneg fun j _ => Nat.cast_nonneg _
    have h₁ : 0 ≤ C₁rank g := Nat.cast_nonneg _
    have h₂ : 0 ≤ C₂rank g := Nat.cast_nonneg _
    have h₃ : 0 ≤ C₃rank g := Nat.cast_nonneg _
    have hSum : S.gcdLayerNearPairCount b g η ≤
        (∑ i ∈ S.divisibleIndices g, ∑ j ∈ S.divisibleIndices g, (bad g i j).card) +
          (S.rankOneRows b g (B g) (G g) η + S.rankTwoRows b g (B g) (G g) η +
            S.rankThreeRowCount b g (B g) (G g) η) := by
      rw [S.gcdLayerNearPairCount_eq_sum_card, ← S.collisionRows_card_sum_eq_rankSums]
      simp only [← Finset.sum_add_distrib]
      exact sum_le_sum (fun i hi => sum_le_sum (fun j hj => hCover g hg i hi j hj))
    have hSumR : (S.gcdLayerNearPairCount b g η : ℝ) ≤ Cbad g + C₁rank g + C₂rank g + C₃rank g := by
      have hCast : (S.gcdLayerNearPairCount b g η : ℝ) ≤ Cbad g + (C₁rank g + C₂rank g + C₃rank g) := by
        dsimp only [Cbad, C₁rank, C₂rank, C₃rank]
        exact_mod_cast hSum
      linarith only [hCast]
    calc
      _ ≤ Real.sqrt (Cbad g + C₁rank g + C₂rank g + C₃rank g) := Real.sqrt_le_sqrt hSumR
      _ ≤ Real.sqrt (Cbad g + C₁rank g + C₂rank g) + Real.sqrt (C₃rank g) :=
        DualHeightSamples.sqrt_add_le (add_nonneg (add_nonneg hc h₁) h₂) h₃
      _ ≤ _ := by
        refine add_le_add ?_ le_rfl
        exact (DualHeightSamples.sqrt_add_le (add_nonneg hc h₁) h₂).trans
          (add_le_add (DualHeightSamples.sqrt_add_le hc h₁) le_rfl)
  have hTwo' := hTwo x S b B G γ hx₂ hBlock hCard hSamples hProduct
  have hThree' := hThree x S b I B G hx₃ (fun g hg => (mem_Icc.mp hg).1) hProduct hWindow
  have hA₁ : ρ ≤ ρ₁ := min_le_left _ _
  have hA₂ : ρ ≤ ρ₂ := (min_le_right _ _).trans (min_le_left _ _)
  have hA₃ : ρ ≤ p.sigma / 4 := (min_le_right _ _).trans (min_le_right _ _)
  have hBad' : (∑ g ∈ I, Real.sqrt (Cbad g)) ≤ A * R * x.X ^ (-ρ) := by
    apply le_trans (hBad.trans_eq ?_) (hNorm hA.le hA₁)
    dsimp only [R]
    ring
  have hOne' : (∑ g ∈ I, Real.sqrt (C₁rank g)) ≤ A * R * x.X ^ (-ρ) := by
    apply le_trans (hOne.trans_eq ?_) (hNorm hA.le hA₁)
    dsimp only [R]
    ring
  have h₂ : (∑ g ∈ I, Real.sqrt (C₂rank g)) ≤ D * R * x.X ^ (-ρ) := by
    apply le_trans (hTwo'.trans_eq ?_) (hNorm hD.le hA₂)
    dsimp only [R]
    ring
  have h₃ : (∑ g ∈ I, Real.sqrt (C₃rank g)) ≤ E * R * x.X ^ (-ρ) := by
    have h : (∑ g ∈ I, Real.sqrt (C₃rank g)) ≤ E * R * x.X ^ (-(p.sigma / 4)) := by
      simpa only [R, mul_assoc, neg_div] using hThree'
    exact h.trans (hNorm hE.le hA₃)
  calc
    _ ≤ ∑ g ∈ I, (Real.sqrt (Cbad g) + Real.sqrt (C₁rank g) + Real.sqrt (C₂rank g) + Real.sqrt (C₃rank g)) :=
      sum_le_sum hLocal
    _ ≤ _ := by
      simp only [Finset.sum_add_distrib]
      exact (add_le_add (add_le_add (add_le_add hBad' hOne') h₂) h₃).trans_eq (by dsimp only [R]; ring)
/-- Enlarging the loss exponent preserves a dual-height sample bound. -/
private theorem DualHeightSampleBound.mono_loss {x : Scale} {p : DualHeightParameters} {ι : Type*}
    {S : DualHeightSamples x p ι} {η κ C : ℝ} (h : DualHeightSampleBound S η C)
    (hC : 0 ≤ C) (hηκ : η ≤ κ) : DualHeightSampleBound S κ C := by
  have hX : 1 ≤ x.X := by linarith [x.two_le]
  have hX₀ : 0 < x.X := by linarith [x.two_le]
  refine ⟨fun q => (h.1 q).trans ?_, fun k z hk hkX hz hz' => (h.2 k z hk hkX hz hz').trans ?_⟩
  · exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX (by linarith)) hC
  · apply mul_le_mul_of_nonneg_right _ (add_nonneg hz (div_nonneg (Nat.cast_nonneg _) hX₀.le))
    exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX (by linarith)) hC

/-- Once the near pairs below the gcd cutoff are bounded, the dual Gram estimate
and the large-gcd tail give the full window estimate. -/
theorem hasCubeRootWindowBilinearEstimate_of_nearPairs (p : DualHeightParameters)
    (hNear : HasCubeRootNearPairBound p) : HasCubeRootWindowBilinearEstimate p := by
  obtain ⟨η₀, ρ, hη₀, hρ, hNear⟩ := hNear
  let κ := min η₀ (ρ / 2)
  let τ := min (ρ / 2) (p.sigma / 16)
  have hκ : 0 < κ := lt_min hη₀ (half_pos hρ)
  have hτ : 0 < τ := lt_min (half_pos hρ) (div_pos p.sigma_pos (by norm_num))
  have hκρ : κ ≤ ρ / 2 := min_le_right _ _
  have hτ₁ : τ ≤ ρ / 2 := min_le_left _ _
  have hτ₂ : τ ≤ p.sigma / 16 := min_le_right _ _
  obtain ⟨ζ, D, hζ, hD, hGram⟩ := DualHeightSamples.has_gcdLayer_dualBound p κ hκ 1
  let η := min ζ (min κ (min 1 (p.sigma / 112)))
  have hη : 0 < η := lt_min hζ (lt_min hκ (lt_min zero_lt_one (div_pos p.sigma_pos (by norm_num))))
  have hηκ : η ≤ κ := (min_le_right _ _).trans (min_le_left _ _)
  have hηTail : η ≤ min 1 (p.sigma / 112) := (min_le_right _ _).trans (min_le_right _ _)
  have hSpend : 14 * η ≤ p.sigma / 8 := by linarith only [hηTail.trans (min_le_right _ _)]
  obtain ⟨E, Y, hE, hY, hTail⟩ := DualHeightSamples.has_shortGcdTail_average p hη
    (hηTail.trans (min_le_left _ _)) hSpend
  refine ⟨η, τ, hη, hτ, ?_⟩
  intro C₁ hC₁
  obtain ⟨C, Z, hC, _, hPairs⟩ := hNear κ C₁ hκ (min_le_left _ _) hC₁
  refine ⟨E * Real.sqrt (C₁ + 1) + D * C + D, max Y Z, by positivity,
    hY.trans (le_max_left _ _), ?_⟩
  intro x ι S b c w γ hx hBlock hCard hSample hProduct hCoeffs hDeficit hWindow
  let I := Icc 1 ⌊p.gcdCutoff x⌋₊
  let R : ℝ := S.indices.card
  let H := x.dualHeight S.layer.a
  let T := R * H * x.X ^ (-τ)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hH : 0 < H := x.dualHeight_pos _
  have hR : 1 ≤ R := (Real.one_le_rpow hX₁ (by
    linarith only [p.delta_lt, S.layer.a_nonneg, S.layer.b_nonneg])).trans hCard
  have hG₀ : 0 ≤ p.gcdCutoff x := Real.rpow_nonneg hX.le _
  have hG₁ : p.gcdCutoff x ≤ x.X := by
    calc
      _ ≤ x.X ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le hX₁
        (by linarith only [p.sigma_pos, p.sigma_gap, p.delta_lt])
      _ = _ := Real.rpow_one _
  have hI : (I.card : ℝ) ≤ x.X := by
    have hFloor := (Nat.floor_le hG₀).trans hG₁
    simpa [I, Nat.card_Icc] using hFloor
  have hTX : 1 ≤ T := by
    have hH₁ : 1 ≤ H * x.X ^ (-τ) := by
      dsimp only [H, Scale.dualHeight]
      rw [← Real.rpow_add hX]
      exact Real.one_le_rpow hX₁ (by linarith only [S.layer.a_le_delta, p.sigma_gap, p.sigma_pos, hτ₂])
    dsimp only [T]
    rw [mul_assoc]
    exact one_le_mul_of_one_le_of_one_le hR hH₁
  have hCoeffs' : b.CoefficientsBounded c w (x.X ^ ζ) := by
    have h := Real.rpow_le_rpow_of_exponent_le hX₁ (show η ≤ ζ from min_le_left _ _)
    exact ⟨fun j hj => (hCoeffs.1 j hj).trans h, fun j hj => (hCoeffs.2 j hj).trans h⟩
  have hTail' := hTail x S b c w C₁ hC₁ ((le_max_left _ _).trans hx) hCard hSample hProduct hCoeffs
  have hTailNorm :
      (∑ i ∈ S.indices, ‖b.sumOnShort x
        (b.shortIndices.filter (fun m => p.gcdCutoff x < (m.gcd (S.denominator i) : ℝ))) c w (S.point i)‖) ≤
        E * Real.sqrt (C₁ + 1) * T := by
    apply hTail'.trans
    dsimp only [T]
    rw [neg_div, ← mul_assoc, ← mul_assoc]
    exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁ (neg_le_neg hτ₂))
      (mul_nonneg (mul_nonneg (mul_nonneg hE.le (Real.sqrt_nonneg _)) (zero_le_one.trans hR)) hH.le)
  have hNear' := hPairs x S b γ ((le_max_right _ _).trans hx) hBlock hCard
    (hSample.mono_loss hC₁.le hηκ) hProduct hDeficit hWindow
  have hLow : (∑ g ∈ I, ∑ i ∈ S.divisibleIndices g,
      ‖b.sumOnShort x (shortGcdLayer b g (S.denominator i)) c w (S.point i)‖) ≤ (D * C + D) * T := by
    have hMain : D * b.P * x.X ^ κ * (C * R * (H / b.P) * x.X ^ (-ρ)) ≤ D * C * T := by
      calc
        _ = D * C * R * H * x.X ^ (κ - ρ) := by rw [sub_eq_add_neg, Real.rpow_add hX]; field_simp
        _ ≤ _ := by
          dsimp only [T]
          rw [← mul_assoc, ← mul_assoc]
          exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hκρ, hτ₁]))
            (mul_nonneg (mul_nonneg (mul_nonneg hD.le hC.le) (zero_le_one.trans hR)) hH.le)
    have hFar : D * (I.card : ℝ) * x.X ^ (-(1 : ℝ)) ≤ D * T := by
      calc
        _ ≤ D * x.X * x.X ^ (-(1 : ℝ)) :=
          mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hI hD.le) (Real.rpow_nonneg hX.le _)
        _ = D := by rw [Real.rpow_neg hX.le, Real.rpow_one, mul_assoc, mul_inv_cancel₀ hX.ne', mul_one]
        _ ≤ _ := le_mul_of_one_le_right hD.le hTX
    calc
      _ ≤ ∑ g ∈ I, (D * b.P * x.X ^ κ * Real.sqrt (S.gcdLayerNearPairCount b g κ : ℝ) +
          D * x.X ^ (-(1 : ℝ))) := by
        apply sum_le_sum
        intro g _
        simpa only [Nat.cast_one] using hGram x S g b c w hProduct hCoeffs'
      _ = D * b.P * x.X ^ κ * (∑ g ∈ I, Real.sqrt (S.gcdLayerNearPairCount b g κ : ℝ)) +
          D * (I.card : ℝ) * x.X ^ (-(1 : ℝ)) := by
        rw [Finset.sum_add_distrib, Finset.mul_sum, Finset.sum_const, nsmul_eq_mul]
        ring
      _ ≤ D * b.P * x.X ^ κ * (C * R * (H / b.P) * x.X ^ (-ρ)) + D * (I.card : ℝ) * x.X ^ (-(1 : ℝ)) :=
        add_le_add (mul_le_mul_of_nonneg_left hNear' (show 0 ≤ D * b.P * x.X ^ κ by positivity)) le_rfl
      _ ≤ D * C * T + D * T := add_le_add hMain hFar
      _ = _ := by rw [add_mul]
  calc
    _ ≤ E * Real.sqrt (C₁ + 1) * T + (D * C + D) * T :=
      (S.bilinear_average_le_gcdLayers b c w hG₀).trans (add_le_add hTailNorm hLow)
    _ = _ := by dsimp only [T, R, H]; ring
/-- Extend the bilinear estimate on the cube-root window to the full range required for the samples. -/
theorem hasCubeRootBilinearEstimate_of_window (p : DualHeightParameters)
    (hWindow : HasCubeRootWindowBilinearEstimate p) : HasCubeRootBilinearEstimate p := by
  obtain ⟨η₀, ρ₀, hη₀, hρ₀, hWindow⟩ := hWindow
  let η := min η₀ (p.sigma / 12)
  let ρ := min ρ₀ (p.sigma / 4)
  have hη : 0 < η := lt_min hη₀ (by linarith [p.sigma_pos])
  have hρ : 0 < ρ := lt_min hρ₀ (by linarith [p.sigma_pos])
  obtain ⟨B, hB, hSmall⟩ := p.smallProductEstimate hη (min_le_right _ _)
  refine ⟨η, ρ, hη, hρ, ?_⟩
  intro C₁ hC₁
  obtain ⟨C, X₀, hC, hX₀, hMain⟩ := hWindow C₁ hC₁
  refine ⟨max B C, X₀, hB.trans_le (le_max_left _ _), hX₀, ?_⟩
  intro x ι S b c w γ hx hBlock hR hFold hW hcw hSupport
  have hX : 1 ≤ x.X := by linarith [x.two_le]
  have hLoss {r : ℝ} (hr : ρ ≤ r) : x.X ^ (-r) ≤ x.X ^ (-ρ) :=
    Real.rpow_le_rpow_of_exponent_le hX (neg_le_neg hr)
  have hWeaken {A r : ℝ} (hA : A ≤ max B C) (hr : ρ ≤ r) :
      A * (S.indices.card : ℝ) * x.dualHeight S.layer.a * x.X ^ (-r) ≤
        max B C * (S.indices.card : ℝ) * x.dualHeight S.layer.a * x.X ^ (-ρ) := by
    refine mul_le_mul (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hA (Nat.cast_nonneg _))
      (x.dualHeight_pos _).le) (hLoss hr) (Real.rpow_nonneg (zero_le_one.trans hX) _) ?_
    exact mul_nonneg (mul_nonneg (hB.le.trans (le_max_left _ _)) (Nat.cast_nonneg _)) (x.dualHeight_pos _).le
  by_cases hs : p.delta - S.layer.b + p.sigma < b.deficit x
  · exact (hSmall x S b c w hR hcw hs).trans
      (by rw [neg_div]; exact hWeaken (le_max_left B C) (min_le_right ρ₀ (p.sigma / 4)))
  · have hηle : η ≤ η₀ := min_le_left _ _
    have hFold₀ : DualHeightSampleBound S η₀ C₁ := by
      refine ⟨fun q => (hFold.1 q).trans ?_, fun k z hk hkX hz hz' => (hFold.2 k z hk hkX hz hz').trans ?_⟩
      · gcongr
      · have hK : 0 ≤ z + (k : ℝ) / x.X := by positivity
        gcongr
    have hMono : x.X ^ η ≤ x.X ^ η₀ := Real.rpow_le_rpow_of_exponent_le hX hηle
    have hcw₀ : b.CoefficientsBounded c w (x.X ^ η₀) :=
      ⟨fun m hm => (hcw.1 m hm).trans hMono, fun j hj => (hcw.2 j hj).trans hMono⟩
    exact (hMain x S b c w γ hx hBlock hR hFold₀ hW hcw₀ (le_of_not_gt hs) (hSupport.resolve_left hs)).trans
      (hWeaken (le_max_right _ _) (min_le_left _ _))

end LeanGoldbach
