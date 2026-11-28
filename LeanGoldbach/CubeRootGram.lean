/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRankOne

/-! The Gram sums on separated samples with repeated denominators. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- The upper cutoff on the common gcd of short variables in dual-height sampling. -/
def DualHeightParameters.gcdCutoff (p : DualHeightParameters) (x : Scale) : ℝ :=
  x.X ^ (p.delta + p.sigma / 4)

namespace DualHeightSamples

variable {x : Scale} {p : DualHeightParameters} {ι : Type*}
/-- At scale X the dual-height sample contains at most 3X indices. -/
theorem card_le_three_mul (S : DualHeightSamples x p ι) : (S.indices.card : ℝ) ≤ 3 * x.X := by
  classical
  have hAll (i : ι) : (0 : Circle) ∈ centeredArc (S.point i) (1 / 2) := by
    rw [centeredArc_eq_closedBall, Metric.mem_closedBall, dist_comm, dist_eq_norm, sub_zero]
    simpa using AddCircle.norm_le_half_period (x := S.point i) (1 : ℝ) one_ne_zero
  have hI : S.indices.filter (fun i => (0 : Circle) ∈ centeredArc (S.point i) (1 / 2)) = S.indices :=
    Finset.filter_true_of_mem (fun i _ => hAll i)
  have hMult := S.neighborhoodMultiplicity S.indices (Finset.Subset.refl _) (1 / 2) 0
  rw [arcMultiplicity, hI] at hMult
  have hCard : (S.indices.card : ℝ) ≤ 2 * (⌈x.X * (1 / 2)⌉₊ : ℝ) + 1 := by exact_mod_cast hMult
  have hCeil := Nat.ceil_lt_add_one (show 0 ≤ x.X * (1 / 2) by linarith [x.two_le])
  linarith only [hCard, hCeil, x.two_le]
/-- Restrict the sample indices to those whose denominators are divisible by g. -/
def divisibleIndices (S : DualHeightSamples x p ι) (g : ℕ) : Finset ι :=
  S.indices.filter (fun i => g ∣ S.denominator i)

