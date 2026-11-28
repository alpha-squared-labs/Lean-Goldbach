/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootDiscarded

/-! Rank-one collision row counts for the general coefficient window (DLV-E57). -/

noncomputable section

open Finset

namespace LeanGoldbach.DualHeightSamples

variable {x : Scale} {p : DualHeightParameters} {ι : Type*}

/-- The ordered rank-one collision rows on a dyadic layer of the row count. -/
def rankOneRowsAtLevel (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ)
    (B G η J₀ : ℝ) : ℕ := by
  classical
  exact ∑ i ∈ S.divisibleIndices g, ∑ j ∈ S.divisibleIndices g,
    let rows := S.collisionRows b g B G η i j
    if rowRank rows = 1 ∧ J₀ ≤ (rows.card : ℝ) ∧ (rows.card : ℝ) ≤ 2 * J₀ then rows.card else 0

/-- Sum both nondividing directions and the doubly dividing partners on one row-count layer. -/
theorem has_rankOneRowsAtLevel_sum_le {η ε : ℝ} (hε : 0 < ε) :
    ∃ D : ℝ, 0 < D ∧ ∀ (x : Scale) (p : DualHeightParameters) {ι : Type*}
      (S : DualHeightSamples x p ι) (b : BilinearBox) {g : ℕ}, 0 < g →
      ∀ {B G J₀ C γ : ℝ}, 0 < J₀ → 0 ≤ C → DualHeightSampleBound S η C → S.inDenominatorBlock γ →
      1024 * x.X ^ η ≤ b.P * J₀ → b.productScale ≤ x.X * x.X ^ η →
      let r := Real.sqrt (x.X ^ η / (b.P * J₀))
      let K := 8 * (b.M / (g : ℝ)) / (J₀ * r)
      let Z := 16 * r
      let Q₀ := x.X ^ (1 / 2 - γ)
      (∀ i ∈ S.divisibleIndices g, ((S.denominator i / g : ℕ) : ℝ) ≤ K) → 1 / (x.D : ℝ) ≤ Z →
      (S.rankOneRowsAtLevel b g B G η J₀ : ℝ) ≤ ((S.divisibleIndices g).card : ℝ) *
        (400 * C * x.X ^ (1 / 2 + min S.layer.a S.layer.b + η) * J₀ * K * Z ^ 2 +
          2 * D * C * x.X ^ (min S.layer.a S.layer.b + η + ε) * J₀ * K * (g : ℝ) / Q₀) := by
  classical
  obtain ⟨D, hD, hDouble⟩ := rankOne_doubleDividingPartnerCount (η := η) hε
  refine ⟨D, hD, ?_⟩
  intro x p ι S b g hg B G J₀ C γ hJ₀ hC hFold hBlock hSmall hProduct r K Z Q₀ hQK hOffset
  let I := S.divisibleIndices g
  let rows (i j : ι) := S.collisionRows b g B G η i j
  let onLevel (i j : ι) : Prop :=
    rowRank (rows i j) = 1 ∧ J₀ ≤ ((rows i j).card : ℝ) ∧ ((rows i j).card : ℝ) ≤ 2 * J₀
  let Q (i : ι) := S.denominator i / g
  let hit (i j : ι) (k : ℕ) : Prop :=
    0 < k ∧ (k : ℝ) ≤ K ∧ max ‖(g * k) • S.point i‖ ‖(g * k) • S.point j‖ ≤ Z
  let left (i : ι) := I.filter (fun j => ∃ k : ℕ, hit i j k ∧ ¬ Q i ∣ k)
  let right (j : ι) := I.filter (fun i => ∃ k : ℕ, hit i j k ∧ ¬ Q j ∣ k)
  let both (i : ι) := I.filter (fun j => ∃ k : ℕ, hit i j k ∧ Q i ∣ k ∧ Q j ∣ k)
  let A := 100 * C * x.X ^ (1 / 2 + min S.layer.a S.layer.b + η) * K * Z ^ 2
  let T := D * C * x.X ^ (min S.layer.a S.layer.b + η + ε) * (K * (g : ℝ) / Q₀)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hQ₀ : 0 < Q₀ := Real.rpow_pos_of_pos hX _
  have hgR : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hr : 0 < r := Real.sqrt_pos_of_pos
    (div_pos (Real.rpow_pos_of_pos hX _) (mul_pos (zero_lt_one.trans_le b.one_le_P) hJ₀))
  have hK : 0 < K := div_pos
    (mul_pos (by norm_num) (div_pos (zero_lt_one.trans_le b.one_le_M) hgR)) (mul_pos hJ₀ hr)
  have hZ : 0 < Z := mul_pos (by norm_num) hr
  have hPhases (i : ι) (hi : i ∈ I) (j : ι) (hj : j ∈ I) (h : onLevel i j) :=
    S.rankOne_actualPhases_atLevel b hg hi hj hJ₀ hSmall hProduct h.1 h.2.1
  by_cases hAny : ∃ i ∈ I, ∃ j ∈ I, onLevel i j
  swap
  · have hEmpty (i : ι) (hi : i ∈ I) (j : ι) (hj : j ∈ I) : ¬ onLevel i j :=
      fun h => hAny ⟨i, hi, j, hj, h⟩
    have hZero : S.rankOneRowsAtLevel b g B G η J₀ = 0 := by
      unfold rankOneRowsAtLevel
      refine sum_eq_zero (fun i hi => sum_eq_zero (fun j hj => ?_))
      exact ite_eq_right (hEmpty i hi j hj)
    rw [hZero, Nat.cast_zero]
    positivity
  obtain ⟨i₀, hi₀, j₀, hj₀, hLevel⟩ := hAny
  obtain ⟨_, _, hZHalf, _, hKZ, _⟩ := hPhases i₀ hi₀ j₀ hj₀ hLevel
  have hKX : (g : ℝ) * K ≤ x.X := by
    have h := (div_le_iff₀ hX).mp (hKZ.trans (hZHalf.trans (by norm_num : (1 / 2 : ℝ) ≤ 1)))
    simpa only [one_mul] using h
  have hKX' : K ≤ x.X := (le_mul_of_one_le_left hK.le (by exact_mod_cast hg : (1 : ℝ) ≤ g)).trans hKX
  have hLeft (i : ι) (hi : i ∈ I) : ((left i).card : ℝ) ≤ A := by
    obtain ⟨hiS, hgi⟩ := mem_filter.mp hi
    refine S.rankOne_nondividingPartnerCount hFold hC hiS hg hgi (hQK i hi) hZ.le hZHalf
      hOffset hKX hKZ (left i) (fun j hj => (mem_filter.mp (mem_filter.mp hj).1).1) ?_
    intro j hj
    obtain ⟨k, hk, hd⟩ := (mem_filter.mp hj).2
    exact ⟨k, hk.1, hk.2.1, hd, hk.2.2⟩
  have hRight (j : ι) (hj : j ∈ I) : ((right j).card : ℝ) ≤ A := by
    obtain ⟨hjS, hgj⟩ := mem_filter.mp hj
    refine S.rankOne_nondividingPartnerCount hFold hC hjS hg hgj (hQK j hj) hZ.le hZHalf
      hOffset hKX hKZ (right j) (fun i hi => (mem_filter.mp (mem_filter.mp hi).1).1) ?_
    intro i hi
    obtain ⟨k, hk, hd⟩ := (mem_filter.mp hi).2
    exact ⟨k, hk.1, hk.2.1, hd, by simpa only [max_comm] using hk.2.2⟩
  have hBoth (i : ι) (hi : i ∈ I) : ((both i).card : ℝ) ≤ T := by
    obtain ⟨hiS, hgi⟩ := mem_filter.mp hi
    have hCount := hDouble x p S hC hFold hiS hg hgi hK.le hKX' (both i)
      (fun j hj => (mem_filter.mp (mem_filter.mp hj).1).1) (by
        intro j hj
        obtain ⟨hjI, k, hk, hd, hd'⟩ := mem_filter.mp hj
        exact ⟨(mem_filter.mp hjI).2, k, hk.1, hk.2.1, hd, hd'⟩)
    have hqEq : (Q i : ℝ) * (g : ℝ) = S.denominator i := by exact_mod_cast Nat.div_mul_cancel hgi
    have hQpos : (0 : ℝ) < Q i := Nat.cast_pos.mpr
      (Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp (S.dirichlet i hiS).1).1 hgi) hg)
    have h := (hBlock i hiS).1
    change Q₀ ≤ (S.denominator i : ℝ) at h
    rw [← hqEq] at h
    refine hCount.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
    change K / (Q i : ℝ) ≤ K * (g : ℝ) / Q₀
    calc
      _ = K * (g : ℝ) / ((Q i : ℝ) * (g : ℝ)) := by field_simp [hQpos.ne', hgR.ne']
      _ ≤ K * (g : ℝ) / Q₀ := div_le_div_of_nonneg_left (by positivity) hQ₀ h
  have hPointwise (i : ι) (hi : i ∈ I) (j : ι) (hj : j ∈ I) :
      (if onLevel i j then ((rows i j).card : ℝ) else 0) ≤
        (if j ∈ left i then 2 * J₀ else 0) + (if i ∈ right j then 2 * J₀ else 0) +
          (if j ∈ both i then 2 * J₀ else 0) := by
    by_cases h : onLevel i j
    · obtain ⟨k, hk⟩ := (hPhases i hi j hj h).2.2.2.2.2
      have hkHit : hit i j k := hk
      rw [ite_eq_left h]
      have hPos (P : Prop) [Decidable P] : 0 ≤ if P then 2 * J₀ else 0 := by split_ifs <;> positivity
      by_cases hki : Q i ∣ k
      · by_cases hkj : Q j ∣ k
        · have hm : j ∈ both i := mem_filter.mpr ⟨hj, k, hkHit, hki, hkj⟩
          rw [ite_eq_left hm]
          linarith only [h.2.2, hPos (j ∈ left i), hPos (i ∈ right j)]
        · have hm : i ∈ right j := mem_filter.mpr ⟨hi, k, hkHit, hkj⟩
          rw [ite_eq_left hm]
          linarith only [h.2.2, hPos (j ∈ left i), hPos (j ∈ both i)]
      · have hm : j ∈ left i := mem_filter.mpr ⟨hj, k, hkHit, hki⟩
        rw [ite_eq_left hm]
        linarith only [h.2.2, hPos (i ∈ right j), hPos (j ∈ both i)]
    · rw [ite_eq_right h]
      split_ifs <;> positivity
  have hWeighted (F : ι → Finset ι) (c : ℝ) (hSub : ∀ i, F i ⊆ I)
      (hCount : ∀ i ∈ I, ((F i).card : ℝ) ≤ c) :
      (∑ i ∈ I, ∑ j ∈ I, if j ∈ F i then 2 * J₀ else 0) ≤ (I.card : ℝ) * (2 * J₀ * c) := by
    calc
      _ = ∑ i ∈ I, ((F i).card : ℝ) * (2 * J₀) := by
        apply sum_congr rfl
        intro i _
        rw [← sum_filter, filter_mem_eq_inter, inter_eq_right.mpr (hSub i), sum_const, nsmul_eq_mul]
      _ ≤ ∑ _i ∈ I, c * (2 * J₀) := sum_le_sum (fun i hi =>
        mul_le_mul_of_nonneg_right (hCount i hi) (by positivity))
      _ = _ := by rw [sum_const, nsmul_eq_mul]; ring
  have hReverse : (∑ i ∈ I, ∑ j ∈ I, if i ∈ right j then 2 * J₀ else 0) ≤
      (I.card : ℝ) * (2 * J₀ * A) := by
    rw [sum_comm]
    exact hWeighted right A (fun _ => filter_subset _ _) hRight
  have hSum : (S.rankOneRowsAtLevel b g B G η J₀ : ℝ) ≤ (I.card : ℝ) * (2 * J₀ * A) +
      (I.card : ℝ) * (2 * J₀ * A) + (I.card : ℝ) * (2 * J₀ * T) := by
    unfold rankOneRowsAtLevel
    simp only [Nat.cast_sum, Nat.cast_ite, Nat.cast_zero]
    refine (sum_le_sum (fun i hi => sum_le_sum (fun j hj => hPointwise i hi j hj))).trans ?_
    simp only [sum_add_distrib]
    exact add_le_add (add_le_add (hWeighted left A (fun _ => filter_subset _ _) hLeft) hReverse)
      (hWeighted both T (fun _ => filter_subset _ _) hBoth)
  refine hSum.trans_eq ?_
  dsimp only [I, A, T]
  ring
