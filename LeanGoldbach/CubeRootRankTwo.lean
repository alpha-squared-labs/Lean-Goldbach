/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGram
import Mathlib.NumberTheory.Harmonic.Bounds

/-! The rank-two normal and the actual folded phases for (DLV-E50). -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- A congruence between reduced numerators bounds the distance of a multiplied phase to zero. -/
private theorem norm_reducedPhase_le_of_modEq {Q Q' a k : ℕ} (hQ : 0 < Q) (hQ' : 0 < Q')
    (τ : ℝ) (D : ℤ)
    (hD : Int.ModEq ((Q : ℤ) * (Q' : ℤ)) D (-(k : ℤ) * (a : ℤ) * (Q' : ℤ))) :
    ‖k • (((a : ℝ) / Q + τ : ℝ) : Circle)‖ ≤
      |(D : ℝ) - ((Q : ℝ) * (Q' : ℝ) * τ) * k| / ((Q : ℝ) * (Q' : ℝ)) := by
  have hQR : (0 : ℝ) < Q := Nat.cast_pos.mpr hQ
  have hQ'R : (0 : ℝ) < Q' := Nat.cast_pos.mpr hQ'
  obtain ⟨m, hm⟩ := hD.dvd
  have hmR : -(k : ℝ) * a * Q' - D = (Q : ℝ) * Q' * m := by exact_mod_cast hm
  have hPhase : (k : ℝ) * ((a : ℝ) / Q + τ) =
      (((Q : ℝ) * Q' * τ) * k - D) / ((Q : ℝ) * Q') - m := by
    field_simp [hQR.ne', hQ'R.ne']
    linear_combination -hmR
  have hm₀ : ((m : ℝ) : Circle) = 0 :=
    (AddCircle.coe_eq_zero_iff (1 : ℝ)).2 ⟨m, by simp [zsmul_eq_mul]⟩
  rw [← AddCircle.coe_nsmul, nsmul_eq_mul, hPhase, AddCircle.coe_sub, hm₀, sub_zero]
  exact (circle_norm_coe_le_abs _).trans_eq
    (by rw [abs_div, abs_of_pos (mul_pos hQR hQ'R), abs_sub_comm])

/-- Packing consecutive multiplier blocks around a perturbed reduced rational phase. -/
private theorem perturbedRational_multiplierCount {Q : ℕ} {a : ℤ} {α K radius : ℝ}
    (hQ : 0 < Q) (ha : Int.gcd a Q = 1) (hα : |α - a / (Q : ℝ)| ≤ 1 / (Q : ℝ) ^ 2)
    (hK : 0 ≤ K) (hRadius : 0 ≤ radius) :
    (((Icc 1 ⌊K⌋₊).filter (fun k : ℕ => ‖(((k : ℝ) * α : ℝ) : Circle)‖ ≤ radius)).card : ℝ) ≤
      8 * (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * radius) := by
  classical
  let θ (k : ℕ) : Circle := (((k : ℝ) * α : ℝ) : Circle)
  let L := Q / 2 + 1
  let I := (Icc 1 ⌊K⌋₊).filter (fun k : ℕ => ‖θ k‖ ≤ radius)
  let J := Finset.range (⌊2 * K / (Q : ℝ)⌋₊ + 1)
  have hQR : (0 : ℝ) < Q := Nat.cast_pos.mpr hQ
  have hMap (k : ℕ) (hk : k ∈ I) : k / L ∈ J := by
    have hkK : (k : ℝ) ≤ K :=
      (Nat.le_floor_iff hK).mp (mem_Icc.mp (mem_filter.mp hk).1).2
    have hL : (Q : ℝ) ≤ 2 * (L : ℝ) := by
      exact_mod_cast (show Q ≤ 2 * L by dsimp [L]; omega)
    have hKL : ((k / L : ℕ) : ℝ) * L ≤ K :=
      (show ((k / L : ℕ) : ℝ) * L ≤ k by exact_mod_cast Nat.div_mul_le_self k L).trans hkK
    have hKQ : ((k / L : ℕ) : ℝ) ≤ 2 * K / (Q : ℝ) := by
      apply (le_div_iff₀ hQR).mpr
      linarith only [hKL, mul_le_mul_of_nonneg_left hL (Nat.cast_nonneg (k / L))]
    exact mem_range.mpr (Nat.lt_succ_of_le (Nat.le_floor hKQ))
  have hBlock (j : ℕ) : ((I.filter (fun k => k / L = j)).card : ℝ) ≤ 4 * (1 + (Q : ℝ) * radius) := by
    let B := I.filter (fun k => k / L = j)
    have hSep (k : ℕ) (hk : k ∈ B) (l : ℕ) (hl : l ∈ B) (hne : k ≠ l) :
        1 / (2 * (Q : ℝ)) ≤ ‖θ k - θ l‖ := by
      have hlk := (mem_filter.mp hk).2.trans (mem_filter.mp hl).2.symm
      have h := TauCeti.one_div_two_mul_le_distInt_sub_of_div_eq ha hα hlk hne
      rwa [TauCeti.distInt_eq_norm, AddCircle.coe_sub] at h
    have hPacking := arcMultiplicity_le_of_separated B θ radius (1 / (2 * (Q : ℝ)))
      (by positivity) hSep 0
    have hFilter : B.filter (fun k => (0 : Circle) ∈ centeredArc (θ k) radius) = B := by
      refine filter_true_of_mem (fun k hk => ?_)
      rw [centeredArc_eq_closedBall, Metric.mem_closedBall, dist_eq_norm, zero_sub, norm_neg]
      exact (mem_filter.mp (mem_filter.mp hk).1).2
    rw [arcMultiplicity, hFilter, div_div_eq_mul_div, div_one, mul_comm radius] at hPacking
    have hCard : (B.card : ℝ) ≤ 2 * (⌈2 * (Q : ℝ) * radius⌉₊ : ℝ) + 1 := by exact_mod_cast hPacking
    have hCeil := Nat.ceil_lt_add_one (mul_nonneg (show 0 ≤ 2 * (Q : ℝ) by positivity) hRadius)
    change (B.card : ℝ) ≤ _
    linarith only [hCard, hCeil]
  have hParts : (I.card : ℝ) = ∑ j ∈ J, ((I.filter (fun k => k / L = j)).card : ℝ) := by
    simpa only [Finset.sum_const, nsmul_eq_mul, mul_one] using
      (Finset.sum_fiberwise_of_maps_to hMap (fun _ => (1 : ℝ))).symm
  have hJ : (J.card : ℝ) ≤ 1 + 2 * K / (Q : ℝ) := by
    have h := Nat.floor_le (show 0 ≤ 2 * K / (Q : ℝ) by positivity)
    simpa only [J, card_range, Nat.cast_add, Nat.cast_one, add_comm] using add_le_add_right h 1
  change (I.card : ℝ) ≤ _
  calc
    _ ≤ ∑ _j ∈ J, (4 * (1 + (Q : ℝ) * radius)) :=
      hParts.le.trans (sum_le_sum (fun j _ => hBlock j))
    _ = (J.card : ℝ) * (4 * (1 + (Q : ℝ) * radius)) := by rw [sum_const, nsmul_eq_mul]
    _ ≤ (1 + 2 * K / (Q : ℝ)) * (4 * (1 + (Q : ℝ) * radius)) :=
      mul_le_mul_of_nonneg_right hJ (by positivity)
    _ ≤ 8 * (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * radius) := by
      rw [show 8 * (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * radius) =
        (2 * (1 + K / (Q : ℝ))) * (4 * (1 + (Q : ℝ) * radius)) by ring]
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      rw [mul_div_assoc, mul_add]
      linarith

namespace DualHeightSamples

variable {x : Scale} {p : DualHeightParameters} {ι : Type*}
/-- Bounds the number of admissible folded multipliers by the corresponding spacing estimate. -/
theorem foldedMultipliers_card_le (S : DualHeightSamples x p ι) {g : ℕ} (hg : 0 < g)
    {i : ι} (hi : i ∈ S.divisibleIndices g) {K radius : ℝ} (hK : 0 ≤ K) (hRadius : 0 ≤ radius) :
    let Q := S.denominator i / g
    (((Icc 1 ⌊K⌋₊).filter (fun k : ℕ => ‖(g * k) • S.point i‖ ≤ radius)).card : ℝ) ≤
      8 * (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * radius) := by
  dsimp only
  let Q := S.denominator i / g
  let a := S.numerator i
  let α : ℝ := (a : ℝ) / Q + (g : ℝ) * S.offset i
  obtain ⟨hi, hgi⟩ := mem_filter.mp hi
  obtain ⟨hq, ha, hβ, _⟩ := S.dirichlet i hi
  have hQ : 0 < Q := Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp hq).1 hgi) hg
  have hQR : (0 : ℝ) < Q := Nat.cast_pos.mpr hQ
  have hgR : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hD : (0 : ℝ) < x.D := Nat.cast_pos.mpr x.D_pos
  have hqeq : (Q : ℝ) * (g : ℝ) = S.denominator i := by exact_mod_cast Nat.div_mul_cancel hgi
  have hQD : Q ≤ x.D := (Nat.div_le_self _ _).trans (mem_Icc.mp hq).2
  have hCoprime : Int.gcd (a : ℤ) (Q : ℤ) = 1 := by
    rw [Int.gcd_natCast_natCast]
    exact ((mem_filter.mp ha).2.of_dvd_right (Nat.div_dvd_of_dvd hgi)).gcd_eq_one
  have hα : |α - (a : ℤ) / (Q : ℝ)| ≤ 1 / (Q : ℝ) ^ 2 := by
    dsimp only [α]
    rw [Int.cast_natCast, add_sub_cancel_left, abs_mul, abs_of_pos hgR]
    calc
      _ ≤ (g : ℝ) * x.dirichletRadius (S.denominator i) := mul_le_mul_of_nonneg_left hβ hgR.le
      _ = 1 / ((Q : ℝ) * x.D) := by
        rw [Scale.dirichletRadius, ← hqeq]
        field_simp [hQR.ne', hgR.ne', hD.ne']
      _ ≤ _ := by
        apply one_div_le_one_div_of_le (sq_pos_of_pos hQR)
        rw [pow_two]
        exact mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hQD) hQR.le
  have hPhase (k : ℕ) : (g * k) • S.point i = (((k : ℝ) * α : ℝ) : Circle) := by
    rw [mul_comm g k, ← smul_smul, S.smul_point_eq_reduced hi hg hgi,
      ← AddCircle.coe_nsmul, nsmul_eq_mul]
  simp_rw [hPhase]
  exact perturbedRational_multiplierCount hQ hCoprime hα hK hRadius

/-- Count partner indices with a common multiplier, keeping repeated denominators. -/
theorem foldedPartnerCount_le (S : DualHeightSamples x p ι) {g : ℕ} (hg : 0 < g)
    {i : ι} (hi : i ∈ S.divisibleIndices g) {η C K radius : ℝ}
    (hC : 0 ≤ C) (hFold : DualHeightSampleBound S η C)
    (hK : 0 ≤ K) (hLimit : (g : ℝ) * K ≤ x.X) (hRadius : 0 ≤ radius) (hHalf : radius ≤ 1 / 2)
    (partners : Finset ι) (hSubset : partners ⊆ S.indices)
    (hPartner : ∀ j ∈ partners, ∃ k : ℕ, 0 < k ∧ (k : ℝ) ≤ K ∧
      max ‖(g * k) • S.point i‖ ‖(g * k) • S.point j‖ ≤ radius) :
    let Q := S.denominator i / g
    (partners.card : ℝ) ≤ (8 * (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * radius)) *
      (C * x.X ^ (1 / 2 + min S.layer.a S.layer.b + η) * (radius + (g : ℝ) * K / x.X)) := by
  classical
  dsimp only
  let I := (Icc 1 ⌊K⌋₊).filter (fun k : ℕ => ‖(g * k) • S.point i‖ ≤ radius)
  let F (k : ℕ) := S.foldedFiber (g * k) radius
  let B := C * x.X ^ (1 / 2 + min S.layer.a S.layer.b + η) * (radius + (g : ℝ) * K / x.X)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hSub : partners ⊆ I.biUnion F := by
    intro j hj
    obtain ⟨k, hk, hkK, hR⟩ := hPartner j hj
    obtain ⟨hiR, hjR⟩ := max_le_iff.mp hR
    exact mem_biUnion.mpr ⟨k, mem_filter.mpr ⟨mem_Icc.mpr ⟨hk, Nat.le_floor hkK⟩, hiR⟩,
      mem_filter.mpr ⟨hSubset hj, hjR⟩⟩
  have hF (k : ℕ) (hk : k ∈ I) : ((F k).card : ℝ) ≤ B := by
    obtain ⟨hk₀, hkK⟩ := mem_Icc.mp (mem_filter.mp hk).1
    have hkR := (Nat.le_floor_iff hK).mp hkK
    have hgk : ((g * k : ℕ) : ℝ) ≤ (g : ℝ) * K := by
      rw [Nat.cast_mul]
      exact mul_le_mul_of_nonneg_left hkR (Nat.cast_nonneg _)
    have h := hFold.2 (g * k) radius (Nat.mul_pos hg hk₀) (hgk.trans hLimit) hRadius hHalf
    exact h.trans (mul_le_mul_of_nonneg_left
      (add_le_add_right (div_le_div_of_nonneg_right hgk hX.le) _) (by positivity))
  calc
    _ ≤ ∑ k ∈ I, ((F k).card : ℝ) := by
      exact_mod_cast (card_le_card hSub).trans (card_biUnion_le (s := I) (t := F))
    _ ≤ ∑ _k ∈ I, B := sum_le_sum hF
    _ = (I.card : ℝ) * B := by rw [sum_const, nsmul_eq_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right (S.foldedMultipliers_card_le hg hi hK hRadius) (by positivity)

/-- A rank-two collision set with a subunit normal radius produces one positive
multiplier for both actual sample points. Its bounds involve the normalized
width of the row set, so the two reduced denominators may coincide. -/
theorem has_rankTwo_collisionRows_phases :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (p : DualHeightParameters) {ι : Type*}
      (S : DualHeightSamples x p ι) (b : BilinearBox) {g : ℕ}, 0 < g →
      ∀ {i j : ι}, i ∈ S.divisibleIndices g → j ∈ S.divisibleIndices g →
      ∀ B G η : ℝ,
      let rows := S.collisionRows b g B G η i j
      let J : ℝ := rows.card
      let radius := C * (b.M / (g : ℝ)) * x.X ^ η / (b.P * J)
      rowRank rows = 2 → radius < 1 →
      ∃ k : ℕ, 0 < k ∧ (k : ℝ) ≤ C * (b.M / (g : ℝ)) ^ 2 / J ∧
        max ‖(g * k) • S.point i‖ ‖(g * k) • S.point j‖ ≤ radius := by
  obtain ⟨C, hC, hNormal⟩ := gramRows_rankTwoNormal
  refine ⟨C, hC, ?_⟩
  intro x p ι S b g hg i j hi hj B G η rows J radius hRank hRadius
  let Q := S.denominator i / g
  let Q' := S.denominator j / g
  let D := (Q : ℝ) * (Q' : ℝ)
  let A := b.M / (g : ℝ)
  let τ := (g : ℝ) * S.offset i
  let τ' := (g : ℝ) * S.offset j
  let width := D * (x.X ^ η / b.P)
  obtain ⟨hi, hgi⟩ := mem_filter.mp hi
  obtain ⟨hj, hgj⟩ := mem_filter.mp hj
  have hQ : 0 < Q := Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp (S.dirichlet i hi).1).1 hgi) hg
  have hQ' : 0 < Q' := Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp (S.dirichlet j hj).1).1 hgj) hg
  have hD : 0 < D := mul_pos (Nat.cast_pos.mpr hQ) (Nat.cast_pos.mpr hQ')
  have hA : 0 < A := div_pos (zero_lt_one.trans_le b.one_le_M) (Nat.cast_pos.mpr hg)
  have hP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hPow : 0 < x.X ^ η := Real.rpow_pos_of_pos (by linarith [x.two_le]) _
  have hWidth : 0 < width := mul_pos hD (div_pos hPow hP)
  have hJ : 0 < J := by
    apply Nat.cast_pos.mpr (Finset.card_pos.mpr ?_)
    by_contra! hEmpty
    unfold rowRank at hRank
    have hSet : (rows : Set GramRow) = ∅ := by rw [hEmpty, Finset.coe_empty]
    rw [hSet, Set.image_empty, Submodule.span_empty, finrank_bot] at hRank
    omega
  obtain ⟨D₁, D₂, k, hNonzero, hk, _, hD₁, hD₂, hkBound, hMod₁, hMod₂⟩ :=
    hNormal Q Q' (S.numerator i) (S.numerator j) A B G (D * τ) (D * τ') width hQ hQ' hA hWidth hRank
  have hNormalize (d : ℤ) (t : ℝ) (h : |(d : ℝ) - t * k| ≤ C * A * width / J) :
      |(d : ℝ) - t * k| / D ≤ radius := by
    calc
      _ ≤ (C * A * width / J) / D := div_le_div_of_nonneg_right h hD.le
      _ = radius := by
        dsimp only [width, radius, A]
        field_simp [hD.ne', hJ.ne', hP.ne']
  have hPhase₁ := hNormalize D₁ (D * τ) hD₁
  have hPhase₂ := hNormalize D₂ (D * τ') hD₂
  have hkPos : 0 < k := by
    by_contra! hn
    have hkZero : k = 0 := le_antisymm hn hk
    have hZero (d : ℤ) (hMod : Int.ModEq ((Q : ℤ) * (Q' : ℤ)) d 0)
        (hPhase : |(d : ℝ)| / D ≤ radius) : d = 0 := by
      have hAbs := (div_lt_iff₀ hD).mp (hPhase.trans_lt hRadius)
      apply Int.eq_zero_of_abs_lt_dvd (Int.modEq_zero_iff_dvd.mp hMod)
      exact_mod_cast (show |(d : ℝ)| < (Q : ℝ) * (Q' : ℝ) by simpa only [one_mul] using hAbs)
    have h₁ := hZero D₁ (by simpa [hkZero] using hMod₁) (by simpa [hkZero] using hPhase₁)
    have h₂ := hZero D₂ (by simpa [hkZero] using hMod₂) (by simpa [hkZero] using hPhase₂)
    exact hNonzero.elim (fun h => h h₁) (fun h => h.elim (fun h => h h₂) (fun h => h hkZero))
  let kNat := k.toNat
  have hkInt : (kNat : ℤ) = k := Int.toNat_of_nonneg hk
  have hkReal : (kNat : ℝ) = (k : ℝ) := by exact_mod_cast hkInt
  have hkNat : 0 < kNat := by exact_mod_cast (show 0 < (kNat : ℤ) by rw [hkInt]; exact hkPos)
  refine ⟨kNat, hkNat, ?_, max_le ?_ ?_⟩
  · rw [hkReal]
    exact hkBound
  · have h₁ := norm_reducedPhase_le_of_modEq hQ hQ' τ D₁
      (k := kNat) (by simpa only [hkInt] using hMod₁)
    rw [← S.smul_point_eq_reduced hi hg hgi, smul_smul, mul_comm kNat g] at h₁
    exact h₁.trans (by simpa only [hkReal] using hPhase₁)
  · have h₂ := norm_reducedPhase_le_of_modEq hQ' hQ τ' D₂ (k := kNat) (by
      simpa only [hkInt, mul_comm (Q' : ℤ) (Q : ℤ)] using hMod₂)
    rw [← S.smul_point_eq_reduced hj hg hgj, smul_smul, mul_comm kNat g,
      mul_comm (Q' : ℝ) (Q : ℝ)] at h₂
    exact h₂.trans (by simpa only [hkReal] using hPhase₂)

/-- The common multiplier and folding radius on a level with at least
`level * (Hₐ / P)²` collision rows. -/
theorem has_rankTwo_collisionRows_phasesAtLevel (p : DualHeightParameters)
    {τ : ℝ} (hτ : 0 < τ) (hτsmall : τ ≤ 1 / 24) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type*} (S : DualHeightSamples x p ι) (b : BilinearBox)
      {g : ℕ} (η level : ℝ), X₀ ≤ x.X → 0 < g → η ≤ τ / 3 →
        b.productScale ≤ x.X * x.log ^ 2 → x.X ^ (-p.sigma / 4) ≤ level →
        let a := S.layer.a
        let v := b.deficit x
        let K := C * x.X ^ (1 / 2 + a - 2 * v + τ) / ((g : ℝ) ^ 2 * level)
        let radius := C * x.X ^ (-1 / 2 + a - v + τ) / ((g : ℝ) * level)
        0 ≤ K ∧ 0 ≤ radius ∧ radius ≤ 1 / 2 ∧ (g : ℝ) * K / x.X ≤ radius ∧
          ∀ {i j : ι}, i ∈ S.divisibleIndices g → j ∈ S.divisibleIndices g →
            ∀ B G : ℝ, let rows := S.collisionRows b g B G η i j
            rowRank rows = 2 → level * (x.dualHeight a / b.P) ^ 2 ≤ (rows.card : ℝ) →
            ∃ k : ℕ, 0 < k ∧ (k : ℝ) ≤ K ∧
              max ‖(g * k) • S.point i‖ ‖(g * k) • S.point j‖ ≤ radius := by
  obtain ⟨C, hC, hNormal⟩ := has_rankTwo_collisionRows_phases
  obtain ⟨X₁, hX₁, hLogPower⟩ := Scale.eventually_log_pow_le_rpow 2 (τ / 3) (by positivity)
  have hSmall : ∀ᶠ X : ℝ in Filter.atTop, C * X ^ (-(1 / 4 : ℝ)) < 1 / 2 :=
    (((tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 1 / 4)).const_mul C).eventually_lt_const
      (by simp : C * 0 < 1 / 2))
  obtain ⟨X₂, hX₂⟩ := Filter.eventually_atTop.mp hSmall
  refine ⟨C, max X₁ (max X₂ (Real.exp 1)), hC, hX₁.trans (le_max_left _ _), ?_⟩
  intro x ι S b g η level hx hg hη hY hLevel a v K radius
  have hX₀ : 0 < x.X := by linarith [x.two_le]
  have hX : 1 ≤ x.X := by linarith [x.two_le]
  have hLog : 1 ≤ x.log := by
    have h := (le_max_right X₂ (Real.exp 1)).trans ((le_max_right X₁ _).trans hx)
    unfold Scale.log
    simpa only [Real.log_exp] using Real.log_le_log (Real.exp_pos 1) (by linarith : Real.exp 1 ≤ 2 * x.X)
  have hYBound : b.productScale ≤ x.X ^ (1 - v + τ / 3) := by
    rw [Real.rpow_add hX₀]
    exact (b.productScale_le_rpow x hLog hY).trans
      (mul_le_mul_of_nonneg_left (hLogPower x ((le_max_left X₁ _).trans hx)) (by positivity))
  have hBase : 0 < x.X ^ (-p.sigma / 4) := Real.rpow_pos_of_pos hX₀ _
  have hLevelPos : 0 < level := hBase.trans_le hLevel
  have hg₀ : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hg₁ : (1 : ℝ) ≤ g := by exact_mod_cast hg
  have hv : 0 ≤ v := le_max_left _ _
  have hK : 0 ≤ K := by dsimp [K]; positivity
  have hRadius : 0 ≤ radius := by dsimp [radius]; positivity
  have hHalf : radius ≤ 1 / 2 := by
    have hExp : -1 / 2 + a - v + τ + p.sigma / 4 ≤ -(1 / 4 : ℝ) := by
      linarith only [S.layer.a_le_delta, p.sigma_gap, p.delta_lt, p.sigma_pos, hτsmall, hv]
    calc
      _ ≤ (C * x.X ^ (-1 / 2 + a - v + τ)) / x.X ^ (-p.sigma / 4) :=
        div_le_div_of_nonneg_left (by positivity) hBase
          (hLevel.trans (le_mul_of_one_le_left hLevelPos.le hg₁))
      _ = C * x.X ^ (-1 / 2 + a - v + τ + p.sigma / 4) := by
        rw [mul_div_assoc, ← Real.rpow_sub hX₀]
        congr 2
        ring
      _ ≤ C * x.X ^ (-(1 / 4 : ℝ)) := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hX hExp) hC.le
      _ ≤ 1 / 2 := (hX₂ x.X ((le_max_left X₂ _).trans ((le_max_right X₁ _).trans hx))).le
  have hCut : (g : ℝ) * K / x.X ≤ radius := by
    calc
      _ = C * (x.X ^ (1 / 2 + a - 2 * v + τ) / x.X) / ((g : ℝ) * level) := by
        dsimp only [K]
        field_simp [hg₀.ne', hLevelPos.ne', hX₀.ne']
      _ = C * x.X ^ (-1 / 2 + a - 2 * v + τ) / ((g : ℝ) * level) := by
        rw [← Real.rpow_sub_one hX₀.ne']
        congr 3
        ring
      _ ≤ radius := by
        apply div_le_div_of_nonneg_right _ (by positivity)
        exact mul_le_mul_of_nonneg_left
          (Real.rpow_le_rpow_of_exponent_le hX (by linarith only [hv])) hC.le
  refine ⟨hK, hRadius, hHalf, hCut, ?_⟩
  intro i j hi hj B G rows hRank hRows
  let J : ℝ := rows.card
  let H := x.dualHeight a
  have hP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hProd : 0 < b.productScale := mul_pos (zero_lt_one.trans_le b.one_le_M) hP
  have hH : 0 < H := x.dualHeight_pos a
  have hJ : 0 < J := (mul_pos hLevelPos (sq_pos_of_pos (div_pos hH hP))).trans_le hRows
  have hHeight : H ^ 2 = x.X ^ (3 / 2 - a) := x.dualHeight_sq a
  have hPay : level * H ^ 2 ≤ J * b.P ^ 2 := by
    apply (div_le_iff₀ (sq_pos_of_pos hP)).mp
    simpa only [div_pow, ← mul_div_assoc] using hRows
  have hRadiusBound : C * (b.M / (g : ℝ)) * x.X ^ η / (b.P * J) ≤ radius := by
    calc
      _ = C * (b.productScale * x.X ^ η / ((g : ℝ) * (J * b.P ^ 2))) := by
        unfold BilinearBox.productScale
        field_simp [hg₀.ne', hP.ne', hJ.ne']
      _ ≤ C * (x.X ^ (1 - v + τ / 3) * x.X ^ η / ((g : ℝ) * (level * H ^ 2))) := by
        apply mul_le_mul_of_nonneg_left _ hC.le
        exact div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_right hYBound (by positivity))
          (by positivity) (mul_le_mul_of_nonneg_left hPay hg₀.le)
      _ = C * x.X ^ (-1 / 2 + a - v + τ / 3 + η) / ((g : ℝ) * level) := by
        rw [hHeight, ← Real.rpow_add hX₀,
          show -1 / 2 + a - v + τ / 3 + η = (1 - v + τ / 3 + η) - (3 / 2 - a) by ring,
          Real.rpow_sub hX₀ (1 - v + τ / 3 + η) (3 / 2 - a)]
        simp only [div_eq_mul_inv, mul_inv_rev]
        ring
      _ ≤ radius := by
        apply div_le_div_of_nonneg_right _ (by positivity)
        exact mul_le_mul_of_nonneg_left
          (Real.rpow_le_rpow_of_exponent_le hX (by linarith only [hη, hτ])) hC.le
  have hLengthBound : C * (b.M / (g : ℝ)) ^ 2 / J ≤ K := by
    calc
      _ = C * (b.productScale ^ 2 / ((g : ℝ) ^ 2 * (J * b.P ^ 2))) := by
        unfold BilinearBox.productScale
        field_simp [hg₀.ne', hP.ne', hJ.ne']
      _ ≤ C * ((x.X ^ (1 - v + τ / 3)) ^ 2 / ((g : ℝ) ^ 2 * (level * H ^ 2))) := by
        apply mul_le_mul_of_nonneg_left _ hC.le
        exact div_le_div₀ (by positivity)
          (pow_le_pow_left₀ hProd.le hYBound 2)
          (by positivity) (mul_le_mul_of_nonneg_left hPay (sq_nonneg (g : ℝ)))
      _ = C * x.X ^ (1 / 2 + a - 2 * v + 2 * τ / 3) / ((g : ℝ) ^ 2 * level) := by
        rw [hHeight, ← Real.rpow_mul_natCast hX₀.le,
          show 1 / 2 + a - 2 * v + 2 * τ / 3 = (1 - v + τ / 3) * (2 : ℕ) - (3 / 2 - a) by
            push_cast
            ring,
          Real.rpow_sub hX₀ ((1 - v + τ / 3) * (2 : ℕ)) (3 / 2 - a)]
        simp only [div_eq_mul_inv, mul_inv_rev]
        ring
      _ ≤ K := by
        apply div_le_div_of_nonneg_right _ (by positivity)
        exact mul_le_mul_of_nonneg_left
          (Real.rpow_le_rpow_of_exponent_le hX (by linarith only [hτ])) hC.le
  obtain ⟨k, hk, hSize, hFold⟩ := hNormal x p S b hg hi hj B G η hRank
    (hRadiusBound.trans_lt (hHalf.trans_lt (by norm_num)))
  exact ⟨k, hk, hSize.trans hLengthBound, hFold.trans hRadiusBound⟩

/-- The rank-two row sum for one fixed sample, common divisor, and dyadic level
of the collision-row count in (DLV-E50). -/
theorem has_rankTwo_collisionRows_sumAtLevel (p : DualHeightParameters) {ε : ℝ} (hε : 0 < ε) :
    ∃ η₀ : ℝ, 0 < η₀ ∧ ∀ C₁ : ℝ, 0 < C₁ → ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type*} (S : DualHeightSamples x p ι) (b : BilinearBox)
        {g : ℕ} {i : ι} (B G level η γ : ℝ) (partners : Finset ι),
        X₀ ≤ x.X → 0 < g → i ∈ S.divisibleIndices g → partners ⊆ S.divisibleIndices g →
        η ≤ η₀ → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
        DualHeightSampleBound S η C₁ → b.productScale ≤ x.X * x.log ^ 2 → x.X ^ (-p.sigma / 4) ≤ level →
        let E := (x.dualHeight S.layer.a / b.P) ^ 2
        (∀ j ∈ partners, let rows := S.collisionRows b g B G η i j
          rowRank rows = 2 ∧ level * E ≤ (rows.card : ℝ) ∧ (rows.card : ℝ) ≤ 2 * level * E) →
        (∑ j ∈ partners, ((S.collisionRows b g B G η i j).card : ℝ)) ≤
          C * E * x.X ^ (2 * p.delta + min S.layer.a S.layer.b + p.sigma / 2 + ε + S.layer.a) / (g : ℝ) := by
  let τ := min (ε / 4) (1 / 24)
  have hτ : 0 < τ := lt_min (by positivity) (by norm_num)
  have hτsmall : τ ≤ 1 / 24 := min_le_right _ _
  have hτε : 4 * τ ≤ ε := by linarith only [min_le_left (ε / 4) (1 / 24 : ℝ)]
  obtain ⟨D, XNorm, hD, hXNorm, hPhases⟩ := has_rankTwo_collisionRows_phasesAtLevel p hτ hτsmall
  let C₀ := (1 + D) * (1 + 2 * D)
  refine ⟨τ / 3, by positivity, fun C₁ hC₁ => ?_⟩
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp
    ((tendsto_rpow_atTop hτ).eventually (Filter.eventually_ge_atTop (2 * C₁)))
  refine ⟨32 * (C₁ * D * C₀), max XNorm Y, by dsimp [C₀]; positivity,
    hXNorm.trans (le_max_left _ _), ?_⟩
  intro x ι S b g i B G level η γ partners hx hg hi hPartners hη hBlock hCard hFold hW hLevel E hRows
  let a := S.layer.a
  let u := min S.layer.a S.layer.b
  let v := b.deficit x
  let Q := S.denominator i / g
  let R := x.X ^ (1 / 2 - γ)
  let baseLevel := x.X ^ (-p.sigma / 4)
  let K := D * x.X ^ (1 / 2 + a - 2 * v + τ) / ((g : ℝ) ^ 2 * level)
  let radius := D * x.X ^ (-1 / 2 + a - v + τ) / ((g : ℝ) * level)
  have ha : a ≤ p.delta := S.layer.a_le_delta
  have hv : 0 ≤ v := le_max_left _ _
  have hX₁ : 1 < x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans hX₁
  have hg₀ : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hg₁ : (1 : ℝ) ≤ g := by exact_mod_cast hg
  have hR : 0 < R := Real.rpow_pos_of_pos hX _
  have hBase : 0 < baseLevel := Real.rpow_pos_of_pos hX _
  have hLevelPos : 0 < level := hBase.trans_le hLevel
  have hLevelMul : baseLevel ≤ (g : ℝ) * level :=
    hLevel.trans (le_mul_of_one_le_left hLevelPos.le hg₁)
  have hE : 0 ≤ E := sq_nonneg _
  obtain ⟨hiS, hgi⟩ := mem_filter.mp hi
  obtain ⟨hqLo, hqHi⟩ := hBlock i hiS
  have hq₀ : 0 < S.denominator i := (mem_Icc.mp (S.dirichlet i hiS).1).1
  have hQD : (Q : ℝ) * (g : ℝ) = S.denominator i := by exact_mod_cast Nat.div_mul_cancel hgi
  have hQ : (0 : ℝ) < Q := Nat.cast_pos.mpr (Nat.div_pos (Nat.le_of_dvd hq₀ hgi) hg)
  have hQhi : (Q : ℝ) ≤ 2 * R := (Nat.cast_le.mpr (Nat.div_le_self _ _)).trans hqHi.le
  have hγ : 0 ≤ γ := by
    have hqD : (S.denominator i : ℝ) ≤ x.D := Nat.cast_le.mpr (mem_Icc.mp (S.dirichlet i hiS).1).2
    have h := hqLo.trans (hqD.trans x.D_le_sqrt)
    rw [Real.sqrt_eq_rpow] at h
    linarith only [(Real.rpow_le_rpow_left_iff hX₁).mp h]
  have hγbound : a + γ ≤ 2 * p.delta := by
    have h := S.denominatorSaving_le hC₁.le (hY x.X ((le_max_right _ _).trans hx)) hBlock hFold.1 hCard
    linarith only [h, le_max_left S.layer.a S.layer.b, p.delta_ge, hη, hτsmall]
  obtain ⟨hK, hRadius, hHalf, hCut, hWitness⟩ := hPhases x S b (g := g) η level
    ((le_max_left _ _).trans hx) hg hη hW hLevel
  have hLimit : (g : ℝ) * K ≤ x.X := by
    have h := (div_le_iff₀ hX).mp (hCut.trans (hHalf.trans (by norm_num : (1 / 2 : ℝ) ≤ 1)))
    simpa only [one_mul] using h
  have hPairCount : (partners.card : ℝ) ≤ (8 * (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * radius)) *
        (C₁ * x.X ^ (1 / 2 + u + η) * (radius + (g : ℝ) * K / x.X)) := by
    refine S.foldedPartnerCount_le hg hi hC₁.le hFold hK hLimit hRadius hHalf partners
      (fun j hj => (mem_filter.mp (hPartners hj)).1) ?_
    intro j hj
    exact hWitness hi (hPartners hj) B G (hRows j hj).1 (hRows j hj).2.1
  let eK := a + γ + p.sigma / 4 + τ
  let eR := a - γ + p.sigma / 4 + τ
  let e := 2 * p.delta + p.sigma / 2 + 2 * τ
  have hKQ : K / (Q : ℝ) ≤ D * x.X ^ eK := by
    have hDen : baseLevel * R ≤ (g : ℝ) * level * ((Q : ℝ) * g) := by
      rw [hQD]
      exact mul_le_mul hLevelMul hqLo hR.le (by positivity)
    calc
      _ = D * x.X ^ (1 / 2 + a - 2 * v + τ) / ((g : ℝ) * level * ((Q : ℝ) * g)) := by
        dsimp only [K]
        field_simp [hQ.ne', hg₀.ne', hLevelPos.ne']
      _ ≤ D * x.X ^ (1 / 2 + a - 2 * v + τ) / (baseLevel * R) :=
        div_le_div_of_nonneg_left (by positivity) (mul_pos hBase hR) hDen
      _ = D * x.X ^ (eK - 2 * v) := by
        rw [mul_div_assoc]
        change D * (x.X ^ (1 / 2 + a - 2 * v + τ) /
          (x.X ^ (-p.sigma / 4) * x.X ^ (1 / 2 - γ))) = _
        rw [← Real.rpow_add hX, ← Real.rpow_sub hX]
        congr 2
        dsimp only [eK]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁.le (by linarith only [hv])) hD.le
  have hQRadius : (Q : ℝ) * radius ≤ (2 * D) * x.X ^ eR := by
    calc
      _ ≤ 2 * R * (D * x.X ^ (-1 / 2 + a - v + τ) / baseLevel) :=
        mul_le_mul hQhi (div_le_div_of_nonneg_left (by positivity) hBase hLevelMul) hRadius (by positivity)
      _ = (2 * D) * x.X ^ (eR - v) := by
        change 2 * x.X ^ (1 / 2 - γ) * (D * x.X ^ (-1 / 2 + a - v + τ) / x.X ^ (-p.sigma / 4)) = _
        rw [mul_div_assoc, ← Real.rpow_sub hX]
        have he : (1 / 2 - γ) + (-1 / 2 + a - v + τ - (-p.sigma / 4)) = eR - v := by
          dsimp only [eR]
          ring
        rw [← he, Real.rpow_add hX (1 / 2 - γ)]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁.le (by linarith only [hv]))
        (by positivity)
  have hBracket : (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * radius) ≤ C₀ * x.X ^ e := by
    have hExpK : eK ≤ e := by dsimp only [eK, e]; linarith only [hγbound, p.sigma_pos, hτ]
    have hExpR : eR ≤ e := by dsimp only [eR, e]; linarith only [hγ, ha, p.delta_ge, p.sigma_pos, hτ]
    have hExpSum : eK + eR ≤ e := by dsimp only [eK, eR, e]; linarith only [ha]
    have hExp₀ : 0 ≤ e := by dsimp only [e]; linarith only [p.delta_ge, p.sigma_pos, hτ]
    calc
      _ ≤ (1 + D * x.X ^ eK) * (1 + 2 * D * x.X ^ eR) := by gcongr
      _ = 1 + D * x.X ^ eK + (2 * D) * x.X ^ eR + (D * (2 * D)) * x.X ^ (eK + eR) := by
        rw [Real.rpow_add hX eK eR]
        ring
      _ ≤ x.X ^ e + D * x.X ^ e + (2 * D) * x.X ^ e + (D * (2 * D)) * x.X ^ e := by
        exact add_le_add (add_le_add (add_le_add (Real.one_le_rpow hX₁.le hExp₀)
          (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁.le hExpK) hD.le))
          (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁.le hExpR) (by positivity)))
          (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁.le hExpSum) (by positivity))
      _ = _ := by dsimp only [C₀]; ring
  have hLevelRadius : level * (radius + (g : ℝ) * K / x.X) ≤
      (2 * D) * x.X ^ (-1 / 2 + a - v + τ) / (g : ℝ) := by
    calc
      _ ≤ level * (radius + radius) :=
        mul_le_mul_of_nonneg_left (add_le_add_right hCut radius) hLevelPos.le
      _ = _ := by dsimp only [radius]; field_simp [hLevelPos.ne', hg₀.ne']; ring
  have hExponent : e + (1 / 2 + u + η) + (-1 / 2 + a - v + τ) ≤
      2 * p.delta + u + p.sigma / 2 + ε + a := by
    dsimp only [e]
    linarith only [hη, hτε, hv, hτ]
  calc
    _ ≤ ∑ _j ∈ partners, (2 * level * E) := sum_le_sum (fun j hj => (hRows j hj).2.2)
    _ = (partners.card : ℝ) * (2 * level * E) := by rw [sum_const, nsmul_eq_mul]
    _ ≤ ((8 * (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * radius)) *
        (C₁ * x.X ^ (1 / 2 + u + η) * (radius + (g : ℝ) * K / x.X))) * (2 * level * E) :=
      mul_le_mul_of_nonneg_right hPairCount (by positivity)
    _ = (16 * (C₁ * E)) * ((1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * radius)) *
        (x.X ^ (1 / 2 + u + η) * (level * (radius + (g : ℝ) * K / x.X))) := by ring
    _ ≤ (16 * (C₁ * E)) * (C₀ * x.X ^ e) *
        (x.X ^ (1 / 2 + u + η) * ((2 * D) * x.X ^ (-1 / 2 + a - v + τ) / (g : ℝ))) := by gcongr
    _ = (32 * (C₁ * D * C₀)) * E * x.X ^ (e + (1 / 2 + u + η) + (-1 / 2 + a - v + τ)) / (g : ℝ) := by
      rw [Real.rpow_add hX (e + (1 / 2 + u + η)) (-1 / 2 + a - v + τ), Real.rpow_add hX e (1 / 2 + u + η)]
      ring
    _ ≤ _ := by
      apply div_le_div_of_nonneg_right _ hg₀.le
      exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁.le hExponent) (by positivity)

/-- Sum the rank-two collision rows in one relative-count level at a common divisor. -/
def rankTwoRowsAtLevel (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ)
    (B G η level : ℝ) : ℕ := by
  classical
  let E := (x.dualHeight S.layer.a / b.P) ^ 2
  let R (i j : ι) := S.collisionRows b g B G η i j
  exact ∑ i ∈ S.divisibleIndices g,
    ∑ j ∈ (S.divisibleIndices g).filter (fun j => rowRank (R i j) = 2 ∧
      level * E ≤ ((R i j).card : ℝ) ∧ ((R i j).card : ℝ) ≤ 2 * level * E), (R i j).card

/-- Each sample index contributes to at most the number of divisors of its denominator. -/
theorem has_sum_divisibleIndices_card_le {ζ : ℝ} (hζ : 0 < ζ) :
    ∃ D : ℝ, 0 < D ∧ ∀ (x : Scale) (p : DualHeightParameters) {ι : Type*}
      (S : DualHeightSamples x p ι) (I : Finset ℕ),
      (∑ g ∈ I, ((S.divisibleIndices g).card : ℝ)) ≤ D * (S.indices.card : ℝ) * x.X ^ ζ := by
  classical
  obtain ⟨D, hD, hDiv⟩ := TauCeti.exists_pos_card_divisors_le_rpow hζ
  refine ⟨D, hD, ?_⟩
  intro x p ι S I
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hCount (i : ι) (hi : i ∈ S.indices) :
      ((I.filter (fun g => g ∣ S.denominator i)).card : ℝ) ≤ D * x.X ^ ζ := by
    obtain ⟨hq₀, hqD⟩ := mem_Icc.mp (S.dirichlet i hi).1
    have hn : S.denominator i ≠ 0 := Nat.ne_of_gt hq₀
    have hqX : (S.denominator i : ℝ) ≤ x.X := (Nat.cast_le.mpr hqD).trans
      (x.D_le_sqrt.trans (Real.sqrt_le_self_iff.mpr (Or.inr hX₁)))
    have hSub : I.filter (fun g => g ∣ S.denominator i) ⊆ (S.denominator i).divisors :=
      fun g hg => Nat.mem_divisors.mpr ⟨(mem_filter.mp hg).2, hn⟩
    exact (Nat.cast_le.mpr (card_le_card hSub)).trans ((hDiv (S.denominator i)).trans
      (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (Nat.cast_nonneg _) hqX hζ.le) hD.le))
  have hSwap : (∑ g ∈ I, ((S.divisibleIndices g).card : ℝ)) =
      ∑ i ∈ S.indices, ((I.filter (fun g => g ∣ S.denominator i)).card : ℝ) := by
    simp only [divisibleIndices]
    simp_rw [Finset.card_eq_sum_ones, Nat.cast_sum, Nat.cast_one, sum_filter]
    rw [Finset.sum_comm]
  rw [hSwap]
  calc
    _ ≤ ∑ _i ∈ S.indices, D * x.X ^ ζ := sum_le_sum hCount
    _ = _ := by rw [sum_const, nsmul_eq_mul]; ring

/-- The weighted square bound of (DLV-E50) for one relative-count level, normalized
by the sample count squared times the Gram budget. -/
theorem has_rankTwoRowsAtLevel_squareBound (p : DualHeightParameters) {ε : ℝ} (hε : 0 < ε) :
    ∃ η₀ : ℝ, 0 < η₀ ∧ ∀ C₁ : ℝ, 0 < C₁ → ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type*} (S : DualHeightSamples x p ι) (b : BilinearBox)
        (B G : ℕ → ℝ) (level η γ : ℝ),
        X₀ ≤ x.X → η ≤ η₀ → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
        DualHeightSampleBound S η C₁ → b.productScale ≤ x.X * x.log ^ 2 → x.X ^ (-p.sigma / 4) ≤ level →
        (∑ g ∈ Icc 1 ⌊p.gcdCutoff x⌋₊, Real.sqrt (S.rankTwoRowsAtLevel b g (B g) (G g) η level : ℝ)) ^ 2 ≤
          C * (S.indices.card : ℝ) ^ 2 * (x.dualHeight S.layer.a / b.P) ^ 2 *
            x.X ^ (-1 / 2 + 3 * p.delta + p.sigma / 2 + ε) := by
  classical
  let ζ := ε / 3
  have hζ : 0 < ζ := by positivity
  obtain ⟨η₀, hη₀, hAtLevel⟩ := has_rankTwo_collisionRows_sumAtLevel p hζ
  obtain ⟨D, hD, hDiv⟩ := has_sum_divisibleIndices_card_le hζ
  obtain ⟨XLog, hXLog, hLog⟩ := Scale.eventually_log_pow_le_rpow 1 ζ hζ
  refine ⟨η₀, hη₀, fun C₁ hC₁ => ?_⟩
  obtain ⟨A, XLevel, hA, hXLevel, hSumAtLevel⟩ := hAtLevel C₁ hC₁
  refine ⟨2 * D * A, max XLog XLevel, by positivity, hXLog.trans (le_max_left _ _), ?_⟩
  intro x ι S b B G level η γ hx hη hBlock hCard hFold hW hLevel
  let I := Icc 1 ⌊p.gcdCutoff x⌋₊
  let R (g : ℕ) : ℝ := (S.divisibleIndices g).card
  let J (g : ℕ) : ℝ := S.rankTwoRowsAtLevel b g (B g) (G g) η level
  let E := (x.dualHeight S.layer.a / b.P) ^ 2
  let a := S.layer.a
  let u := min S.layer.a S.layer.b
  let e := 2 * p.delta + u + p.sigma / 2 + ζ + a
  let eNorm := -1 / 2 + 3 * p.delta + p.sigma / 2 + ε
  let T := A * E * x.X ^ e
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hT : 0 ≤ T := by dsimp only [T, E]; positivity
  have hUpper (g : ℕ) (hg : g ∈ I) : J g ≤ T * (R g * (g : ℝ)⁻¹) := by
    have hg₀ := (mem_Icc.mp hg).1
    let rows (i j : ι) := S.collisionRows b g (B g) (G g) η i j
    let partners (i : ι) := (S.divisibleIndices g).filter (fun j => rowRank (rows i j) = 2 ∧
      level * E ≤ ((rows i j).card : ℝ) ∧ ((rows i j).card : ℝ) ≤ 2 * level * E)
    have hRow (i : ι) (hi : i ∈ S.divisibleIndices g) :
        (∑ j ∈ partners i, ((rows i j).card : ℝ)) ≤ T / g :=
      hSumAtLevel x S b (B g) (G g) level η γ (partners i) ((le_max_right _ _).trans hx) hg₀ hi
        (filter_subset _ _) hη hBlock hCard hFold hW hLevel (fun j hj => (mem_filter.mp hj).2)
    change ((∑ i ∈ S.divisibleIndices g, ∑ j ∈ partners i, (rows i j).card : ℕ) : ℝ) ≤ _
    push_cast
    calc
      _ ≤ ∑ _i ∈ S.divisibleIndices g, T / (g : ℝ) := sum_le_sum hRow
      _ = _ := by rw [sum_const, nsmul_eq_mul, div_eq_mul_inv]; dsimp only [R]; ring
  have hCounts : (∑ g ∈ I, R g) ≤ D * (S.indices.card : ℝ) * x.X ^ ζ := hDiv x p S I
  have hHarmonic : (∑ g ∈ I, (g : ℝ)⁻¹) ≤ 2 * x.X ^ ζ := by
    have hG₁ : 1 ≤ p.gcdCutoff x := Real.one_le_rpow hX₁ (by linarith only [p.delta_ge, p.sigma_pos])
    have hGX : p.gcdCutoff x ≤ x.X := by
      rw [← Real.rpow_one x.X, DualHeightParameters.gcdCutoff]
      exact Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [p.sigma_gap, p.sigma_pos])
    have hLogPow : x.log ≤ x.X ^ ζ := by
      simpa only [pow_one] using hLog x ((le_max_left _ _).trans hx)
    have hLogCut : Real.log (p.gcdCutoff x) ≤ x.log := by
      unfold Scale.log
      exact Real.log_le_log (zero_lt_one.trans_le hG₁) (hGX.trans (by linarith only [x.two_le]))
    have hOne : 1 ≤ x.X ^ ζ := Real.one_le_rpow hX₁ hζ.le
    calc
      _ = (harmonic ⌊p.gcdCutoff x⌋₊ : ℝ) := by
        simp only [I, harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast]
      _ ≤ 1 + Real.log (p.gcdCutoff x) := harmonic_floor_le_one_add_log _ hG₁
      _ ≤ 2 * x.X ^ ζ := by linarith only [hLogCut, hLogPow, hOne]
  have hSqrt (g : ℕ) (hg : g ∈ I) :
      Real.sqrt (J g) ≤ Real.sqrt T * (Real.sqrt (R g) * Real.sqrt (g : ℝ)⁻¹) := by
    have hR : 0 ≤ R g := Nat.cast_nonneg _
    rw [← Real.sqrt_mul hR, ← Real.sqrt_mul hT]
    exact Real.sqrt_le_sqrt (hUpper g hg)
  have hCS := Finset.sum_mul_sq_le_sq_mul_sq I (fun g => Real.sqrt (R g)) (fun g => Real.sqrt (g : ℝ)⁻¹)
  simp only [Real.sq_sqrt (Nat.cast_nonneg _ : 0 ≤ (_ : ℝ)), Real.sq_sqrt (inv_nonneg.mpr (Nat.cast_nonneg _)), R]
    at hCS
  have hNormalize : x.X ^ (e + (ζ + ζ)) ≤ (S.indices.card : ℝ) * x.X ^ eNorm := by
    have hExp : e + (ζ + ζ) ≤ (1 / 2 - p.delta + a + S.layer.b) + eNorm := by
      dsimp only [e, eNorm, ζ, u]
      linarith only [min_le_right S.layer.a S.layer.b]
    calc
      _ ≤ x.X ^ ((1 / 2 - p.delta + a + S.layer.b) + eNorm) := Real.rpow_le_rpow_of_exponent_le hX₁ hExp
      _ = S.layer.sampleCutoff x * x.X ^ eNorm := by rw [Real.rpow_add hX]; rfl
      _ ≤ _ := mul_le_mul_of_nonneg_right hCard (by positivity)
  change (∑ g ∈ I, Real.sqrt (J g)) ^ 2 ≤ _
  calc
    _ ≤ (∑ g ∈ I, Real.sqrt T * (Real.sqrt (R g) * Real.sqrt (g : ℝ)⁻¹)) ^ 2 :=
      pow_le_pow_left₀ (sum_nonneg (fun _ _ => Real.sqrt_nonneg _)) (sum_le_sum hSqrt) 2
    _ = T * (∑ g ∈ I, Real.sqrt (R g) * Real.sqrt (g : ℝ)⁻¹) ^ 2 := by
      rw [← mul_sum, mul_pow, Real.sq_sqrt hT]
    _ ≤ T * ((∑ g ∈ I, R g) * (∑ g ∈ I, (g : ℝ)⁻¹)) :=
      mul_le_mul_of_nonneg_left hCS hT
    _ ≤ T * ((D * (S.indices.card : ℝ) * x.X ^ ζ) * (2 * x.X ^ ζ)) := by gcongr
    _ = ((2 * D * A) * (S.indices.card : ℝ) * E) * x.X ^ (e + (ζ + ζ)) := by
      rw [Real.rpow_add hX e (ζ + ζ), Real.rpow_add hX ζ ζ]
      dsimp only [T]
      ring
    _ ≤ ((2 * D * A) * (S.indices.card : ℝ) * E) * ((S.indices.card : ℝ) * x.X ^ eNorm) :=
      mul_le_mul_of_nonneg_left hNormalize (by positivity)
    _ = _ := by ring

/-- The sheared width and Dirichlet offsets give a polynomial bound on every row count. -/
private theorem collisionRows_card_le_pow (S : DualHeightSamples x p ι) (b : BilinearBox)
    {g : ℕ} (hg : 0 < g) {i j : ι} (hi : i ∈ S.divisibleIndices g) (hj : j ∈ S.divisibleIndices g)
    (B G : ℝ) {η : ℝ} (hη : η ≤ 1) (hX : 16 ≤ x.X) (hLog : x.log ^ 2 ≤ x.X)
    (hW : b.productScale ≤ x.X * x.log ^ 2) :
    ((S.collisionRows b g B G η i j).card : ℝ) ≤ x.X ^ (12 : ℕ) := by
  classical
  let Q (k : ι) := S.denominator k / g
  let P := (Q i : ℝ) * (Q j : ℝ)
  let A := b.M / (g : ℝ)
  let t (k : ι) := P * ((g : ℝ) * S.offset k)
  let w := P * (x.X ^ η / b.P)
  have hg₀ : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hg₁ : (1 : ℝ) ≤ g := by exact_mod_cast hg
  have hX₁ : 1 ≤ x.X := by linarith
  have hX₀ : 0 < x.X := zero_lt_one.trans_le hX₁
  have hD : (0 : ℝ) < x.D := Nat.cast_pos.mpr x.D_pos
  have hQ (k : ι) (hk : k ∈ S.divisibleIndices g) :
      (0 : ℝ) < Q k ∧ (Q k : ℝ) ≤ x.D ∧ (Q k : ℝ) * (g : ℝ) = S.denominator k := by
    obtain ⟨hk, hkg⟩ := mem_filter.mp hk
    obtain ⟨hlo, hhi⟩ := mem_Icc.mp (S.dirichlet k hk).1
    exact ⟨Nat.cast_pos.mpr (Nat.div_pos (Nat.le_of_dvd hlo hkg) hg),
      Nat.cast_le.mpr ((Nat.div_le_self _ _).trans hhi), by exact_mod_cast Nat.div_mul_cancel hkg⟩
  have hOffset (k : ι) (hk : k ∈ S.divisibleIndices g) :
      |(g : ℝ) * S.offset k| ≤ 1 / ((Q k : ℝ) * x.D) := by
    have hQk := hQ k hk
    have hβ := (S.dirichlet k (mem_filter.mp hk).1).2.2.1
    rw [abs_mul, abs_of_pos hg₀]
    calc
      _ ≤ (g : ℝ) * x.dirichletRadius (S.denominator k) := mul_le_mul_of_nonneg_left hβ hg₀.le
      _ = _ := by rw [Scale.dirichletRadius, ← hQk.2.2]; field_simp [hQk.1.ne', hD.ne', hg₀.ne']
  have hQij := hQ i hi
  have hQji := hQ j hj
  have hP : 0 < P := mul_pos hQij.1 hQji.1
  have hShear (k l : ι) (hk : k ∈ S.divisibleIndices g) (hl : l ∈ S.divisibleIndices g)
      (hProd : P = (Q k : ℝ) * (Q l : ℝ)) : |t k| ≤ 1 := by
    rw [show t k = P * ((g : ℝ) * S.offset k) by rfl, abs_mul, abs_of_pos hP]
    calc
      _ ≤ P * (1 / ((Q k : ℝ) * x.D)) := mul_le_mul_of_nonneg_left (hOffset k hk) hP.le
      _ = (Q l : ℝ) / x.D := by rw [hProd]; field_simp [(hQ k hk).1.ne', hD.ne']
      _ ≤ 1 := (div_le_one hD).mpr (hQ l hl).2.1
  have hti := hShear i j hi hj rfl
  have htj := hShear j i hj hi (by dsimp only [P]; ring)
  have hM : 0 < b.M := zero_lt_one.trans_le b.one_le_M
  have hA : 0 < A := div_pos hM hg₀
  have hAupper : A ≤ x.X ^ 2 := by
    calc
      _ ≤ b.M := div_le_self hM.le hg₁
      _ ≤ b.productScale := le_mul_of_one_le_right hM.le b.one_le_P
      _ ≤ x.X * x.log ^ 2 := hW
      _ ≤ x.X ^ 2 := by rw [pow_two x.X]; exact mul_le_mul_of_nonneg_left hLog hX₀.le
  have hPupper : P ≤ x.X := by
    calc
      _ ≤ (x.D : ℝ) * x.D := mul_le_mul hQij.2.1 hQji.2.1 hQji.1.le hD.le
      _ = (x.D : ℝ) ^ 2 := (pow_two _).symm
      _ ≤ (Real.sqrt x.X) ^ 2 := pow_le_pow_left₀ hD.le x.D_le_sqrt _
      _ = x.X := Real.sq_sqrt hX₀.le
  have hWidth : w ≤ x.X ^ 2 := by
    have hp : x.X ^ η ≤ x.X := (Real.rpow_le_rpow_of_exponent_le hX₁ hη).trans_eq (Real.rpow_one _)
    have hPow : 0 ≤ x.X ^ η := Real.rpow_nonneg hX₀.le _
    rw [pow_two]
    exact mul_le_mul hPupper ((div_le_self hPow b.one_le_P).trans hp)
      (div_nonneg hPow (zero_le_one.trans b.one_le_P)) hX₀.le
  let rows := S.collisionRows b g B G η i j
  let N := ⌊x.X ^ (3 : ℕ)⌋
  let box := Fintype.piFinset (fun _ : Fin 3 => Icc (-N) N)
  have hRows : rows ⊆ box := by
    intro v hv
    change v ∈ gramRows (Q i) (Q j) (S.numerator i) (S.numerator j) A B G (t i) (t j) w at hv
    unfold gramRows at hv
    obtain ⟨hBox, _, _, _, _, _, _, hRes⟩ := mem_filter.mp hv
    have hShort (k : Fin 3) (hk : k ≠ 2) : |(v k : ℝ)| ≤ 2 * A := by
      have h := Fintype.mem_piFinset.mp hBox k
      obtain ⟨hlo, hhi⟩ : ⌈A⌉ ≤ v k ∧ v k < ⌈2 * A⌉ := mem_Ico.mp (by simpa [hk] using h)
      have hNonneg : 0 ≤ v k := ((Int.ceil_pos.mpr hA).trans_le hlo).le
      rw [abs_of_nonneg (show (0 : ℝ) ≤ v k by exact_mod_cast hNonneg)]
      exact (Int.lt_ceil.mp hhi).le
    have hTerm (k : ι) (l : Fin 3) (hk : |t k| ≤ 1) (hl : l ≠ 2) : |t k * (v l : ℝ)| ≤ 2 * A := by
      rw [abs_mul]
      exact (mul_le_mul_of_nonneg_right hk (abs_nonneg _)).trans (by simpa using hShort l hl)
    have hLong : |(v 2 : ℝ)| ≤ w + (2 * A + 2 * A) := by
      calc
        _ = |((v 2 : ℝ) + t i * (v 0 : ℝ) - t j * (v 1 : ℝ)) +
            (t j * (v 1 : ℝ) - t i * (v 0 : ℝ))| := by congr 1; ring
        _ ≤ |(v 2 : ℝ) + t i * (v 0 : ℝ) - t j * (v 1 : ℝ)| +
            |t j * (v 1 : ℝ) - t i * (v 0 : ℝ)| := abs_add_le _ _
        _ ≤ _ := add_le_add hRes (by
          rw [sub_eq_add_neg]
          have hTerms := add_le_add (hTerm j 1 htj (by decide)) (hTerm i 0 hti (by decide))
          exact (abs_add_le _ _).trans (by simpa only [abs_neg] using hTerms))
    refine Fintype.mem_piFinset.mpr (fun k => mem_Icc.mpr ?_)
    have hAbs : |(v k : ℝ)| ≤ x.X ^ (3 : ℕ) := by
      have hPow : 5 * x.X ^ (2 : ℕ) ≤ x.X ^ (3 : ℕ) := by
        calc
          _ ≤ x.X * x.X ^ (2 : ℕ) := mul_le_mul_of_nonneg_right (by linarith) (sq_nonneg _)
          _ = _ := (pow_succ' x.X 2).symm
      by_cases hk : k = 2
      · subst k
        exact hLong.trans (le_trans (by linarith only [hWidth, hAupper]) hPow)
      · exact (hShort k hk).trans (le_trans (by linarith only [hAupper, sq_nonneg x.X]) hPow)
    have hInt : |v k| ≤ N := Int.le_floor.mpr (by exact_mod_cast hAbs)
    exact abs_le.mp hInt
  have hN : 0 ≤ N := Int.floor_nonneg.mpr (by positivity)
  have hInterval : ((Icc (-N) N).card : ℝ) ≤ x.X ^ (4 : ℕ) := by
    have hInt := Int.card_Icc_of_le (a := -N) (b := N) (by omega)
    have hCast : ((Icc (-N) N).card : ℝ) = (N : ℝ) + 1 - (-(N : ℝ)) := by exact_mod_cast hInt
    have hPowers : 1 ≤ x.X ^ (3 : ℕ) := one_le_pow₀ hX₁
    rw [hCast]
    calc
      _ ≤ 3 * x.X ^ (3 : ℕ) := by linarith only [Int.floor_le (x.X ^ (3 : ℕ)), hPowers]
      _ ≤ _ := by
        rw [show (4 : ℕ) = 1 + 3 by decide, pow_add, pow_one]
        exact mul_le_mul_of_nonneg_right (by linarith) (by positivity)
  calc
    _ ≤ (box.card : ℝ) := Nat.cast_le.mpr (card_le_card hRows)
    _ = (((Icc (-N) N).card : ℝ) ^ (3 : ℕ)) := by simp only [box, Fintype.card_piFinset_const, Nat.cast_pow]
    _ ≤ (x.X ^ (4 : ℕ)) ^ (3 : ℕ) := pow_le_pow_left₀ (Nat.cast_nonneg _) hInterval _
    _ = _ := by rw [← pow_mul]

/-- All rank-two collision rows at a common divisor. -/
def rankTwoRows (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ) (B G η : ℝ) : ℕ := by
  classical
  let R (i j : ι) := S.collisionRows b g B G η i j
  exact ∑ i ∈ S.divisibleIndices g,
    ∑ j ∈ (S.divisibleIndices g).filter (fun j => rowRank (R i j) = 2), (R i j).card
/-- Counts rank-two collision rows below the chosen level over pairs of divisible indices. -/
private def rankTwoRowsBelowLevel (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ)
    (B G η level : ℝ) : ℕ := by
  classical
  let E := (x.dualHeight S.layer.a / b.P) ^ 2
  let R (i j : ι) := S.collisionRows b g B G η i j
  exact ∑ i ∈ S.divisibleIndices g,
    ∑ j ∈ (S.divisibleIndices g).filter (fun j => rowRank (R i j) = 2 ∧ ((R i j).card : ℝ) < level * E),
      (R i j).card
/-- The sublevel count is at most the number of index pairs times the level cutoff. -/
private theorem rankTwoRowsBelowLevel_le (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ)
    (B G η level : ℝ) (hLevel : 0 ≤ level) :
    (S.rankTwoRowsBelowLevel b g B G η level : ℝ) ≤
      ((S.divisibleIndices g).card : ℝ) ^ 2 * (level * (x.dualHeight S.layer.a / b.P) ^ 2) := by
  classical
  let T := level * (x.dualHeight S.layer.a / b.P) ^ 2
  let R (i j : ι) := S.collisionRows b g B G η i j
  unfold rankTwoRowsBelowLevel
  simp only [Nat.cast_sum, sum_filter, Nat.cast_ite, Nat.cast_zero]
  calc
    _ ≤ ∑ _i ∈ S.divisibleIndices g, ∑ _j ∈ S.divisibleIndices g, T := by
      apply sum_le_sum
      intro i _
      apply sum_le_sum
      intro j _
      split_ifs with h
      · exact h.2.le
      · exact mul_nonneg hLevel (sq_nonneg _)
    _ = _ := by simp only [sum_const, nsmul_eq_mul]; ring
/-- Splits the rank-two count into its sublevel part and the indicated covering levels. -/
private theorem rankTwoRows_le_sum_levels (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ)
    (B G η base : ℝ) (L : Finset ℕ) (level : ℕ → ℝ)
    (hCover : ∀ i ∈ S.divisibleIndices g, ∀ j ∈ S.divisibleIndices g,
      let J : ℝ := (S.collisionRows b g B G η i j).card
      let E := (x.dualHeight S.layer.a / b.P) ^ 2
      base * E ≤ J → ∃ k ∈ L, level k * E ≤ J ∧ J ≤ 2 * level k * E) :
    S.rankTwoRows b g B G η ≤ S.rankTwoRowsBelowLevel b g B G η base +
      ∑ k ∈ L, S.rankTwoRowsAtLevel b g B G η (level k) := by
  classical
  let R (i j : ι) := S.collisionRows b g B G η i j
  let E := (x.dualHeight S.layer.a / b.P) ^ 2
  have hSum : (∑ k ∈ L, S.rankTwoRowsAtLevel b g B G η (level k)) =
      ∑ i ∈ S.divisibleIndices g, ∑ j ∈ S.divisibleIndices g, ∑ k ∈ L,
        if rowRank (R i j) = 2 ∧ level k * E ≤ ((R i j).card : ℝ) ∧ ((R i j).card : ℝ) ≤ 2 * level k * E
        then (R i j).card else 0 := by
    simp only [rankTwoRowsAtLevel, sum_filter, R, E]
    rw [sum_comm]
    exact sum_congr rfl (fun i _ => sum_comm)
  rw [hSum]
  unfold rankTwoRows rankTwoRowsBelowLevel
  simp only [sum_filter]
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro i hi
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro j hj
  let J := (R i j).card
  change (if rowRank (R i j) = 2 then J else 0) ≤
    (if rowRank (R i j) = 2 ∧ (J : ℝ) < base * E then J else 0) +
      ∑ k ∈ L, if rowRank (R i j) = 2 ∧ level k * E ≤ (J : ℝ) ∧ (J : ℝ) ≤ 2 * level k * E then J else 0
  by_cases hRank : rowRank (R i j) = 2
  · by_cases hLow : (J : ℝ) < base * E
    · simp [hRank, hLow]
    · obtain ⟨k, hk, hlo, hhi⟩ := hCover i hi j hj (le_of_not_gt hLow)
      change level k * E ≤ (J : ℝ) at hlo
      change (J : ℝ) ≤ 2 * level k * E at hhi
      simp only [hRank, hLow, true_and, ite_true, ite_false, zero_add]
      have h := single_le_sum (s := L) (f := fun k =>
        if level k * E ≤ (J : ℝ) ∧ (J : ℝ) ≤ 2 * level k * E then J else 0)
        (fun _ _ => Nat.zero_le _) hk
      simpa only [hlo, hhi, and_self, ite_true] using h
  · simp [hRank]
/-- Subadditivity of the real square root for the two nonnegative summands in a level bound. -/
theorem sqrt_add_le {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    Real.sqrt (a + b) ≤ Real.sqrt a + Real.sqrt b := by
  apply (sq_le_sq₀ (Real.sqrt_nonneg _) (add_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))).mp
  rw [Real.sq_sqrt (add_nonneg ha hb)]
  nlinarith only [Real.sq_sqrt ha, Real.sq_sqrt hb, mul_nonneg (Real.sqrt_nonneg a) (Real.sqrt_nonneg b)]
/-- Bounds the square root of a finite sum of nonnegative level contributions by the sum of their square roots. -/
private theorem sqrt_sum_le_sum_sqrt (L : Finset ℕ) (f : ℕ → ℝ) (hf : ∀ k, 0 ≤ f k) :
    Real.sqrt (∑ k ∈ L, f k) ≤ ∑ k ∈ L, Real.sqrt (f k) := by
  refine Finset.induction_on L (by simp) (fun k T hk hT => ?_)
  simp only [sum_insert hk]
  exact (sqrt_add_le (hf k) (sum_nonneg (fun j _ => hf j))).trans (add_le_add_right hT _)

/-- The complete rank-two contribution in (DLV-E50), including the small row counts
and all dyadic levels of the remaining row counts. -/
theorem has_rankTwoRows_bound (p : DualHeightParameters) :
    ∃ η₀ ρ : ℝ, 0 < η₀ ∧ 0 < ρ ∧ ∀ η C₁ : ℝ, 0 < η → η ≤ η₀ → 0 < C₁ →
      ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
        ∀ (x : Scale) {ι : Type*} (S : DualHeightSamples x p ι) (b : BilinearBox)
          (B G : ℕ → ℝ) (γ : ℝ),
          X₀ ≤ x.X → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
          DualHeightSampleBound S η C₁ → b.productScale ≤ x.X * x.log ^ 2 →
          (∑ g ∈ Icc 1 ⌊p.gcdCutoff x⌋₊, Real.sqrt (S.rankTwoRows b g (B g) (G g) η : ℝ)) ≤
            C * (S.indices.card : ℝ) * (x.dualHeight S.layer.a / b.P) * x.X ^ (-ρ) := by
  classical
  let ζ := p.sigma / 32
  have hζ : 0 < ζ := by dsimp only [ζ]; positivity [p.sigma_pos]
  obtain ⟨η₀, hη₀, hLevelBound⟩ := has_rankTwoRowsAtLevel_squareBound p hζ
  obtain ⟨D, hD, hDiv⟩ := has_sum_divisibleIndices_card_le hζ
  obtain ⟨XLog, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 1 ζ hζ
  obtain ⟨XLogPow, _, hLogPow⟩ := Scale.eventually_log_pow_le_rpow 2 1 (by norm_num)
  refine ⟨min η₀ 1, ζ, lt_min hη₀ zero_lt_one, hζ, ?_⟩
  intro η C₁ _ hη hC₁
  obtain ⟨A, XLevel, hA, hXLevel, hAtLevel⟩ := hLevelBound C₁ hC₁
  let Lconst := 16 / Real.log 2 + 1
  have hLogTwo : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hLconst : 0 < Lconst := by dsimp only [Lconst]; positivity
  let XNeed := max XLevel (max XLog (max XLogPow (max 16 (Real.exp 1))))
  refine ⟨D + Lconst * Real.sqrt A, XNeed, by positivity,
    hXLevel.trans (le_max_left _ _), ?_⟩
  intro x ι S b B G γ hx hBlock hCard hFold hW
  dsimp only [XNeed] at hx
  let I := Icc 1 ⌊p.gcdCutoff x⌋₊
  let H := x.dualHeight S.layer.a / b.P
  let E := H ^ 2
  let base := x.X ^ (-p.sigma / 4)
  let R : ℝ := S.indices.card
  have hR : 0 ≤ R := Nat.cast_nonneg _
  have hXLevel' := (le_max_left XLevel _).trans hx
  have hXLog := (le_max_right XLevel _).trans hx
  have hXLogPow := (le_max_right XLog _).trans hXLog
  have hXFixed := (le_max_right XLogPow _).trans hXLogPow
  have hX16 : 16 ≤ x.X := (le_max_left _ _).trans hXFixed
  have hX₁ : 1 ≤ x.X := by linarith only [hX16]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hH : 0 < H := div_pos (x.dualHeight_pos _) hP
  have hE : 0 < E := sq_pos_of_pos hH
  have hBase : 0 < base := Real.rpow_pos_of_pos hX _
  have hBaseE : 0 < base * E := mul_pos hBase hE
  have hLogSmall : x.log ≤ x.X ^ ζ := by
    simpa only [pow_one] using hLog x ((le_max_left XLog _).trans hXLog)
  have hLogTwoPower : x.log ^ 2 ≤ x.X := by
    simpa only [Real.rpow_one] using hLogPow x ((le_max_left XLogPow _).trans hXLogPow)
  have hLogGe : 1 ≤ x.log := by
    unfold Scale.log
    have h := (le_max_right (16 : ℝ) _).trans hXFixed
    simpa only [Real.log_exp] using Real.log_le_log (Real.exp_pos 1) (by linarith : Real.exp 1 ≤ 2 * x.X)
  have hLogX : Real.log x.X ≤ x.log := Real.log_le_log hX (by linarith)
  have hBaseFloor : x.X ^ (-(4 : ℝ)) ≤ base * E := by
    have hSizeP : b.P ≤ x.X ^ (2 : ℕ) := by
      calc
        _ ≤ b.productScale := le_mul_of_one_le_left hP.le b.one_le_M
        _ ≤ x.X * x.log ^ 2 := hW
        _ ≤ x.X ^ 2 := by rw [pow_two x.X]; exact mul_le_mul_of_nonneg_left hLogTwoPower hX.le
    have hHt : x.X ≤ x.dualHeight S.layer.a ^ 2 := by
      rw [x.dualHeight_sq]
      calc
        _ = x.X ^ (1 : ℝ) := (Real.rpow_one _).symm
        _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [S.layer.a_le_delta, p.delta_lt])
    have hEFloor : x.X ^ (-(3 : ℝ)) ≤ E := by
      dsimp only [E, H]
      rw [div_pow]
      calc
        _ = x.X / (x.X ^ (2 : ℕ)) ^ (2 : ℕ) := by
          rw [show -(3 : ℝ) = 1 - 4 by norm_num, Real.rpow_sub hX, Real.rpow_one,
            show (4 : ℝ) = (4 : ℕ) by norm_num, Real.rpow_natCast, ← pow_mul]
        _ ≤ _ := div_le_div₀ (sq_nonneg _) hHt (sq_pos_of_pos hP) (pow_le_pow_left₀ hP.le hSizeP 2)
    have hBaseFloor : x.X ^ (-(1 : ℝ)) ≤ base :=
      Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [p.sigma_gap, p.delta_ge])
    rw [show -(4 : ℝ) = -(1 : ℝ) + -(3 : ℝ) by norm_num, Real.rpow_add hX]
    exact mul_le_mul hBaseFloor hEFloor (by positivity) hBase.le
  obtain ⟨m, hm, hDyadic⟩ := dyadic_cover (x.X ^ (16 : ℕ)) (one_le_pow₀ hX₁)
  let levels := Finset.range (m + 1)
  let level (k : ℕ) : ℝ := base * (2 : ℝ) ^ k
  have hLevels : (levels.card : ℝ) ≤ Lconst * x.X ^ ζ := by
    have hRaw := Real.log_le_log (show (0 : ℝ) < 2 ^ m by positivity) hm
    rw [Real.log_pow, Real.log_pow] at hRaw
    norm_num only [Nat.cast_ofNat] at hRaw
    have hm' : (m : ℝ) ≤ (16 * x.log) / Real.log 2 := (le_div_iff₀ hLogTwo).mpr (by linarith only [hRaw, hLogX])
    rw [show (levels.card : ℝ) = (m : ℝ) + 1 by simp [levels]]
    calc
      _ ≤ (16 * x.log) / Real.log 2 + x.log := add_le_add hm' hLogGe
      _ = Lconst * x.log := by dsimp only [Lconst]; ring
      _ ≤ Lconst * x.X ^ ζ := mul_le_mul_of_nonneg_left hLogSmall hLconst.le
  let low (g : ℕ) : ℝ := S.rankTwoRowsBelowLevel b g (B g) (G g) η base
  let high (k g : ℕ) : ℝ := S.rankTwoRowsAtLevel b g (B g) (G g) η (level k)
  have hSplit (g : ℕ) (hg : g ∈ I) : (S.rankTwoRows b g (B g) (G g) η : ℝ) ≤
      low g + ∑ k ∈ levels, high k g := by
    have hg₀ := (mem_Icc.mp hg).1
    have hCover (i : ι) (hi : i ∈ S.divisibleIndices g) (j : ι) (hj : j ∈ S.divisibleIndices g)
        (hJ : base * E ≤ (S.collisionRows b g (B g) (G g) η i j).card) :
        ∃ k ∈ levels, level k * E ≤ ((S.collisionRows b g (B g) (G g) η i j).card : ℝ) ∧
          ((S.collisionRows b g (B g) (G g) η i j).card : ℝ) ≤ 2 * level k * E := by
      let J : ℝ := (S.collisionRows b g (B g) (G g) η i j).card
      have hJBound : J ≤ x.X ^ (12 : ℕ) := S.collisionRows_card_le_pow b hg₀ hi hj (B g) (G g)
        (hη.trans (min_le_right _ _)) hX16 hLogTwoPower hW
      have hTLo : 1 ≤ J / (base * E) := (le_div_iff₀ hBaseE).mpr (by simpa only [one_mul] using hJ)
      have hTHi : J / (base * E) ≤ x.X ^ (16 : ℕ) := by
        calc
          _ ≤ x.X ^ (12 : ℕ) / x.X ^ (-(4 : ℝ)) :=
            div_le_div₀ (by positivity) hJBound (by positivity) hBaseFloor
          _ = x.X ^ ((12 : ℝ) - -(4 : ℝ)) := by
            rw [Real.rpow_sub hX, show (12 : ℝ) = (12 : ℕ) by norm_num, Real.rpow_natCast]
          _ = _ := by rw [show (12 : ℝ) - -(4 : ℝ) = (16 : ℕ) by norm_num, Real.rpow_natCast]
      obtain ⟨k, hk, hkLo, hkHi⟩ := hDyadic _ (Set.mem_Icc.mpr ⟨hTLo, hTHi⟩)
      refine ⟨k, hk, ?_, ?_⟩
      · convert (le_div_iff₀ hBaseE).mp hkLo using 1
        dsimp only [level]
        ring
      · convert ((div_lt_iff₀ hBaseE).mp hkHi).le using 1
        dsimp only [level]
        ring
    have h := S.rankTwoRows_le_sum_levels b g (B g) (G g) η base levels level hCover
    simpa only [low, high, Nat.cast_add, Nat.cast_sum] using (Nat.cast_le.mpr h : (_ : ℝ) ≤ _)
  have hPow : (x.X ^ (-2 * ζ)) ^ (2 : ℕ) = x.X ^ (-4 * ζ) := by
    rw [← Real.rpow_mul_natCast hX.le]
    congr 1
    push_cast
    ring
  have hLowBound : (∑ g ∈ I, Real.sqrt (low g)) ≤ D * R * H * x.X ^ (-ζ) := by
    have hLow (g : ℕ) : Real.sqrt (low g) ≤ (S.divisibleIndices g).card * H * x.X ^ (-2 * ζ) := by
      have hB : 0 ≤ low g := Nat.cast_nonneg _
      apply (sq_le_sq₀ (Real.sqrt_nonneg _) (by positivity)).mp
      rw [Real.sq_sqrt hB]
      have h := S.rankTwoRowsBelowLevel_le b g (B g) (G g) η base hBase.le
      refine h.trans ?_
      have hBaseUpper : base ≤ x.X ^ (-4 * ζ) :=
        Real.rpow_le_rpow_of_exponent_le hX₁ (by dsimp only [ζ]; linarith only [p.sigma_pos])
      simp only [mul_pow, hPow]
      exact (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hBaseUpper hE.le) (sq_nonneg _)).trans_eq
        (by dsimp only [E]; ring)
    calc
      _ ≤ ∑ g ∈ I, (S.divisibleIndices g).card * H * x.X ^ (-2 * ζ) := sum_le_sum (fun g _ => hLow g)
      _ = (∑ g ∈ I, ((S.divisibleIndices g).card : ℝ)) * H * x.X ^ (-2 * ζ) := by rw [sum_mul, sum_mul]
      _ ≤ (D * R * x.X ^ ζ) * H * x.X ^ (-2 * ζ) := by gcongr; exact hDiv x p S I
      _ = _ := by
        calc
          _ = D * R * H * (x.X ^ ζ * x.X ^ (-2 * ζ)) := by ring
          _ = _ := by rw [← Real.rpow_add hX, show ζ + -2 * ζ = -ζ by ring]
  have hHighBound : (∑ k ∈ levels, ∑ g ∈ I, Real.sqrt (high k g)) ≤
      Lconst * Real.sqrt A * R * H * x.X ^ (-ζ) := by
    have hHigh (k : ℕ) : (∑ g ∈ I, Real.sqrt (high k g)) ≤ Real.sqrt A * R * H * x.X ^ (-2 * ζ) := by
      have hMin : base ≤ level k := le_mul_of_one_le_right hBase.le (by exact one_le_pow₀ (by norm_num))
      have hSq := hAtLevel x S b B G (level k) η γ hXLevel' (hη.trans (min_le_left _ _)) hBlock hCard hFold hW hMin
      apply (sq_le_sq₀ (sum_nonneg (fun _ _ => Real.sqrt_nonneg _)) (by positivity)).mp
      refine hSq.trans ?_
      simp only [mul_pow, Real.sq_sqrt hA.le, hPow]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact Real.rpow_le_rpow_of_exponent_le hX₁ (by dsimp only [ζ]; linarith only [p.sigma_gap, p.sigma_pos])
    calc
      _ ≤ ∑ _k ∈ levels, Real.sqrt A * R * H * x.X ^ (-2 * ζ) := sum_le_sum (fun k _ => hHigh k)
      _ = (levels.card : ℝ) * (Real.sqrt A * R * H * x.X ^ (-2 * ζ)) := by rw [sum_const, nsmul_eq_mul]
      _ ≤ (Lconst * x.X ^ ζ) * (Real.sqrt A * R * H * x.X ^ (-2 * ζ)) :=
        mul_le_mul_of_nonneg_right hLevels (by positivity)
      _ = _ := by
        calc
          _ = Lconst * Real.sqrt A * R * H * (x.X ^ ζ * x.X ^ (-2 * ζ)) := by ring
          _ = _ := by rw [← Real.rpow_add hX, show ζ + -2 * ζ = -ζ by ring]
  have hSqrt (g : ℕ) (hg : g ∈ I) : Real.sqrt (S.rankTwoRows b g (B g) (G g) η : ℝ) ≤
      Real.sqrt (low g) + ∑ k ∈ levels, Real.sqrt (high k g) := by
    refine (Real.sqrt_le_sqrt (hSplit g hg)).trans ((sqrt_add_le (Nat.cast_nonneg _) ?_).trans ?_)
    · exact sum_nonneg (fun _ _ => Nat.cast_nonneg _)
    · exact add_le_add_right (sqrt_sum_le_sum_sqrt levels (fun k => high k g) (fun _ => Nat.cast_nonneg _)) _
  calc
    _ ≤ ∑ g ∈ I, (Real.sqrt (low g) + ∑ k ∈ levels, Real.sqrt (high k g)) := sum_le_sum hSqrt
    _ = (∑ g ∈ I, Real.sqrt (low g)) + ∑ k ∈ levels, ∑ g ∈ I, Real.sqrt (high k g) := by
      rw [sum_add_distrib]
      exact congrArg ((∑ g ∈ I, Real.sqrt (low g)) + ·) sum_comm
    _ ≤ D * R * H * x.X ^ (-ζ) + Lconst * Real.sqrt A * R * H * x.X ^ (-ζ) := add_le_add hLowBound hHighBound
    _ = _ := by ring

end DualHeightSamples

end LeanGoldbach