/-- For a divisor at least eight, a sufficiently small arc of the scaled samples
can meet only one original denominator. Its multiplicity is paid by that fiber. -/
theorem largeDivisor_arcMultiplicity (S : DualHeightSamples x p ι) {r U : ℕ} (hr : 8 ≤ r)
    (hFiber : ∀ q, (S.denominatorFiber q).card ≤ U) (θ : Circle) :
    arcMultiplicity (S.divisibleIndices r) (fun i => r • S.point i) (1 / 4 * (r : ℝ) ^ 2 / x.X) θ ≤ U := by
  classical
  let w := 1 / 4 * (r : ℝ) ^ 2 / x.X
  let I := (S.divisibleIndices r).filter (fun i => θ ∈ centeredArc (r • S.point i) w)
  let Q (i : ι) := S.denominator i / r
  let a (i : ι) := S.numerator i % Q i
  let center (i : ι) := rationalPoint (Q i) (a i)
  have hr₀ : 0 < r := by omega
  have hrR : (0 : ℝ) < r := Nat.cast_pos.mpr hr₀
  have hX : 0 < x.X := by linarith [x.two_le]
  have hD : (0 : ℝ) < x.D := Nat.cast_pos.mpr x.D_pos
  have hDsq : (x.D : ℝ) ^ 2 ≤ x.X :=
    (pow_le_pow_left₀ hD.le x.D_le_sqrt 2).trans_eq (Real.sq_sqrt hX.le)
  change I.card ≤ U
  rcases I.eq_empty_or_nonempty with hEmpty | ⟨j, hj⟩
  · simp [hEmpty]
  have hData (i : ι) (hi : i ∈ I) : 0 < Q i ∧ a i ∈ reducedNumerators (Q i) ∧
      (Q i : ℝ) * (r : ℝ) = S.denominator i ∧ (S.denominator i : ℝ) ≤ x.D ∧
      |S.offset i| ≤ x.dirichletRadius (S.denominator i) ∧
      r • S.point i = center i + (((r : ℝ) * S.offset i : ℝ) : Circle) := by
    obtain ⟨hiS, hdiv⟩ := mem_filter.mp (mem_filter.mp hi).1
    obtain ⟨hq, ha, ho, hPhase⟩ := S.dirichlet i hiS
    have hq₀ : 0 < S.denominator i := (mem_Icc.mp hq).1
    obtain ⟨ha', hReduce⟩ := reducedPoint_nsmul hq₀ hr₀ hdiv ha
    refine ⟨Nat.div_pos (Nat.le_of_dvd hq₀ hdiv) hr₀, ha',
      by exact_mod_cast Nat.div_mul_cancel hdiv, Nat.cast_le.mpr (mem_Icc.mp hq).2, ho, ?_⟩
    rw [hPhase, arcPoint, nsmul_add, hReduce, ← AddCircle.coe_nsmul, nsmul_eq_mul]
  have hClose (i : ι) (hi : i ∈ I) : dist (r • S.point i) θ ≤ w := by
    have h := (mem_filter.mp hi).2
    rw [centeredArc_eq_closedBall, Metric.mem_closedBall, dist_comm] at h
    exact h
  have hOffset (i : ι) (hi : i ∈ I) : dist (r • S.point i) (center i) ≤ |(r : ℝ) * S.offset i| := by
    rw [dist_eq_norm, (hData i hi).2.2.2.2.2, add_sub_cancel_left]
    exact circle_norm_coe_le_abs _
  have hSame (i : ι) (hi : i ∈ I) : S.denominator i = S.denominator j := by
    by_contra hij
    obtain ⟨hiQ, hia, hiEq, hiD, hiβ, _⟩ := hData i hi
    obtain ⟨hjQ, hja, hjEq, hjD, hjβ, _⟩ := hData j hj
    have hne : Q i ≠ Q j := by
      intro he
      rw [he, hjEq] at hiEq
      exact hij (Nat.cast_injective hiEq.symm)
    let P := (Q i : ℝ) * (Q j : ℝ)
    have hiR : (0 : ℝ) < Q i := Nat.cast_pos.mpr hiQ
    have hjR : (0 : ℝ) < Q j := Nat.cast_pos.mpr hjQ
    have hP : 0 < P := mul_pos hiR hjR
    have hGap : 1 / P ≤ dist (center i) (center j) := by
      rw [dist_eq_norm]
      exact reducedCenters_gap hiQ hjQ hia hja (Or.inl hne)
    have hRadius : (2 * w) * P ≤ 1 / 2 := by
      have hProd : P * (r : ℝ) ^ 2 ≤ x.X := by
        have hq := mul_le_mul hiD hjD (Nat.cast_nonneg _) hD.le
        rw [← hiEq, ← hjEq] at hq
        exact (show P * (r : ℝ) ^ 2 ≤ (x.D : ℝ) ^ 2 by dsimp [P]; nlinarith only [hq]).trans hDsq
      have hEq : (2 * w) * P = (P * (r : ℝ) ^ 2) / (2 * x.X) := by dsimp only [w]; ring
      rw [hEq, div_le_iff₀ (by positivity)]
      linarith only [hProd]
    have hShift (u v : ι) (hu : u ∈ I) (hv : v ∈ I) :
        |(r : ℝ) * S.offset u| * ((Q u : ℝ) * (Q v : ℝ)) ≤ 1 / (r : ℝ) := by
      obtain ⟨huQ, _, huEq, _, huβ, _⟩ := hData u hu
      obtain ⟨hvQ, _, hvEq, hvD, _, _⟩ := hData v hv
      have huR : (0 : ℝ) < Q u := Nat.cast_pos.mpr huQ
      have hvR : (0 : ℝ) < Q v := Nat.cast_pos.mpr hvQ
      rw [abs_mul, abs_of_pos hrR]
      calc
        _ ≤ (r : ℝ) * x.dirichletRadius (S.denominator u) * ((Q u : ℝ) * (Q v : ℝ)) :=
          mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left huβ hrR.le) (mul_nonneg huR.le hvR.le)
        _ = (Q v : ℝ) / (x.D : ℝ) := by
          rw [Scale.dirichletRadius, ← huEq]
          field_simp [huR.ne', hrR.ne', hD.ne']
        _ ≤ 1 / (r : ℝ) := by
          apply (div_le_div_iff₀ hD hrR).mpr
          rw [one_mul, hvEq]
          exact hvD
    have hDist : dist (center i) (center j) ≤ |(r : ℝ) * S.offset i| + 2 * w + |(r : ℝ) * S.offset j| := by
      have h₁ := dist_triangle (center i) (r • S.point i) (center j)
      have h₂ := dist_triangle (r • S.point i) θ (center j)
      have h₃ := dist_triangle θ (r • S.point j) (center j)
      rw [dist_comm (center i) (r • S.point i)] at h₁
      rw [dist_comm θ (r • S.point j)] at h₃
      linarith only [h₁, h₂, h₃, hOffset i hi, hOffset j hj, hClose i hi, hClose j hj]
    have hLower := (div_le_iff₀ hP).mp hGap
    have hUpper := mul_le_mul_of_nonneg_right hDist hP.le
    simp only [add_mul] at hUpper
    have hiShift := hShift i j hi hj
    have hjShift := hShift j i hj hi
    rw [mul_comm (Q j : ℝ) (Q i : ℝ)] at hjShift
    change |(r : ℝ) * S.offset i| * P ≤ _ at hiShift
    change |(r : ℝ) * S.offset j| * P ≤ _ at hjShift
    have hInv : 1 / (r : ℝ) ≤ 1 / 8 := one_div_le_one_div_of_le (by norm_num) (by exact_mod_cast hr)
    linarith only [hLower, hUpper, hiShift, hjShift, hRadius, hInv]
  exact (card_le_card (fun i hi => mem_filter.mpr ⟨(mem_filter.mp (mem_filter.mp hi).1).1,
    hSame i hi⟩ : I ⊆ S.denominatorFiber (S.denominator j))).trans (hFiber _)

/-- The large-gcd portion of a bilinear box pays only the multiplicity of an original denominator. -/
theorem has_shortGcdTail_squareSum (p : DualHeightParameters) {η : ℝ} (hη : 0 < η) (hη₁ : η ≤ 1) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι) (b : BilinearBox) (c w : ℕ → ℂ) (C₁ : ℝ),
        0 < C₁ → X₀ ≤ x.X → DualHeightSampleBound S η C₁ →
        b.productScale ≤ x.X * x.log ^ 2 → b.CoefficientsBounded c w (x.X ^ η) →
        (∑ i ∈ S.indices, ‖b.sumOnShort x
          (b.shortIndices.filter (fun m => p.gcdCutoff x < (m.gcd (S.denominator i) : ℝ))) c w (S.point i)‖ ^ 2) ≤
          C * (C₁ + 1) * x.X ^ (2 - p.delta - p.sigma / 4 + min S.layer.a S.layer.b + 14 * η) := by
  obtain ⟨C, hC, hTail⟩ := shortGcdTail_squareSum_on_points hη hη₁
    (by norm_num : (0 : ℝ) < 1 / 4) le_rfl
  obtain ⟨Y, hY, hLog⟩ := Scale.eventually_log_pow_le_rpow 2 η hη
  have hp : 0 < p.delta + p.sigma / 4 := by linarith only [p.delta_ge, p.sigma_pos]
  obtain ⟨Z, hZ⟩ := Filter.eventually_atTop.mp
    ((tendsto_rpow_atTop hp).eventually_ge_atTop (8 : ℝ))
  refine ⟨C, max Y Z, hC, hY.trans (le_max_left _ _), ?_⟩
  intro x ι S b c w C₁ hC₁ hx hBounds hProduct hCoeffs
  let u := min S.layer.a S.layer.b
  let U := ⌈C₁ * x.X ^ (u + η)⌉₊
  let G := p.gcdCutoff x
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hu : 0 ≤ u := le_min S.layer.a_nonneg S.layer.b_nonneg
  have hU : (U : ℝ) ≤ (C₁ + 1) * x.X ^ (u + η) := by
    have hceil := Nat.ceil_lt_add_one (mul_nonneg hC₁.le (Real.rpow_nonneg hX.le (u + η)))
    have hu₁ := Real.one_le_rpow hX₁ (add_nonneg hu hη.le)
    dsimp only [U]
    rw [add_mul, one_mul]
    linarith only [hceil, hu₁]
  have hFiber (q : ℕ) : (S.denominatorFiber q).card ≤ U := by
    have h := (hBounds.1 q).trans (Nat.le_ceil (C₁ * x.X ^ (u + η)))
    exact_mod_cast h
  have hG : 8 ≤ G := hZ x.X ((le_max_right _ _).trans hx)
  have hMult (r : ℕ) (_ : r ∈ Icc 1 x.D) (hr : G < (r : ℝ)) (θ : Circle) :
      arcMultiplicity (S.divisibleIndices r) (fun i => r • S.point i) (1 / 4 * (r : ℝ) ^ 2 / x.X) θ ≤ U :=
    S.largeDivisor_arcMultiplicity (Nat.cast_le.mp (hG.trans hr.le : (8 : ℝ) ≤ (r : ℝ))) hFiber θ
  have h := hTail x S.indices S.point S.denominator U b c w G ((by norm_num : (1 : ℝ) ≤ 8).trans hG)
    (fun i hi => (S.dirichlet i hi).1) (hLog x ((le_max_left _ _).trans hx)) hProduct hCoeffs hMult
  apply h.trans
  calc
    _ ≤ C * ((C₁ + 1) * x.X ^ (u + η)) * x.X ^ (2 + 13 * η) / G := by gcongr
    _ = C * (C₁ + 1) * x.X ^ (2 - p.delta - p.sigma / 4 + u + 14 * η) := by
      rw [show 2 - p.delta - p.sigma / 4 + u + 14 * η = (u + η + (2 + 13 * η)) - (p.delta + p.sigma / 4) by ring,
        Real.rpow_sub hX, Real.rpow_add hX (u + η) (2 + 13 * η)]
      dsimp only [G, DualHeightParameters.gcdCutoff]
      ring