/-- The product scale of a bilinear box is at least X to the power one minus its deficit. -/
private theorem productScale_ge_rpow (b : BilinearBox) (x : Scale) :
    x.X ^ (1 - b.deficit x) ≤ b.productScale := by
  have hX : 1 < x.X := by linarith [x.two_le]
  have hX₀ := zero_lt_one.trans hX
  have hY : 0 < b.productScale := mul_pos (zero_lt_one.trans_le b.one_le_M) (zero_lt_one.trans_le b.one_le_P)
  have hLog := Real.log_pos hX
  have h : Real.log (x.X / b.productScale) ≤ b.deficit x * Real.log x.X :=
    (div_le_iff₀ hLog).mp (le_max_right 0 _)
  conv at h => lhs; rw [Real.log_div hX₀.ne' hY.ne']
  apply (Real.log_le_log_iff (Real.rpow_pos_of_pos hX₀ _) hY).mp
  rw [Real.log_rpow hX₀]
  nlinarith only [h]
/-- Bounds the long side by the difference between the product and short-side exponents. -/
private theorem longLength_le_rpow (b : BilinearBox) (x : Scale) {w l : ℝ}
    (hY : b.productScale ≤ x.X ^ w) (hM : x.X ^ l ≤ b.M) : b.P ≤ x.X ^ (w - l) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  apply le_of_mul_le_mul_left _ (Real.rpow_pos_of_pos hX l)
  calc
    _ ≤ b.productScale := mul_le_mul_of_nonneg_right hM (zero_le_one.trans b.one_le_P)
    _ ≤ x.X ^ w := hY
    _ = _ := by rw [← Real.rpow_add hX]; congr 1; ring