/-- At the simultaneous cutoff, the large-gcd tail has a power saving in the first height. -/
theorem has_shortGcdTail_average (p : DualHeightParameters) {η : ℝ} (hη : 0 < η) (hη₁ : η ≤ 1)
    (hLoss : 14 * η ≤ p.sigma / 8) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι) (b : BilinearBox) (c w : ℕ → ℂ) (C₁ : ℝ),
        0 < C₁ → X₀ ≤ x.X → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) → DualHeightSampleBound S η C₁ →
        b.productScale ≤ x.X * x.log ^ 2 → b.CoefficientsBounded c w (x.X ^ η) →
        (∑ i ∈ S.indices, ‖b.sumOnShort x
          (b.shortIndices.filter (fun m => p.gcdCutoff x < (m.gcd (S.denominator i) : ℝ))) c w (S.point i)‖) ≤
          C * Real.sqrt (C₁ + 1) * S.indices.card * x.dualHeight S.layer.a * x.X ^ (-p.sigma / 16) := by
  obtain ⟨C, X₀, hC, hX₀, hTail⟩ := has_shortGcdTail_squareSum p hη hη₁
  refine ⟨Real.sqrt C, X₀, Real.sqrt_pos_of_pos hC, hX₀, ?_⟩
  intro x ι S b c w C₁ hC₁ hx hR hBounds hProduct hCoeffs
  let A (i : ι) := ‖b.sumOnShort x
    (b.shortIndices.filter (fun m => p.gcdCutoff x < (m.gcd (S.denominator i) : ℝ))) c w (S.point i)‖
  let H := x.dualHeight S.layer.a
  let R : ℝ := S.indices.card
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hPay : x.X ^ (2 - p.delta + S.layer.b) ≤ R * H ^ 2 := by
    rw [← S.layer.sampleCutoff_mul_left_sq x]
    exact mul_le_mul_of_nonneg_right hR (sq_nonneg _)
  have hBudget : x.X ^ (2 - p.delta - p.sigma / 4 + min S.layer.a S.layer.b + 14 * η) ≤
      (R * H ^ 2) * x.X ^ (-p.sigma / 8) := by
    calc
      _ ≤ x.X ^ ((2 - p.delta + S.layer.b) + (-p.sigma / 8)) := by
        apply Real.rpow_le_rpow_of_exponent_le hX₁
        linarith only [hLoss, min_le_right S.layer.a S.layer.b]
      _ = x.X ^ (2 - p.delta + S.layer.b) * x.X ^ (-p.sigma / 8) := Real.rpow_add hX _ _
      _ ≤ _ := mul_le_mul_of_nonneg_right hPay (Real.rpow_nonneg hX.le _)
  change (∑ i ∈ S.indices, A i) ≤ Real.sqrt C * Real.sqrt (C₁ + 1) * R * H * x.X ^ (-p.sigma / 16)
  have hLHS : 0 ≤ ∑ i ∈ S.indices, A i := Finset.sum_nonneg (fun i _ => norm_nonneg _)
  have hRHS : 0 ≤ Real.sqrt C * Real.sqrt (C₁ + 1) * R * H * x.X ^ (-p.sigma / 16) := by
    dsimp only [R]
    exact mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))
      (Nat.cast_nonneg _)) (x.dualHeight_pos _).le) (Real.rpow_nonneg hX.le _)
  apply (sq_le_sq₀ hLHS hRHS).mp
  calc
    _ ≤ R * ∑ i ∈ S.indices, A i ^ 2 := sq_sum_le_card_mul_sum_sq
    _ ≤ R * (C * (C₁ + 1) * ((R * H ^ 2) * x.X ^ (-p.sigma / 8))) := by
      apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
      exact (hTail x S b c w C₁ hC₁ hx hBounds hProduct hCoeffs).trans
        (mul_le_mul_of_nonneg_left hBudget (by positivity))
    _ = _ := by
      simp only [mul_pow, Real.sq_sqrt hC.le, Real.sq_sqrt (show (0 : ℝ) ≤ C₁ + 1 by positivity)]
      rw [← Real.rpow_mul_natCast hX.le, show -p.sigma / 16 * ((2 : ℕ) : ℝ) = -p.sigma / 8 by push_cast; ring]
      ring
/-- Count close pairs of short multiples within the fixed common gcd layer of the sample denominators. -/
def gcdLayerNearPairCount (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ) (η : ℝ) : ℕ :=
  gramNearPairCount x (S.divisibleIndices g) S.point (fun i => shortGcdLayer b g (S.denominator i)) b η

/-- Bound the sum of absolute values over all sample indices by the short-gcd layers and the remaining large-gcd term. -/
theorem bilinear_average_le_gcdLayers (S : DualHeightSamples x p ι) (b : BilinearBox) (c w : ℕ → ℂ)
    {G : ℝ} (hG : 0 ≤ G) :
    (∑ i ∈ S.indices, ‖b.exponentialSum x c w (S.point i)‖) ≤
      (∑ i ∈ S.indices, ‖b.sumOnShort x (b.shortIndices.filter (fun m => G < (m.gcd (S.denominator i) : ℝ)))
        c w (S.point i)‖) +
      ∑ g ∈ Icc 1 ⌊G⌋₊, ∑ i ∈ S.divisibleIndices g,
        ‖b.sumOnShort x (shortGcdLayer b g (S.denominator i)) c w (S.point i)‖ := by
  classical
  let I := Icc 1 ⌊G⌋₊
  let full (i : ι) := b.exponentialSum x c w (S.point i)
  let tail (i : ι) := b.sumOnShort x (b.shortIndices.filter (fun m => G < (m.gcd (S.denominator i) : ℝ)))
    c w (S.point i)
  let part (i : ι) (g : ℕ) := b.sumOnShort x (shortGcdLayer b g (S.denominator i)) c w (S.point i)
  have hSplit (i : ι) (hi : i ∈ S.indices) : full i = tail i + ∑ g ∈ I, part i g := by
    let q := S.denominator i
    let L := b.shortIndices.filter (fun m => (m.gcd q : ℝ) ≤ G)
    let F (m : ℕ) := ∑ j ∈ b.longIndices, c m * w j * (x.damping (m * j : ℕ) : ℂ) *
      frequency (m * j : ℕ) (S.point i)
    have hq : 0 < q := (Finset.mem_Icc.mp (S.dirichlet i hi).1).1
    have hMap : Set.MapsTo (fun m : ℕ => m.gcd q) ↑L ↑I := by
      intro m hm
      exact mem_Icc.mpr ⟨Nat.gcd_pos_of_pos_right _ hq, Nat.le_floor (mem_filter.mp hm).2⟩
    have hLayer (g : ℕ) (hg : g ∈ I) : L.filter (fun m => m.gcd q = g) = shortGcdLayer b g q := by
      have hgR : (g : ℝ) ≤ G := (Nat.le_floor_iff hG).mp (mem_Icc.mp hg).2
      ext m
      simp only [L, Finset.mem_filter, shortGcdLayer]
      exact ⟨fun h => ⟨h.1.1, h.2⟩, fun h => ⟨⟨h.1, by rwa [h.2]⟩, h.2⟩⟩
    have hLow : (∑ m ∈ L, F m) = ∑ g ∈ I, part i g := by
      rw [← Finset.sum_fiberwise_of_maps_to hMap F]
      apply Finset.sum_congr rfl
      intro g hg
      change (∑ m ∈ L.filter (fun m => m.gcd q = g), F m) = _
      rw [hLayer g hg]
      rfl
    have hPartition : (∑ m ∈ b.shortIndices, F m) = tail i + ∑ m ∈ L, F m := by
      rw [add_comm]
      change _ = (∑ m ∈ L, F m) + ∑ m ∈ b.shortIndices.filter (fun m => G < (m.gcd q : ℝ)), F m
      simpa [L, not_le] using (sum_filter_add_sum_filter_not b.shortIndices (fun m => (m.gcd q : ℝ) ≤ G) F).symm
    exact hPartition.trans (by rw [hLow])
  have hZero (i : ι) (g : ℕ) (h : ¬ g ∣ S.denominator i) : part i g = 0 := by
    have hEmpty : shortGcdLayer b g (S.denominator i) = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro m hm
      have hmEq := (mem_filter.mp hm).2
      apply h
      exact hmEq ▸ Nat.gcd_dvd_right m (S.denominator i)
    simp [part, hEmpty, BilinearBox.sumOnShort]
  have hSum : (∑ i ∈ S.indices, ∑ g ∈ I, ‖part i g‖) =
      ∑ g ∈ I, ∑ i ∈ S.divisibleIndices g, ‖part i g‖ := by
    rw [Finset.sum_comm]
    apply sum_congr rfl
    intro g _
    rw [divisibleIndices, Finset.sum_filter]
    exact sum_congr rfl (fun i _ => by by_cases h : g ∣ S.denominator i <;> simp [h, hZero i g])
  change (∑ i ∈ S.indices, ‖full i‖) ≤ (∑ i ∈ S.indices, ‖tail i‖) +
    ∑ g ∈ I, ∑ i ∈ S.divisibleIndices g, ‖part i g‖
  calc
    _ ≤ ∑ i ∈ S.indices, (‖tail i‖ + ∑ g ∈ I, ‖part i g‖) := by
      apply sum_le_sum
      intro i hi
      rw [hSplit i hi]
      exact (norm_add_le _ _).trans (add_le_add le_rfl (norm_sum_le _ _))
    _ = _ := by rw [Finset.sum_add_distrib, hSum]