/-- The row-count cap from the gcd cut gives the actual denominator and offset
conditions required by the nondividing count. -/
private theorem rankOne_levelGeometry (S : DualHeightSamples x p ι) (b : BilinearBox)
    {g : ℕ} (hg : 0 < g) {η γ J₀ : ℝ} (hη : 0 ≤ η) (hησ : η ≤ p.sigma / 64) (hγ : 0 ≤ γ)
    (h1024 : 1024 ≤ x.X ^ (1 / 4 : ℝ))
    (hY : b.productScale ≤ x.X ^ (1 - b.deficit x + η)) (hWindow : b.cubeRootWindow x p)
    (hDeficit : b.deficit x ≤ p.delta - S.layer.b + p.sigma) (hJ₀ : 1 ≤ J₀)
    (hJCap : J₀ ≤ x.X ^ (max 0 (p.delta + min S.layer.a S.layer.b - S.layer.b +
      max (-γ) (b.deficit x - 2 * γ) - 2 * b.deficit x) + p.sigma / 4)) :
    let r := Real.sqrt (x.X ^ η / (b.P * J₀))
    let K := 8 * (b.M / (g : ℝ)) / (J₀ * r)
    let Z := 16 * r
    1024 * x.X ^ η ≤ b.P * J₀ ∧
      (∀ i ∈ S.divisibleIndices g, ((S.denominator i / g : ℕ) : ℝ) ≤ K) ∧ 1 / (x.D : ℝ) ≤ Z := by
  intro r K Z
  let a := S.layer.a
  let u := min S.layer.a S.layer.b
  let s := b.deficit x
  let v := max (-γ) (s - 2 * γ)
  let cap := max 0 (p.delta + u - S.layer.b + v - 2 * s) + p.sigma / 4
  let w := 1 - s + η
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hs : 0 ≤ s := le_max_left _ _
  have hσ : p.sigma < 1 := by linarith only [p.sigma_gap, p.delta_ge]
  have hv : v ≤ s := max_le (by linarith only [hγ, hs]) (by linarith only [hγ])
  have hJCap' : cap ≤ p.delta + p.sigma / 4 := by
    have h := max_le (by linarith only [p.delta_ge] : 0 ≤ p.delta)
      (show p.delta + u - S.layer.b + v - 2 * s ≤ p.delta by
        linarith only [min_le_right a S.layer.b, hv, hs])
    exact add_le_add h le_rfl
  have hSCap : s + cap ≤ p.delta + 5 * p.sigma / 4 := by
    dsimp only [cap]
    rcases le_total 0 (p.delta + u - S.layer.b + v - 2 * s) with h | h
    · rw [max_eq_right h]
      linarith only [min_le_right a S.layer.b, hv, p.sigma_pos]
    · rw [max_eq_left h]
      linarith only [hDeficit, S.layer.b_nonneg]
  have hP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hM : 0 < b.M := zero_lt_one.trans_le b.one_le_M
  have hgR : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hJpos : 0 < J₀ := zero_lt_one.trans_le hJ₀
  have hPJpos : 0 < b.P * J₀ := mul_pos hP hJpos
  have hPow : 0 < x.X ^ η := Real.rpow_pos_of_pos hX _
  have hr : 0 < r := Real.sqrt_pos_of_pos (div_pos hPow hPJpos)
  have hrSq : r ^ 2 = x.X ^ η / (b.P * J₀) := Real.sq_sqrt (div_nonneg hPow.le hPJpos.le)
  have hK : 0 < K := div_pos (mul_pos (by norm_num) (div_pos hM hgR)) (mul_pos hJpos hr)
  have hYLower := productScale_ge_rpow b x
  have hPLower : x.X ^ (1 / 2 : ℝ) ≤ b.P := by
    apply le_of_mul_le_mul_left _ (Real.rpow_pos_of_pos hX p.upper)
    calc
      _ = x.X ^ (p.upper + 1 / 2) := (Real.rpow_add hX _ _).symm
      _ ≤ x.X ^ (1 - s) := by
        apply Real.rpow_le_rpow_of_exponent_le hX₁
        unfold DualHeightParameters.upper
        linarith only [hDeficit, S.layer.b_nonneg]
      _ ≤ b.productScale := hYLower
      _ ≤ _ := mul_le_mul_of_nonneg_right hWindow.2 hP.le
  have hPJUpper : b.P * J₀ ≤ x.X := by
    have hExp : w - p.lower + cap ≤ 1 := by
      dsimp only [w, DualHeightParameters.lower]
      linarith only [hJCap', p.delta_ge, p.sigma_pos, hs, hησ]
    calc
      _ ≤ x.X ^ (w - p.lower) * x.X ^ cap :=
        mul_le_mul (longLength_le_rpow b x hY hWindow.1) hJCap hJpos.le (by positivity)
      _ = x.X ^ (w - p.lower + cap) := (Real.rpow_add hX _ _).symm
      _ ≤ x.X ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le hX₁ hExp
      _ = _ := Real.rpow_one _
  have hSmall : 1024 * x.X ^ η ≤ b.P * J₀ := by
    calc
      _ ≤ x.X ^ (1 / 4 : ℝ) * x.X ^ η := mul_le_mul_of_nonneg_right h1024 hPow.le
      _ = x.X ^ (1 / 4 + η) := (Real.rpow_add hX _ _).symm
      _ ≤ x.X ^ (1 / 2 : ℝ) := Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hησ, hσ])
      _ ≤ b.P := hPLower
      _ ≤ _ := le_mul_of_one_le_right hP.le hJ₀
  have hLengthSq : ((g : ℝ) * K) ^ 2 = 64 * (b.M * b.productScale / (J₀ * x.X ^ η)) := by
    have hEq : (g : ℝ) * K = 8 * b.M / (J₀ * r) := by dsimp only [K]; field_simp [hgR.ne']
    rw [hEq, div_pow, mul_pow J₀ r, hrSq]
    unfold BilinearBox.productScale
    field_simp [hPow.ne', hJpos.ne', hP.ne']
    ring
  have hLength : Real.sqrt x.X ≤ (g : ℝ) * K := by
    have hBand : x.X * (J₀ * x.X ^ η) ≤ b.M * b.productScale := by
      have hExp : 1 + (cap + η) ≤ p.lower + (1 - s) := by
        unfold DualHeightParameters.lower
        linarith only [hSCap, p.delta_ge, hησ, p.sigma_gap]
      calc
        _ ≤ x.X * (x.X ^ cap * x.X ^ η) := mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_right hJCap hPow.le) hX.le
        _ = x.X ^ (1 + (cap + η)) := by rw [Real.rpow_add hX 1, Real.rpow_one, Real.rpow_add hX cap η]
        _ ≤ x.X ^ (p.lower + (1 - s)) := Real.rpow_le_rpow_of_exponent_le hX₁ hExp
        _ = x.X ^ p.lower * x.X ^ (1 - s) := Real.rpow_add hX _ _
        _ ≤ _ := mul_le_mul hWindow.1 hYLower (by positivity) hM.le
    apply (sq_le_sq₀ (Real.sqrt_nonneg _) (mul_nonneg hgR.le hK.le)).mp
    rw [hLengthSq, Real.sq_sqrt hX.le]
    refine ((le_div_iff₀ (mul_pos hJpos hPow)).mpr hBand).trans ?_
    exact le_mul_of_one_le_left (div_nonneg (mul_nonneg hM.le (mul_nonneg hM.le hP.le)) (by positivity))
      (by norm_num)
  have hRadius : 1 / (x.D : ℝ) ≤ Z := by
    have hD : (0 : ℝ) < x.D := Nat.cast_pos.mpr x.D_pos
    have hTwo : 1 / (x.D : ℝ) ≤ 2 / Real.sqrt x.X :=
      (div_le_div_iff₀ hD (Real.sqrt_pos_of_pos hX)).mpr (by simpa only [one_mul] using x.sqrt_le_two_mul_D)
    refine hTwo.trans ?_
    apply (sq_le_sq₀ (by positivity) (show 0 ≤ Z from (mul_pos (by norm_num) hr).le)).mp
    have hrLower : 1 / x.X ≤ r ^ 2 := by
      rw [hrSq]
      calc
        _ ≤ x.X ^ η / x.X := div_le_div_of_nonneg_right (Real.one_le_rpow hX₁ hη) hX.le
        _ ≤ _ := div_le_div_of_nonneg_left hPow.le hPJpos hPJUpper
    dsimp only [Z]
    rw [div_pow, Real.sq_sqrt hX.le, mul_pow]
    rw [show (2 : ℝ) ^ 2 / x.X = 4 * (1 / x.X) by ring, show (16 : ℝ) ^ 2 = 256 by norm_num]
    linarith only [hrLower, show 0 ≤ 1 / x.X by positivity]
  refine ⟨hSmall, ?_, hRadius⟩
  intro i hi
  obtain ⟨hi, hgi⟩ := mem_filter.mp hi
  have hq : (S.denominator i : ℝ) ≤ Real.sqrt x.X :=
    (Nat.cast_le.mpr (mem_Icc.mp (S.dirichlet i hi).1).2).trans x.D_le_sqrt
  apply (mul_le_mul_iff_of_pos_right hgR).mp
  rw [show (((S.denominator i / g : ℕ) : ℝ) * (g : ℝ)) = S.denominator i by exact_mod_cast Nat.div_mul_cancel hgi]
  exact hq.trans (hLength.trans_eq (mul_comm _ _))
/-- The square root of a positive real power halves its exponent. -/
private theorem sqrt_rpow_eq {X : ℝ} (hX : 0 < X) (t : ℝ) : Real.sqrt (X ^ t) = X ^ (t / 2) := by
  rw [Real.sqrt_eq_rpow, ← Real.rpow_mul hX.le]
  congr 1
  ring
/-- Bounds the cardinality of a rank-one collision row set in terms of the gcd cutoff. -/
private theorem rankOne_collisionRows_card_le_gcd (S : DualHeightSamples x p ι) (b : BilinearBox)
    {g : ℕ} (hg : 0 < g) {B G η : ℝ} (hG : 0 ≤ G) (i j : ι)
    (hRank : rowRank (S.collisionRows b g B G η i j) = 1) :
    ((S.collisionRows b g B G η i j).card : ℝ) ≤ G := by
  classical
  let rows := S.collisionRows b g B G η i j
  have hA : 0 < b.M / (g : ℝ) := div_pos (zero_lt_one.trans_le b.one_le_M) (Nat.cast_pos.mpr hg)
  refine gramRows_rankOne_card_le_of_gcd_le rows G hG hRank ?_ ?_
  · intro v hv
    change v ∈ S.collisionRows b g B G η i j at hv
    unfold collisionRows gramRows at hv
    have h := Fintype.mem_piFinset.mp (mem_filter.mp hv).1 0
    have h₀ : ⌈b.M / (g : ℝ)⌉ ≤ v 0 := (mem_Ico.mp (by simpa using h)).1
    exact (Int.ceil_pos.mpr hA).trans_le h₀
  · intro v hv
    change v ∈ S.collisionRows b g B G η i j at hv
    unfold collisionRows gramRows at hv
    exact (mem_filter.mp hv).2.2.2.2.1.le

/-- Normalize the two rank-one counts by the full Gram budget and pay both
throughout the short-variable window. -/
theorem has_rankOneRowsAtLevel_normalized (p : DualHeightParameters) {η : ℝ}
    (hη : 0 < η) (hησ : η ≤ p.sigma / 64) (C₁ : ℝ) (hC₁ : 0 < C₁) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type*} (S : DualHeightSamples x p ι) (b : BilinearBox)
        {g : ℕ}, 0 < g → ∀ (B G J₀ γ : ℝ), X₀ ≤ x.X →
        S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
        DualHeightSampleBound S η C₁ → b.productScale ≤ x.X * x.log ^ 2 →
        b.deficit x ≤ p.delta - S.layer.b + p.sigma → b.cubeRootWindow x p →
        1 ≤ J₀ → 0 ≤ B → 0 ≤ G →
        B ≤ 20 * (b.M / (g : ℝ) ^ 2) * x.X ^ (max (-γ) (b.deficit x - 2 * γ) + η) →
        G ≤ x.X ^ (max 0 (p.delta + min S.layer.a S.layer.b - S.layer.b +
          max (-γ) (b.deficit x - 2 * γ) - 2 * b.deficit x) + p.sigma / 4) →
        (S.rankOneRowsAtLevel b g B G η J₀ : ℝ) ≤
          C * (S.indices.card : ℝ) * (x.dualHeight S.layer.a / b.P) ^ 2 * x.X ^ (-p.sigma / 4) *
            (((S.divisibleIndices g).card : ℝ) / (g : ℝ)) := by
  classical
  obtain ⟨D, hD, hCount⟩ := has_rankOneRowsAtLevel_sum_le (η := η) hη
  obtain ⟨XLog, hXLog, hLog⟩ := Scale.eventually_log_pow_le_rpow 2 η hη
  obtain ⟨XConst, hXConst⟩ := Filter.eventually_atTop.mp ((tendsto_rpow_atTop hη).eventually_ge_atTop (2 * C₁))
  obtain ⟨XLarge, hXLarge⟩ := Filter.eventually_atTop.mp
    ((tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 4)).eventually_ge_atTop (1024 : ℝ))
  let XNeed := max XLog (max XConst (max XLarge (Real.exp 1)))
  let K₀ := (819200 + 16 * D * Real.sqrt 40) * C₁
  refine ⟨K₀, XNeed, by dsimp only [K₀]; positivity, hXLog.trans (le_max_left _ _), ?_⟩
  intro x ι S b g hg B G J₀ γ hx hBlock hCard hFold hW hDeficit hWindow hJ₀ hB hG hBupper hGupper
  dsimp only [XNeed] at hx
  have hxLog := (le_max_left XLog _).trans hx
  have hxConstLarge := (le_max_right XLog _).trans hx
  have hxConst := (le_max_left XConst _).trans hxConstLarge
  have hxLargeExp := (le_max_right XConst _).trans hxConstLarge
  have hxLarge := (le_max_left XLarge _).trans hxLargeExp
  have hxExp := (le_max_right XLarge _).trans hxLargeExp
  let R : ℝ := S.indices.card
  let a := S.layer.a
  let u := min S.layer.a S.layer.b
  let s := b.deficit x
  let v := max (-γ) (s - 2 * γ)
  let w := 1 - s + η
  let l := p.lower
  let Y := b.productScale
  let H := x.dualHeight a
  let E := (H / b.P) ^ 2
  let r := Real.sqrt (x.X ^ η / (b.P * J₀))
  let K := 8 * (b.M / (g : ℝ)) / (J₀ * r)
  let Z := 16 * r
  let Q₀ := x.X ^ (1 / 2 - γ)
  let N := R * E * x.X ^ (-p.sigma / 4) / (g : ℝ)
  let rows (i j : ι) := S.collisionRows b g B G η i j
  let I := S.divisibleIndices g
  let onLevel (i j : ι) : Prop := rowRank (rows i j) = 1 ∧ J₀ ≤ ((rows i j).card : ℝ) ∧
    ((rows i j).card : ℝ) ≤ 2 * J₀
  have hX₁ : 1 < x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans hX₁
  have hgR : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hM : 0 < b.M := zero_lt_one.trans_le b.one_le_M
  have hYpos : 0 < Y := mul_pos hM hP
  have hH : 0 < H := x.dualHeight_pos _
  have hR : 0 ≤ R := Nat.cast_nonneg _
  have hJpos : 0 < J₀ := zero_lt_one.trans_le hJ₀
  have hPow : 0 < x.X ^ η := Real.rpow_pos_of_pos hX _
  have hQ : 0 < Q₀ := Real.rpow_pos_of_pos hX _
  have hr : 0 < r := Real.sqrt_pos_of_pos (div_pos hPow (mul_pos hP hJpos))
  have hrSq : r ^ 2 = x.X ^ η / (b.P * J₀) := Real.sq_sqrt (div_nonneg hPow.le (by positivity))
  have hs : 0 ≤ s := le_max_left _ _
  by_cases hAny : ∃ i ∈ I, ∃ j ∈ I, onLevel i j
  swap
  · have hEmpty (i : ι) (hi : i ∈ I) (j : ι) (hj : j ∈ I) : ¬ onLevel i j :=
      fun h => hAny ⟨i, hi, j, hj, h⟩
    have hZero : S.rankOneRowsAtLevel b g B G η J₀ = 0 := by
      unfold rankOneRowsAtLevel
      exact sum_eq_zero (fun i hi => sum_eq_zero (fun j hj => ite_eq_right (hEmpty i hi j hj)))
    rw [hZero, Nat.cast_zero]
    positivity
  obtain ⟨i, hi, j, hj, hLevel⟩ := hAny
  have hiS := (mem_filter.mp hi).1
  have hγ₀ : 0 ≤ γ := by
    have hq : (S.denominator i : ℝ) ≤ x.D := Nat.cast_le.mpr (mem_Icc.mp (S.dirichlet i hiS).1).2
    have h := (hBlock i hiS).1.trans (hq.trans x.D_le_sqrt)
    rw [Real.sqrt_eq_rpow] at h
    linarith only [(Real.rpow_le_rpow_left_iff hX₁).mp h]
  have hγ := S.denominatorSaving_le hC₁.le (hXConst x.X hxConst) hBlock hFold.1 hCard
  have hJg : J₀ ≤ G := hLevel.2.1.trans (rankOne_collisionRows_card_le_gcd S b hg hG i j hLevel.1)
  have hJB : J₀ ≤ 2 * B := hLevel.2.1.trans (S.collisionRows_rankOne_card_le b g hB i j hLevel.1)
  have hLogGe : 1 ≤ x.log := by
    unfold Scale.log
    simpa only [Real.log_exp] using Real.log_le_log (Real.exp_pos 1) (by linarith : Real.exp 1 ≤ 2 * x.X)
  have hY : Y ≤ x.X ^ w := by
    dsimp only [w]
    rw [Real.rpow_add hX]
    exact (b.productScale_le_rpow x hLogGe hW).trans
      (mul_le_mul_of_nonneg_left (hLog x hxLog) (by positivity))
  have hY' : Y ≤ x.X * x.X ^ η := by
    calc
      _ ≤ x.X ^ (1 + η) := hY.trans (Real.rpow_le_rpow_of_exponent_le hX₁.le (by dsimp only [w]; linarith only [hs]))
      _ = _ := by rw [Real.rpow_add hX, Real.rpow_one]
  obtain ⟨hSmall, hQK, hOffset⟩ := rankOne_levelGeometry S b hg hη.le hησ hγ₀ (hXLarge x.X hxLarge)
    hY hWindow hDeficit hJ₀ (hJg.trans hGupper)
  have hRaw := hCount x p S b hg (B := B) (G := G) (J₀ := J₀) hJpos hC₁.le hFold hBlock hSmall hY' hQK hOffset
  obtain ⟨_, _, _, hKZ, _, _⟩ := S.rankOne_actualPhases_atLevel b hg hi hj hJpos hSmall hY' hLevel.1 hLevel.2.1
  change K * Z = 128 * (b.M / (g : ℝ)) / J₀ at hKZ
  have hPupper := longLength_le_rpow b x hY hWindow.1
  have hHbudget : x.X ^ (2 - p.delta + S.layer.b) ≤ R * H ^ 2 := by
    rw [← S.layer.sampleCutoff_mul_left_sq x]
    exact mul_le_mul_of_nonneg_right hCard (sq_nonneg _)
  have hBudget (e : ℝ) (he : e ≤ 2 - p.delta + S.layer.b - p.sigma / 4) :
      x.X ^ e ≤ R * H ^ 2 * x.X ^ (-p.sigma / 4) := by
    calc
      _ ≤ x.X ^ (2 - p.delta + S.layer.b + (-p.sigma / 4)) :=
        Real.rpow_le_rpow_of_exponent_le hX₁.le (by linarith only [he])
      _ = x.X ^ (2 - p.delta + S.layer.b) * x.X ^ (-p.sigma / 4) := Real.rpow_add hX _ _
      _ ≤ _ := mul_le_mul_of_nonneg_right hHbudget (by positivity)
  have hNorm : N * ((g : ℝ) * b.P ^ 2) = R * H ^ 2 * x.X ^ (-p.sigma / 4) := by
    dsimp only [N, E]
    rw [div_pow]
    field_simp [hP.ne', hgR.ne']
  have hSqrtP : Real.sqrt b.P ≤ x.X ^ ((w - l) / 2) :=
    (Real.sqrt_le_sqrt hPupper).trans_eq (sqrt_rpow_eq hX _)
  have hNondiv : x.X ^ (1 / 2 + u + η) * J₀ * K * Z ^ 2 ≤ 2048 * N := by
    apply (mul_le_mul_iff_of_pos_right (mul_pos hgR (sq_pos_of_pos hP))).mp
    have hRootP : Real.sqrt b.P * Real.sqrt b.P = b.P := by
      simpa only [pow_two] using Real.sq_sqrt hP.le
    have hSmallRoot : r * Real.sqrt b.P ≤ x.X ^ (η / 2) := by
      calc
        _ = Real.sqrt (x.X ^ η / J₀) := by
          dsimp only [r]
          rw [← Real.sqrt_mul (div_nonneg hPow.le (by positivity))]
          congr 1
          field_simp [hP.ne', hJpos.ne']
        _ ≤ Real.sqrt (x.X ^ η) := Real.sqrt_le_sqrt (div_le_self hPow.le hJ₀)
        _ = _ := sqrt_rpow_eq hX _
    have hExp : w + (w - l) / 2 + η / 2 + (1 / 2 + u + η) ≤ 2 - p.delta + S.layer.b - p.sigma / 4 := by
      dsimp only [w, l, DualHeightParameters.lower]
      linarith only [hησ, hs, min_le_right a S.layer.b, p.sigma_pos]
    calc
      _ = x.X ^ (1 / 2 + u + η) * (J₀ * (K * Z)) * Z * ((g : ℝ) * b.P ^ 2) := by ring
      _ = 2048 * (Y * r * b.P) * x.X ^ (1 / 2 + u + η) := by
        rw [hKZ]
        dsimp only [Z, Y, BilinearBox.productScale]
        field_simp [hJpos.ne', hgR.ne']
        ring
      _ = 2048 * (Y * Real.sqrt b.P) * (r * Real.sqrt b.P) * x.X ^ (1 / 2 + u + η) := by
        rw [show 2048 * (Y * Real.sqrt b.P) * (r * Real.sqrt b.P) * x.X ^ (1 / 2 + u + η) =
          2048 * (Y * r * (Real.sqrt b.P * Real.sqrt b.P)) * x.X ^ (1 / 2 + u + η) by ring, hRootP]
      _ ≤ 2048 * (x.X ^ w * x.X ^ ((w - l) / 2)) * x.X ^ (η / 2) * x.X ^ (1 / 2 + u + η) := by gcongr
      _ = 2048 * x.X ^ (w + (w - l) / 2 + η / 2 + (1 / 2 + u + η)) := by
        rw [Real.rpow_add hX (w + (w - l) / 2 + η / 2), Real.rpow_add hX (w + (w - l) / 2), Real.rpow_add hX w]
        ring
      _ ≤ 2048 * (R * H ^ 2 * x.X ^ (-p.sigma / 4)) := mul_le_mul_of_nonneg_left (hBudget _ hExp) (by norm_num)
      _ = _ := by rw [mul_assoc (2048 : ℝ) N, hNorm]
  have hDouble : x.X ^ (u + η + η) * J₀ * K * (g : ℝ) / Q₀ ≤ 8 * Real.sqrt 40 * N := by
    apply (mul_le_mul_iff_of_pos_right (mul_pos hgR (sq_pos_of_pos hP))).mp
    have hKscale : J₀ * K * (g : ℝ) = 8 * b.M / r := by
      dsimp only [K]
      field_simp [hJpos.ne', hr.ne', hgR.ne']
    have hGR : (g : ℝ) / r ≤ Real.sqrt 40 * x.X ^ (w / 2 + v / 2) := by
      have hFirst : (g : ℝ) / r ≤ Real.sqrt (40 * Y * x.X ^ v) := by
        apply (sq_le_sq₀ (by positivity) (Real.sqrt_nonneg _)).mp
        rw [div_pow, hrSq, Real.sq_sqrt (by positivity)]
        calc
          _ = ((g : ℝ) ^ 2 * b.P * J₀) / x.X ^ η := by
            field_simp [hP.ne', hJpos.ne', hPow.ne']
          _ ≤ ((g : ℝ) ^ 2 * b.P * (40 * (b.M / (g : ℝ) ^ 2) * x.X ^ (v + η))) / x.X ^ η := by
            have hb : J₀ ≤ 40 * (b.M / (g : ℝ) ^ 2) * x.X ^ (v + η) := by
              refine hJB.trans ((mul_le_mul_of_nonneg_left hBupper (by norm_num : (0 : ℝ) ≤ 2)).trans_eq ?_)
              ring
            exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hb (by positivity)) hPow.le
          _ = _ := by
            rw [Real.rpow_add hX v η]
            dsimp only [Y, BilinearBox.productScale]
            field_simp [hgR.ne', hPow.ne']
      calc
        _ ≤ Real.sqrt (40 * Y * x.X ^ v) := hFirst
        _ = Real.sqrt 40 * Real.sqrt Y * x.X ^ (v / 2) := by
          rw [Real.sqrt_mul (show 0 ≤ 40 * Y by positivity), Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 40), sqrt_rpow_eq hX]
        _ ≤ Real.sqrt 40 * x.X ^ (w / 2) * x.X ^ (v / 2) := by
          gcongr
          exact (Real.sqrt_le_sqrt hY).trans_eq (sqrt_rpow_eq hX _)
        _ = _ := by rw [mul_assoc, ← Real.rpow_add hX]
    have hV : γ + v / 2 ≤ p.delta / 2 + p.sigma / 2 + η := by
      dsimp only [v]
      rcases le_total (-γ) (s - 2 * γ) with h | h
      · rw [max_eq_right h]
        linarith only [hDeficit, S.layer.b_nonneg, hη]
      · rw [max_eq_left h]
        linarith only [hγ, le_max_left a S.layer.b, S.layer.a_nonneg, p.sigma_pos]
    have hExp : w + (w - l) + (w / 2 + v / 2) + (u + η + η) - (1 / 2 - γ) ≤
        2 - p.delta + S.layer.b - p.sigma / 4 := by
      dsimp only [w, l, DualHeightParameters.lower]
      linarith only [hV, hs, min_le_right a S.layer.b, hησ, p.delta_ge, p.sigma_pos]
    calc
      _ = x.X ^ (u + η + η) * (J₀ * K * (g : ℝ)) / Q₀ * ((g : ℝ) * b.P ^ 2) := by ring
      _ = 8 * (Y * b.P * ((g : ℝ) / r)) * (x.X ^ (u + η + η) / Q₀) := by
        rw [hKscale]
        dsimp only [Y, BilinearBox.productScale]
        ring
      _ ≤ 8 * (x.X ^ w * x.X ^ (w - l) * (Real.sqrt 40 * x.X ^ (w / 2 + v / 2))) *
          (x.X ^ (u + η + η) / Q₀) := by gcongr
      _ = 8 * Real.sqrt 40 * x.X ^ (w + (w - l) + (w / 2 + v / 2) + (u + η + η) - (1 / 2 - γ)) := by
        dsimp only [Q₀]
        rw [Real.rpow_sub hX (w + (w - l) + (w / 2 + v / 2) + (u + η + η)) (1 / 2 - γ),
          Real.rpow_add hX (w + (w - l) + (w / 2 + v / 2)),
          Real.rpow_add hX (w + (w - l)), Real.rpow_add hX w]
        ring
      _ ≤ (8 * Real.sqrt 40) * (R * H ^ 2 * x.X ^ (-p.sigma / 4)) :=
        mul_le_mul_of_nonneg_left (hBudget _ hExp) (by positivity)
      _ = _ := by rw [mul_assoc (8 * Real.sqrt 40) N, hNorm]
  calc
    _ ≤ (I.card : ℝ) * (400 * C₁ * x.X ^ (1 / 2 + u + η) * J₀ * K * Z ^ 2 +
          2 * D * C₁ * x.X ^ (u + η + η) * J₀ * K * (g : ℝ) / Q₀) := hRaw
    _ = (I.card : ℝ) * (400 * C₁ * (x.X ^ (1 / 2 + u + η) * J₀ * K * Z ^ 2) +
          2 * D * C₁ * (x.X ^ (u + η + η) * J₀ * K * (g : ℝ) / Q₀)) := by ring
    _ ≤ (I.card : ℝ) * (400 * C₁ * (2048 * N) + 2 * D * C₁ * (8 * Real.sqrt 40 * N)) := by gcongr
    _ = _ := by dsimp only [I, N, R, E, H, K₀]; ring
/-- The dyadic levels together dominate the full rank-one row count. -/
private theorem rankOneRows_le_sum_levels (S : DualHeightSamples x p ι) (b : BilinearBox) {g : ℕ}
    (hg : 0 < g) (B G η : ℝ) (hG : 0 ≤ G) (levels : Finset ℕ)
    (hCover : ∀ t ∈ Set.Icc (1 : ℝ) G, ∃ k ∈ levels, (2 : ℝ) ^ k ≤ t ∧ t ≤ 2 * (2 : ℝ) ^ k) :
    S.rankOneRows b g B G η ≤ ∑ k ∈ levels, S.rankOneRowsAtLevel b g B G η ((2 : ℝ) ^ k) := by
  classical
  let I := S.divisibleIndices g
  let rows (i j : ι) := S.collisionRows b g B G η i j
  let q (i j : ι) (k : ℕ) := if rowRank (rows i j) = 1 ∧ (2 : ℝ) ^ k ≤ ((rows i j).card : ℝ) ∧
    ((rows i j).card : ℝ) ≤ 2 * (2 : ℝ) ^ k then (rows i j).card else 0
  have hPair (i j : ι) : (if rowRank (rows i j) = 1 then (rows i j).card else 0) ≤ ∑ k ∈ levels, q i j k := by
    by_cases hRank : rowRank (rows i j) = 1
    · rw [ite_eq_left hRank]
      by_cases hJ : (rows i j).card = 0
      · exact hJ.symm ▸ Nat.zero_le _
      have hJ₀ : (1 : ℝ) ≤ (rows i j).card := by exact_mod_cast Nat.pos_of_ne_zero hJ
      obtain ⟨k, hk, hlo, hhi⟩ := hCover _ (Set.mem_Icc.mpr ⟨hJ₀, rankOne_collisionRows_card_le_gcd S b hg hG i j hRank⟩)
      have h := single_le_sum (s := levels) (f := q i j) (fun _ _ => Nat.zero_le _) hk
      simpa only [q, hRank, hlo, hhi, and_self, ite_true] using h
    · rw [ite_eq_right hRank]
      exact Nat.zero_le _
  calc
    _ ≤ ∑ i ∈ I, ∑ j ∈ I, ∑ k ∈ levels, q i j k := sum_le_sum (fun i _ => sum_le_sum (fun j _ => hPair i j))
    _ = _ := by
      simp only [rankOneRowsAtLevel, I, q, rows]
      rw [sum_comm (s := levels)]
      apply sum_congr rfl
      intro i _
      exact sum_comm