/-- Cauchy–Schwarz in the long coordinate, with each Dirichlet sample retained as an index. -/
theorem has_gcdLayer_dualBound (p : DualHeightParameters) (η : ℝ) (hη : 0 < η) (L : ℕ) :
    ∃ ε C : ℝ, 0 < ε ∧ 0 < C ∧ ∀ (x : Scale) {ι : Type*} (S : DualHeightSamples x p ι)
      (g : ℕ) (b : BilinearBox) (c w : ℕ → ℂ),
      b.productScale ≤ x.X * x.log ^ 2 → b.CoefficientsBounded c w (x.X ^ ε) →
      (∑ i ∈ S.divisibleIndices g, ‖b.sumOnShort x (shortGcdLayer b g (S.denominator i)) c w (S.point i)‖) ≤
        C * b.P * x.X ^ η * Real.sqrt (S.gcdLayerNearPairCount b g η) + C * x.X ^ (-(L : ℝ)) := by
  obtain ⟨ε, C, hε, hC, hGram⟩ := gram_dualBound_on_points η hη L
  refine ⟨ε, C, hε, hC, ?_⟩
  intro x ι S g b c w hW hcw
  exact hGram x (S.divisibleIndices g) S.point (fun i => shortGcdLayer b g (S.denominator i)) b c w
    (fun i _ => Finset.filter_subset _ _) ((Nat.cast_le.mpr (Finset.card_filter_le _ _)).trans S.card_le_three_mul)
    hW hcw