/-- The full rank-one contribution in (DLV-E57) after the dyadic and divisor sums. -/
theorem has_rankOneRows_bound (p : DualHeightParameters) :
    ∃ η₀ ρ : ℝ, 0 < η₀ ∧ 0 < ρ ∧ ∀ η C₁ : ℝ, 0 < η → η ≤ η₀ → 0 < C₁ →
      ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
        ∀ (x : Scale) {ι : Type*} (S : DualHeightSamples x p ι) (b : BilinearBox) (γ : ℝ),
          X₀ ≤ x.X → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
          DualHeightSampleBound S η C₁ → b.productScale ≤ x.X * x.log ^ 2 →
          b.deficit x ≤ p.delta - S.layer.b + p.sigma → b.cubeRootWindow x p →
          (∑ g ∈ Icc 1 ⌊p.gcdCutoff x⌋₊, Real.sqrt (S.rankOneRows b g (b.collisionResidualBound x g γ η)
            (S.layer.collisionRowGcdCutoff x b γ) η : ℝ)) ≤
            C * S.indices.card * (x.dualHeight S.layer.a / b.P) * x.X ^ (-ρ) := by
  classical
  let ζ := p.sigma / 32
  have hζ : 0 < ζ := div_pos p.sigma_pos (by norm_num)
  obtain ⟨D, hD, hDiv⟩ := has_sum_divisibleIndices_card_le hζ
  obtain ⟨XLog, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 1 ζ hζ
  refine ⟨p.sigma / 64, p.sigma / 16, div_pos p.sigma_pos (by norm_num),
    div_pos p.sigma_pos (by norm_num), ?_⟩
  intro η C₁ hη hησ hC₁
  obtain ⟨A, XLevel, hA, hXLevel, hAtLevel⟩ := has_rankOneRowsAtLevel_normalized p hη hησ C₁ hC₁
  let Lconst := 1 / Real.log 2 + 1
  have hLogTwo : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hLconst : 0 < Lconst := by dsimp only [Lconst]; positivity
  let C := 2 * D * Lconst * A
  have hC : 0 < C := by dsimp only [C]; positivity
  refine ⟨Real.sqrt C, max XLevel (max XLog (Real.exp 1)), Real.sqrt_pos_of_pos hC,
    hXLevel.trans (le_max_left _ _), ?_⟩
  intro x ι S b γ hx hBlock hCard hFold hW hDeficit hWindow
  let I := Icc 1 ⌊p.gcdCutoff x⌋₊
  let G := S.layer.collisionRowGcdCutoff x b γ
  let B (g : ℕ) := b.collisionResidualBound x g γ η
  let J (g : ℕ) : ℝ := S.rankOneRows b g (B g) G η
  let R : ℝ := S.indices.card
  let H := x.dualHeight S.layer.a / b.P
  let E := H ^ 2
  let T := Lconst * A * R * E * x.X ^ (-p.sigma / 4 + ζ)
  have hX₁ : 1 < x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans hX₁
  have hH : 0 < H := div_pos (x.dualHeight_pos _) (zero_lt_one.trans_le b.one_le_P)
  have hR : 0 < R := (Real.rpow_pos_of_pos hX _).trans_le hCard
  have hT : 0 ≤ T := by dsimp only [T, E]; positivity
  obtain ⟨i, hi⟩ := card_pos.mp (Nat.cast_pos.mp hR)
  have hγ : 0 ≤ γ := by
    have hq : (S.denominator i : ℝ) ≤ x.D := Nat.cast_le.mpr (mem_Icc.mp (S.dirichlet i hi).1).2
    have h := (hBlock i hi).1.trans (hq.trans x.D_le_sqrt)
    rw [Real.sqrt_eq_rpow] at h
    linarith only [(Real.rpow_le_rpow_left_iff hX₁).mp h]
  have hG : 0 ≤ G := Real.rpow_nonneg hX.le _
  have hGX : G ≤ x.X := by
    let s := b.deficit x
    let v := max (-γ) (s - 2 * γ)
    have hs : 0 ≤ s := le_max_left _ _
    have hv : v ≤ s := max_le (by linarith only [hγ, hs]) (by linarith only [hγ])
    have hc : p.delta + min S.layer.a S.layer.b - S.layer.b + v - 2 * s ≤ p.delta := by
      linarith only [min_le_right S.layer.a S.layer.b, hv, hs]
    have hMax := max_le (by linarith only [p.delta_ge] : 0 ≤ p.delta) hc
    calc
      _ ≤ x.X ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le hX₁.le (by
        change max 0 (p.delta + min S.layer.a S.layer.b - S.layer.b + v - 2 * s) + p.sigma / 4 ≤ 1
        linarith only [hMax, p.sigma_gap, p.delta_lt])
      _ = _ := Real.rpow_one _
  obtain ⟨m, hm, hDyadic⟩ := dyadic_cover x.X hX₁.le
  let levels := Finset.range (m + 1)
  have hxLogExp := (le_max_right XLevel _).trans hx
  have hxLog := (le_max_left XLog _).trans hxLogExp
  have hxExp := (le_max_right XLog _).trans hxLogExp
  have hLogSmall : x.log ≤ x.X ^ ζ := by simpa only [pow_one] using hLog x hxLog
  have hLogGe : 1 ≤ x.log := by
    unfold Scale.log
    simpa only [Real.log_exp] using Real.log_le_log (Real.exp_pos 1) (by linarith : Real.exp 1 ≤ 2 * x.X)
  have hLogX : Real.log x.X ≤ x.log := Real.log_le_log hX (by linarith)
  have hLevels : (levels.card : ℝ) ≤ Lconst * x.X ^ ζ := by
    have hm' := Real.log_le_log (show (0 : ℝ) < 2 ^ m by positivity) hm
    rw [Real.log_pow] at hm'
    have hM := (le_div_iff₀ hLogTwo).mpr (hm'.trans hLogX)
    rw [show (levels.card : ℝ) = (m : ℝ) + 1 by simp [levels]]
    calc
      _ ≤ x.log / Real.log 2 + x.log := add_le_add hM hLogGe
      _ = Lconst * x.log := by dsimp only [Lconst]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hLogSmall hLconst.le
  have hCover (t : ℝ) (ht : t ∈ Set.Icc (1 : ℝ) G) : ∃ k ∈ levels, (2 : ℝ) ^ k ≤ t ∧ t ≤ 2 * (2 : ℝ) ^ k := by
    obtain ⟨k, hk, hlo, hhi⟩ := hDyadic t ⟨ht.1, ht.2.trans hGX⟩
    exact ⟨k, hk, hlo, hhi.le⟩
  have hUpper (g : ℕ) (hg : g ∈ I) : J g ≤ T * (((S.divisibleIndices g).card : ℝ) * (g : ℝ)⁻¹) := by
    have hg₀ : 0 < g := (mem_Icc.mp hg).1
    have hB : 0 ≤ B g := by dsimp only [B, BilinearBox.collisionResidualBound]; positivity [b.one_le_M]
    let U := A * R * E * x.X ^ (-p.sigma / 4) * (((S.divisibleIndices g).card : ℝ) / (g : ℝ))
    have hU : 0 ≤ U := by dsimp only [U, E]; positivity
    have hJ := rankOneRows_le_sum_levels S b hg₀ (B g) G η hG levels hCover
    have hJ' : J g ≤ ∑ k ∈ levels, (S.rankOneRowsAtLevel b g (B g) G η ((2 : ℝ) ^ k) : ℝ) := by
      rw [← Nat.cast_sum]
      exact Nat.cast_le.mpr hJ
    have hOne (k : ℕ) : (S.rankOneRowsAtLevel b g (B g) G η ((2 : ℝ) ^ k) : ℝ) ≤ U :=
      hAtLevel x S b hg₀ (B g) G ((2 : ℝ) ^ k) γ ((le_max_left _ _).trans hx) hBlock hCard hFold hW
        hDeficit hWindow (one_le_pow₀ (by norm_num)) hB hG le_rfl le_rfl
    calc
      _ ≤ ∑ _k ∈ levels, U := hJ'.trans (sum_le_sum (fun k _ => hOne k))
      _ = (levels.card : ℝ) * U := by rw [sum_const, nsmul_eq_mul]
      _ ≤ (Lconst * x.X ^ ζ) * U := mul_le_mul_of_nonneg_right hLevels hU
      _ = _ := by
        dsimp only [U, T]
        rw [Real.rpow_add hX (-p.sigma / 4) ζ]
        ring
  have hHarmonic : (∑ g ∈ I, (g : ℝ)⁻¹) ≤ 2 * x.X ^ ζ := by
    have hG₁ : 1 ≤ p.gcdCutoff x := Real.one_le_rpow hX₁.le (by linarith only [p.delta_ge, p.sigma_pos])
    have hGx : p.gcdCutoff x ≤ x.X := by
      rw [← Real.rpow_one x.X, DualHeightParameters.gcdCutoff]
      exact Real.rpow_le_rpow_of_exponent_le hX₁.le (by linarith only [p.sigma_gap, p.sigma_pos])
    have hLogCut : Real.log (p.gcdCutoff x) ≤ x.log :=
      Real.log_le_log (zero_lt_one.trans_le hG₁) (hGx.trans (by linarith only [x.two_le]))
    calc
      _ = (harmonic ⌊p.gcdCutoff x⌋₊ : ℝ) := by
        simp only [I, harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast]
      _ ≤ 1 + Real.log (p.gcdCutoff x) := harmonic_floor_le_one_add_log _ hG₁
      _ ≤ _ := by linarith only [hLogCut, hLogSmall, Real.one_le_rpow hX₁.le hζ.le]
  let f (g : ℕ) := Real.sqrt ((S.divisibleIndices g).card : ℝ)
  let w (g : ℕ) := Real.sqrt ((g : ℝ)⁻¹)
  have hSqrt (g : ℕ) (hg : g ∈ I) : Real.sqrt (J g) ≤ Real.sqrt T * (f g * w g) := by
    dsimp only [f, w]
    rw [← Real.sqrt_mul (Nat.cast_nonneg _), ← Real.sqrt_mul hT]
    exact Real.sqrt_le_sqrt (hUpper g hg)
  have hCS := sum_mul_sq_le_sq_mul_sq I f w
  have hf (g : ℕ) : f g ^ 2 = ((S.divisibleIndices g).card : ℝ) := Real.sq_sqrt (Nat.cast_nonneg _)
  have hw (g : ℕ) : w g ^ 2 = (g : ℝ)⁻¹ := Real.sq_sqrt (inv_nonneg.mpr (Nat.cast_nonneg _))
  simp only [hf, hw] at hCS
  change (∑ g ∈ I, Real.sqrt (J g)) ≤ Real.sqrt C * R * H * x.X ^ (-(p.sigma / 16))
  apply (sq_le_sq₀ (sum_nonneg (fun _ _ => Real.sqrt_nonneg _)) (by positivity)).mp
  calc
    _ ≤ (∑ g ∈ I, Real.sqrt T * (f g * w g)) ^ 2 :=
      pow_le_pow_left₀ (sum_nonneg (fun _ _ => Real.sqrt_nonneg _)) (sum_le_sum hSqrt) _
    _ ≤ T * ((∑ g ∈ I, ((S.divisibleIndices g).card : ℝ)) * ∑ g ∈ I, (g : ℝ)⁻¹) := by
      rw [← mul_sum, mul_pow, Real.sq_sqrt hT]
      exact mul_le_mul_of_nonneg_left hCS hT
    _ ≤ T * ((D * R * x.X ^ ζ) * (2 * x.X ^ ζ)) := by
      apply mul_le_mul_of_nonneg_left _ hT
      exact mul_le_mul (hDiv x p S I) hHarmonic (sum_nonneg (fun g _ => inv_nonneg.mpr (Nat.cast_nonneg g)))
        (by positivity)
    _ = C * R ^ 2 * E * x.X ^ (-p.sigma / 4 + ζ + ζ + ζ) := by
      dsimp only [T, C]
      rw [Real.rpow_add hX (-p.sigma / 4 + ζ + ζ), Real.rpow_add hX (-p.sigma / 4 + ζ)]
      ring
    _ ≤ C * R ^ 2 * E * x.X ^ (-p.sigma / 8) := by
      apply mul_le_mul_of_nonneg_left _ (by dsimp only [E]; positivity)
      apply Real.rpow_le_rpow_of_exponent_le hX₁.le
      dsimp only [ζ]
      linarith only [p.sigma_pos]
    _ = _ := by
      simp only [mul_pow, Real.sq_sqrt hC.le, E]
      rw [← Real.rpow_mul_natCast hX.le]
      rw [show -(p.sigma / 16) * ((2 : ℕ) : ℝ) = -p.sigma / 8 by push_cast; ring]

end LeanGoldbach.DualHeightSamples