/-- Integer Gram rows for a pair of samples after removing their common gcd and scaling their offsets. -/
def collisionRows (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ) (B G η : ℝ) (i j : ι) :
    Finset GramRow :=
  let Q := S.denominator i / g
  let Q' := S.denominator j / g
  let P := (Q : ℝ) * (Q' : ℝ)
  gramRows Q Q' (S.numerator i) (S.numerator j) (b.M / (g : ℝ)) B G
    (P * ((g : ℝ) * S.offset i)) (P * ((g : ℝ) * S.offset j)) (P * (x.X ^ η / b.P))

/-- The residual cap for the collision rows used in the simultaneous folded counts. -/
theorem collisionRows_rankOne_card_le (S : DualHeightSamples x p ι) (b : BilinearBox)
    (g : ℕ) {B G η : ℝ} (hB : 0 ≤ B) (i j : ι) (hRank : rowRank (S.collisionRows b g B G η i j) = 1) :
    ((S.collisionRows b g B G η i j).card : ℝ) ≤ 2 * B := by
  classical
  refine gramRows_rankOne_card_le_of_residual _ hB hRank ?_ ?_
  · intro v hv
    unfold collisionRows gramRows at hv
    exact (Finset.mem_filter.mp hv).2.1
  · intro v hv
    unfold collisionRows gramRows at hv
    have hBox := (Finset.mem_filter.mp hv).1
    have hi : v 2 ∈ Icc (-⌊B⌋) ⌊B⌋ := by simpa using Fintype.mem_piFinset.mp hBox 2
    obtain ⟨hlo, hhi⟩ := mem_Icc.mp hi
    refine abs_le.mpr ⟨?_, Int.le_floor.mp hhi⟩
    have hR : -(⌊B⌋ : ℤ) ≤ (v 2 : ℝ) := by exact_mod_cast hlo
    linarith only [hR, Int.floor_le B]

/-- Use a rank-one Gram pair at its two actual sample points. -/
theorem rankOne_actualPhases (S : DualHeightSamples x p ι) (b : BilinearBox)
    {g : ℕ} (hg : 0 < g) {i j : ι} (hi : i ∈ S.divisibleIndices g) (hj : j ∈ S.divisibleIndices g)
    {B G η : ℝ} :
    let rows := S.collisionRows b g B G η i j
    let J : ℝ := rows.card
    let r := Real.sqrt (x.X ^ η / (b.P * J))
    rowRank rows = 1 → 16 * x.X ^ η ≤ b.P * J →
      ∃ k : ℕ, 0 < k ∧ (k : ℝ) ≤ 8 * (b.M / (g : ℝ)) / (J * r) ∧
        max ‖(g * k) • S.point i‖ ‖(g * k) • S.point j‖ ≤ 16 * r := by
  intro rows J r hRank hSmall
  let Q := S.denominator i / g
  let Q' := S.denominator j / g
  let P := (Q : ℝ) * (Q' : ℝ)
  obtain ⟨hi, hgi⟩ := mem_filter.mp hi
  obtain ⟨hj, hgj⟩ := mem_filter.mp hj
  have hQ : 0 < Q := Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp (S.dirichlet i hi).1).1 hgi) hg
  have hQ' : 0 < Q' := Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp (S.dirichlet j hj).1).1 hgj) hg
  have hP : 0 < P := mul_pos (Nat.cast_pos.mpr hQ) (Nat.cast_pos.mpr hQ')
  have hPow : 0 < x.X ^ η := Real.rpow_pos_of_pos (by linarith [x.two_le]) _
  have hbP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hPJ : 0 < b.P * J := (mul_pos (by norm_num) hPow).trans_le hSmall
  have hJ : 0 < J := pos_of_mul_pos_right hPJ hbP.le
  have hr : 0 < r := Real.sqrt_pos_of_pos (div_pos hPow hPJ)
  have hrEq : r ^ 2 = x.X ^ η / (b.P * J) := Real.sq_sqrt (div_nonneg hPow.le hPJ.le)
  have hrSmall : 16 * r ^ 2 ≤ 1 := by
    rw [hrEq, ← mul_div_assoc, div_le_iff₀ hPJ, one_mul]
    exact hSmall
  have hr₁ : 4 * r ≤ 1 := by
    apply (sq_le_sq₀ (by positivity) zero_le_one).mp
    simpa only [mul_pow, one_pow, show (4 : ℝ) ^ 2 = 16 by norm_num] using hrSmall
  have hScaled : 16 * (P * (x.X ^ η / b.P)) ≤ P * J * (4 * r) ^ 2 := by
    rw [mul_pow, hrEq]
    field_simp [hbP.ne', hJ.ne']
    norm_num
  obtain ⟨k, hk, hkSize, hkFolded⟩ := gramRows_rankOne_foldedMultiplier Q Q' (S.numerator i)
    (S.numerator j) hQ hQ' ((g : ℝ) * S.offset i) ((g : ℝ) * S.offset j)
    (div_pos (zero_lt_one.trans_le b.one_le_M) (Nat.cast_pos.mpr hg))
    (mul_nonneg hP.le (div_nonneg hPow.le hbP.le)) (show 0 < 4 * r by positivity) hr₁
    hRank hScaled
  refine ⟨k, hk, hkSize.trans_eq ?_, ?_⟩
  · change 32 * (b.M / (g : ℝ)) / (J * (4 * r)) = 8 * (b.M / (g : ℝ)) / (J * r)
    ring
  · rw [← S.smul_point_eq_reduced hi hg hgi, ← S.smul_point_eq_reduced hj hg hgj,
      smul_smul, smul_smul] at hkFolded
    simpa only [mul_comm k g, show (4 : ℝ) * (4 * r) = 16 * r by ring] using hkFolded

/-- The full-rank sheared volume depends only on the two short lengths and the normalized width. -/
theorem has_rankThree_collisionRows_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (p : DualHeightParameters) {ι : Type*} (S : DualHeightSamples x p ι)
      (b : BilinearBox) {g : ℕ}, 0 < g → ∀ {i j : ι}, i ∈ S.divisibleIndices g → j ∈ S.divisibleIndices g →
      ∀ B G η : ℝ, rowRank (S.collisionRows b g B G η i j) = 3 →
      ((S.collisionRows b g B G η i j).card : ℝ) ≤ C * (b.M / (g : ℝ)) ^ 2 * (x.X ^ η / b.P) := by
  obtain ⟨C, hC, hGram⟩ := gramRows_rankThreeBound
  refine ⟨C, hC, ?_⟩
  intro x p ι S b g hg i j hi hj B G η hRank
  let Q := S.denominator i / g
  let Q' := S.denominator j / g
  let P := (Q : ℝ) * (Q' : ℝ)
  obtain ⟨hi, hgi⟩ := mem_filter.mp hi
  obtain ⟨hj, hgj⟩ := mem_filter.mp hj
  have hQ : 0 < Q := Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp (S.dirichlet i hi).1).1 hgi) hg
  have hQ' : 0 < Q' := Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp (S.dirichlet j hj).1).1 hgj) hg
  have hP : 0 < P := mul_pos (Nat.cast_pos.mpr hQ) (Nat.cast_pos.mpr hQ')
  have hPow : 0 < x.X ^ η := Real.rpow_pos_of_pos (by linarith [x.two_le]) _
  have hbP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have h := hGram Q Q' (S.numerator i) (S.numerator j) (b.M / (g : ℝ)) B G
    (P * ((g : ℝ) * S.offset i)) (P * ((g : ℝ) * S.offset j)) (P * (x.X ^ η / b.P))
    hQ hQ' (div_pos (zero_lt_one.trans_le b.one_le_M) (Nat.cast_pos.mpr hg))
    (mul_pos hP (div_pos hPow hbP)) hRank
  refine h.trans_eq ?_
  change _ / P = _
  field_simp [hP.ne']

end DualHeightSamples

end LeanGoldbach
