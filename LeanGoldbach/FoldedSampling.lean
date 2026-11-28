/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Sampling

/-! Geometry and local error mass for centered folded samples. -/

noncomputable section

open Finset MeasureTheory
open scoped BigOperators ENNReal

namespace LeanGoldbach

/-- On a neighborhood of a sampled point, any reduced reference is small by
separation of rationals. The bound includes both coincident and distinct centers. -/
theorem reference_le_near_sample {x : Scale} {f : Circle → ℂ} {ref : ℕ → ℝ → ℂ}
    {η C : ℝ} (h : ArcBounds x f ref η C) (hC : 0 < C)
    {q v a b : ℕ} (hq : 0 < q) (hv : 0 < v) (hvX : (v : ℝ) ≤ 2 * x.X)
    (ha : a ∈ reducedNumerators q) (hb : b ∈ reducedNumerators v)
    {β γ τ w : ℝ} (hβ : |β| ≤ x.dirichletRadius q) (hγ : |γ| ≤ w) (hτ : |τ| ≤ 1)
    (hθ : arcPoint q a (β + γ) = arcPoint v b τ) :
    ‖ref v τ‖ ≤ C * x.X ^ (1 + η) *
      (1 / (q : ℝ) + (q : ℝ) / x.X + 1 / (x.D : ℝ) + (q : ℝ) * w) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hqR : 0 < (q : ℝ) := by exact_mod_cast hq
  have hvR : 0 < (v : ℝ) := by exact_mod_cast hv
  have hD : 0 < (x.D : ℝ) := by exact_mod_cast x.D_pos
  have hw : 0 ≤ w := (abs_nonneg γ).trans hγ
  have hden : 0 < (v : ℝ) * (1 + x.X * |τ|) := by positivity
  have hfac : 0 ≤ C * x.X ^ (1 + η) := by positivity
  refine (h.reference_le hv hvX hτ).trans ?_
  rw [div_eq_mul_one_div]
  apply mul_le_mul_of_nonneg_left _ hfac
  by_cases hsame : q = v ∧ a = b
  · have hdenq : (q : ℝ) ≤ (v : ℝ) * (1 + x.X * |τ|) := by
      rw [hsame.1]
      exact le_mul_of_one_le_right hvR.le (le_add_of_nonneg_right (by positivity))
    refine (one_div_le_one_div_of_le hqR hdenq).trans ?_
    have hnonneg : 0 ≤ (q : ℝ) / x.X ∧ 0 ≤ 1 / (x.D : ℝ) ∧ 0 ≤ (q : ℝ) * w :=
      ⟨by positivity, by positivity, by positivity⟩
    linarith only [hnonneg.1, hnonneg.2.1, hnonneg.2.2]
  · have hne : q ≠ v ∨ a ≠ b := by simpa only [not_and_or] using hsame
    have hgap := reducedCenters_gap hq hv ha hb hne
    have hdist : |τ - (β + γ)| ≤ |τ| + x.dirichletRadius q + w := by
      have h₁ : |τ - (β + γ)| ≤ |τ| + |β + γ| := by
        simpa only [sub_eq_add_neg, abs_neg] using abs_add_le τ (-(β + γ))
      linarith only [h₁, abs_add_le β γ, hβ, hγ]
    have hgap' : 1 / ((q : ℝ) * v) ≤ |τ| + x.dirichletRadius q + w :=
      hgap.trans ((norm_sub_le_abs_sub_of_add_eq hθ).trans hdist)
    have hscaled : 1 ≤ (q : ℝ) * v * |τ| + (v : ℝ) / x.D + (q : ℝ) * v * w := by
      have h := (div_le_iff₀ (mul_pos hqR hvR)).mp hgap'
      unfold Scale.dirichletRadius at h
      have heq : (|τ| + 1 / ((q : ℝ) * x.D) + w) * ((q : ℝ) * v) =
          (q : ℝ) * v * |τ| + (v : ℝ) / x.D + (q : ℝ) * v * w := by
        field_simp
      rwa [heq] at h
    apply (div_le_iff₀ hden).2
    refine hscaled.trans ?_
    have hone : (1 : ℝ) ≤ 1 + x.X * |τ| := le_add_of_nonneg_right (by positivity)
    have hlin : x.X * |τ| ≤ 1 + x.X * |τ| := by linarith
    have h₁ := mul_le_mul_of_nonneg_left hlin (show 0 ≤ (q : ℝ) / x.X * v by positivity)
    have h₂ := mul_le_mul_of_nonneg_left hone (show 0 ≤ (1 / (x.D : ℝ)) * v by positivity)
    have h₃ := mul_le_mul_of_nonneg_left hone (show 0 ≤ (q : ℝ) * w * v by positivity)
    have h₄ : (q : ℝ) / x.X * v * (x.X * |τ|) = (q : ℝ) * v * |τ| := by field_simp
    rw [h₄] at h₁
    rw [mul_one, show 1 / (x.D : ℝ) * v = (v : ℝ) / x.D by ring] at h₂
    rw [mul_one, show (q : ℝ) * w * v = (q : ℝ) * v * w by ring] at h₃
    let V := 1 + x.X * |τ|
    calc
      _ ≤ (q : ℝ) / x.X * v * V + (v : ℝ) / x.D * V + (q : ℝ) * v * w * V :=
        add_le_add (add_le_add h₁ h₂) h₃
      _ ≤ 1 / (q : ℝ) * v * V +
          ((q : ℝ) / x.X * v * V + (v : ℝ) / x.D * V + (q : ℝ) * v * w * V) :=
        le_add_of_nonneg_left (by dsimp [V]; positivity)
      _ = _ := by dsimp [V]; ring
/-- Bound the number of neighborhoods of sample points covering any one circle point. -/
theorem FareySamples.neighborhoodMultiplicity {x : Scale} {s : SamplingParameters}
    (samples : FareySamples x s) {w : ℝ} (hw : 0 ≤ w) (θ : Circle) :
    arcMultiplicity samples.denominators samples.point w θ ≤
      2 * ⌈4 * samples.blockScale ^ 2 * w + 4⌉₊ + 1 := by
  classical
  let Q := samples.blockScale
  let I := samples.denominators.filter (fun q => θ ∈ centeredArc (samples.point q) w)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hQ : 0 < Q := (Real.rpow_pos_of_pos hX _).trans_le samples.scale_ge
  have hdata (q : ↑I) : ∃ β : ℝ, |β| ≤ w + 1 / Q ^ 2 ∧
      θ = rationalPoint q.1 (samples.numerator q.1) + (β : Circle) := by
    obtain ⟨hq, γ, hγ, hθ⟩ := Finset.mem_filter.mp q.2
    obtain ⟨_, _, hlo, _, _, hb⟩ := samples.bounds q.1 hq
    have hdiv : x.dirichletRadius q.1 ≤ 1 / Q ^ 2 := by
      apply one_div_le_one_div_of_le (sq_pos_of_pos hQ)
      exact (sq Q).le.trans (mul_le_mul hlo samples.scale_le hQ.le (Nat.cast_nonneg _))
    refine ⟨samples.offset q.1 + γ, (abs_add_le _ _).trans ?_, ?_⟩
    · exact add_comm w _ ▸ add_le_add (hb.trans hdiv) hγ
    · rw [hθ, FareySamples.point, arcPoint, AddCircle.coe_add, add_assoc]
  choose β hβ hθ using hdata
  have hcard : I.attach.card ≤ 2 * ⌈4 * Q ^ 2 * w + 4⌉₊ + 1 := by
    apply card_le_of_separated_real _ (fun q => 4 * Q ^ 2 * β q)
    · intro q _
      have hQ' : 0 < 4 * Q ^ 2 := by positivity
      rw [abs_mul, abs_of_pos hQ']
      calc
        _ ≤ (4 * Q ^ 2) * (w + 1 / Q ^ 2) := mul_le_mul_of_nonneg_left (hβ q) hQ'.le
        _ = 4 * Q ^ 2 * w + 4 := by field_simp
        _ ≤ _ := Nat.le_ceil _
    · intro q _ q' _ hne
      obtain ⟨hq, _⟩ := Finset.mem_filter.mp q.2
      obtain ⟨hq', _⟩ := Finset.mem_filter.mp q'.2
      obtain ⟨hlo, _, _, hhi, ha, _⟩ := samples.bounds _ hq
      obtain ⟨hlo', _, _, hhi', ha', _⟩ := samples.bounds _ hq'
      have hqR : 0 < (q.1 : ℝ) := (Real.rpow_pos_of_pos hX _).trans hlo
      have hqR' : 0 < (q'.1 : ℝ) := (Real.rpow_pos_of_pos hX _).trans hlo'
      have hgap := reducedCenters_gap
        (show 0 < q'.1 by exact_mod_cast hqR')
        (show 0 < q.1 by exact_mod_cast hqR)
        ha' ha (Or.inl (fun h => hne (Subtype.ext h.symm)))
      have hqprod : (q'.1 : ℝ) * q.1 ≤ 4 * Q ^ 2 := by
        calc
          _ ≤ (2 * Q) * (2 * Q) := mul_le_mul hhi'.le hhi.le (Nat.cast_nonneg _) (by positivity)
          _ = _ := by ring
      have hsep := (one_div_le_one_div_of_le (by positivity : 0 < (q'.1 : ℝ) * q.1) hqprod).trans
        (hgap.trans (norm_sub_le_abs_sub_of_add_eq ((hθ q').symm.trans (hθ q))))
      rw [← mul_sub, abs_mul, abs_of_pos (show 0 < 4 * Q ^ 2 by positivity), mul_comm]
      exact (div_le_iff₀ (by positivity : 0 < 4 * Q ^ 2)).mp hsep
  simpa only [arcMultiplicity, I, Finset.card_attach, Q] using hcard

/-- Neighborhoods of separated samples have bounded overlap even when their
Dirichlet arcs have repeated denominators. -/
theorem arcMultiplicity_le_of_separated {ι : Type*} (indices : Finset ι)
    (θ : ι → Circle) (w sep : ℝ) (hsep : 0 < sep)
    (hSeparated : ∀ i ∈ indices, ∀ j ∈ indices, i ≠ j → sep ≤ ‖θ i - θ j‖)
    (α : Circle) : arcMultiplicity indices θ w α ≤ 2 * ⌈w / sep⌉₊ + 1 := by
  classical
  let I := indices.filter (fun i => α ∈ centeredArc (θ i) w)
  have hdata (i : ↑I) : ∃ β : ℝ, |β| ≤ w ∧ α = θ i + (β : Circle) :=
    (Finset.mem_filter.mp i.2).2
  choose β hβ hα using hdata
  have hcard : I.attach.card ≤ 2 * ⌈w / sep⌉₊ + 1 := by
    apply card_le_of_separated_real _ (fun i => β i / sep)
    · intro i _
      rw [abs_div, abs_of_pos hsep]
      exact (div_le_div_of_nonneg_right (hβ i) hsep.le).trans (Nat.le_ceil _)
    · intro i _ j _ hij
      have hgap := hSeparated i (Finset.mem_filter.mp i.2).1 j (Finset.mem_filter.mp j.2).1
        (fun h => hij (Subtype.ext h))
      have hbound := norm_sub_le_abs_sub_of_add_eq ((hα i).symm.trans (hα j))
      rw [abs_sub_comm] at hbound
      rw [← sub_div, abs_div, abs_of_pos hsep]
      exact (le_div_iff₀ hsep).mpr (by simpa only [one_mul] using hgap.trans hbound)
  simpa only [arcMultiplicity, I, Finset.card_attach] using hcard

/-- A point whose image under multiplication by (d) lies in the centered arc
belongs to one of the (d) lifted arcs of divided radius. -/
theorem mem_centeredFold_lift {d : ℕ} (hd : 0 < d) (θ : Circle)
    {Δ : ℝ} (hθ : ‖d • θ‖ ≤ (d : ℝ) * Δ) :
    ∃ a ∈ range d, θ ∈ centeredArc (rationalPoint d a) Δ := by
  let t := circleRepresentative θ
  let u := circleRepresentative (d • θ)
  have hzero : (((d : ℝ) * t - u : ℝ) : Circle) = 0 := by
    rw [AddCircle.coe_sub, ← nsmul_eq_mul, AddCircle.coe_nsmul]
    simp [t, u]
  obtain ⟨m, hm⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp hzero
  have hmul : (d : ℝ) * t - u = (m : ℝ) := by simpa [zsmul_eq_mul] using hm.symm
  let k := m / (d : ℤ)
  let a := (m % (d : ℤ)).toNat
  have hdZ : 0 < (d : ℤ) := by exact_mod_cast hd
  have hdR : 0 < (d : ℝ) := by exact_mod_cast hd
  have haZ : (a : ℤ) = m % (d : ℤ) := Int.toNat_of_nonneg (Int.emod_nonneg _ hdZ.ne')
  have ha : a < d := by exact_mod_cast (haZ ▸ Int.emod_lt_of_pos m hdZ : (a : ℤ) < d)
  have hmZ : (a : ℤ) + (d : ℤ) * k = m := by rw [haZ]; exact Int.emod_add_mul_ediv m d
  have hmR : (a : ℝ) + (d : ℝ) * (k : ℝ) = (m : ℝ) := by exact_mod_cast hmZ
  have ht : t = (a : ℝ) / d + u / d + k := by
    field_simp
    linarith only [hmul, hmR]
  have hk : ((k : ℝ) : Circle) = 0 := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr
    ⟨k, by simp [zsmul_eq_mul]⟩
  refine ⟨a, Finset.mem_range.mpr ha, u / d, ?_, ?_⟩
  · rw [abs_div, abs_of_pos hdR]
    apply (div_le_iff₀ hdR).mpr
    simpa only [u, abs_circleRepresentative, mul_comm Δ] using hθ
  · calc
      θ = (t : Circle) := (coe_circleRepresentative _).symm
      _ = rationalPoint d a + ((u / d : ℝ) : Circle) := by
        rw [ht, AddCircle.coe_add, AddCircle.coe_add, hk, add_zero, rationalPoint]
/-- Lift a small folded displacement to a neighborhood of some fraction with denominator d. -/
theorem foldedNeighborhood_mem_lift {d : ℕ} (hd : 0 < d)
    {r w : ℝ} {α θ : Circle} (hα : ‖d • α‖ ≤ r) (hθ : θ ∈ centeredArc α w) :
    ∃ a ∈ range d, θ ∈ centeredArc (rationalPoint d a) (r / d + w) := by
  obtain ⟨γ, hγ, rfl⟩ := hθ
  apply mem_centeredFold_lift hd
  have hdR : 0 < (d : ℝ) := by exact_mod_cast hd
  rw [nsmul_add]
  calc
    _ ≤ ‖d • α‖ + ‖d • (γ : Circle)‖ := norm_add_le _ _
    _ ≤ r + (d : ℝ) * w := add_le_add hα
      (norm_nsmul_le.trans (mul_le_mul_of_nonneg_left ((circle_norm_coe_le_abs _).trans hγ) hdR.le))
    _ = _ := by field_simp
/-- Locate a neighborhood of a folded sample in a lifted arc around a fraction with denominator d. -/
theorem FareySamples.foldedNeighborhood_mem_lift {x : Scale} {s : SamplingParameters}
    (samples : FareySamples x s) {d q : ℕ} (hd : 0 < d)
    {r w : ℝ} (hq : ‖d • samples.point q‖ ≤ r) {θ : Circle}
    (hθ : θ ∈ centeredArc (samples.point q) w) :
    ∃ a ∈ range d, θ ∈ centeredArc (rationalPoint d a) (r / d + w) :=
  LeanGoldbach.foldedNeighborhood_mem_lift hd hq hθ

/-- The reduced fraction representing any numerator of the folding modulus. -/
theorem reduced_rationalPoint_of_mem_range {d a : ℕ} (hd : 0 < d) (ha : a ∈ range d) :
    0 < d / d.gcd a ∧ d / d.gcd a ≤ d ∧ a / d.gcd a ∈ reducedNumerators (d / d.gcd a) ∧
      rationalPoint d a = rationalPoint (d / d.gcd a) (a / d.gcd a) := by
  let g := d.gcd a
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ hd
  have hgR : 0 < (g : ℝ) := by exact_mod_cast hg
  have hdg : (d / g) * g = d := Nat.div_mul_cancel (Nat.gcd_dvd_left d a)
  have hag : (a / g) * g = a := Nat.div_mul_cancel (Nat.gcd_dvd_right d a)
  have hv : 0 < d / g := Nat.div_pos (Nat.le_of_dvd hd (Nat.gcd_dvd_left d a)) hg
  have hlt := Finset.mem_range.mp ha
  refine ⟨hv, Nat.div_le_self _ _, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr ?_, ?_⟩, ?_⟩
  · exact Nat.lt_of_mul_lt_mul_right (by rwa [hag, hdg])
  · exact (Nat.coprime_div_gcd_div_gcd hg).symm
  · change rationalPoint d a = rationalPoint (d / g) (a / g)
    unfold rationalPoint
    congr 1
    have hdR : ((d / g : ℕ) : ℝ) * (g : ℝ) = d := by exact_mod_cast hdg
    have haR : ((a / g : ℕ) : ℝ) * (g : ℝ) = a := by exact_mod_cast hag
    rw [← haR, ← hdR, mul_div_mul_right _ _ hgR.ne']

/-- References are uniformly power-smaller than the sample height on the
neighborhoods used for reproduction. -/
theorem reference_le_near_sample_rpow {x : Scale} {s : SamplingParameters} (samples : FareySamples x s) (hδ : s.delta ≤ 1 / 8)
    {f : Circle → ℂ} {ref : ℕ → ℝ → ℂ} {η C : ℝ} (h : ArcBounds x f ref η C) (hC : 0 < C)
    {q v b : ℕ} (hq : q ∈ samples.denominators) (hv : 0 < v) (hvX : (v : ℝ) ≤ 2 * x.X)
    (hb : b ∈ reducedNumerators v) {γ τ κ : ℝ} (hκ : κ ≤ 1 / 8)
    (hγ : |γ| ≤ x.X ^ (-1 + κ)) (hτ : |τ| ≤ 1)
    (hθ : arcPoint q (samples.numerator q) (samples.offset q + γ) = arcPoint v b τ) :
    ‖ref v τ‖ ≤ 5 * C * x.X ^ (5 / 8 + η) := by
  obtain ⟨hlo, hhi, _, _, ha, hβ⟩ := samples.bounds q hq
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hqR : 0 < (q : ℝ) := (Real.rpow_pos_of_pos hX _).trans hlo
  have hq₀ : 0 < q := by exact_mod_cast hqR
  have hvR : 0 < (v : ℝ) := by exact_mod_cast hv
  have hD : 0 < (x.D : ℝ) := by exact_mod_cast x.D_pos
  have hx2 : x.X ^ (3 / 8 : ℝ) ≤ q := by
    refine (Real.rpow_le_rpow_of_exponent_le hX₁ ?_).trans hlo.le
    dsimp [HeightLayer.denominatorSaving]
    linarith [samples.layer.a_nonneg]
  have hqSqrt : (q : ℝ) ≤ x.X ^ (1 / 2 : ℝ) := by
    rw [← Real.sqrt_eq_rpow]
    exact (Nat.cast_le.mpr hhi).trans x.D_le_sqrt
  have hhalf : x.X ^ (-1 / 2 : ℝ) ≤ x.X ^ (-3 / 8 : ℝ) :=
    Real.rpow_le_rpow_of_exponent_le hX₁ (by norm_num)
  have h₁ : 1 / (q : ℝ) ≤ x.X ^ (-3 / 8 : ℝ) := by
    rw [show (-3 / 8 : ℝ) = -(3 / 8 : ℝ) by ring, Real.rpow_neg hX.le, ← one_div]
    exact one_div_le_one_div_of_le (Real.rpow_pos_of_pos hX _) hx2
  have h₂ : (q : ℝ) / x.X ≤ x.X ^ (-3 / 8 : ℝ) := by
    calc
      _ ≤ x.X ^ (1 / 2 : ℝ) / x.X := div_le_div_of_nonneg_right hqSqrt hX.le
      _ = x.X ^ (-1 / 2 : ℝ) := by
        rw [← Real.rpow_sub_one hX.ne']
        congr 1
        ring
      _ ≤ _ := hhalf
  have h₃ : 1 / (x.D : ℝ) ≤ 2 * x.X ^ (-3 / 8 : ℝ) := by
    have hM := x.sqrt_le_two_mul_D
    rw [Real.sqrt_eq_rpow] at hM
    calc
      _ ≤ 2 / x.X ^ (1 / 2 : ℝ) := by
        rw [div_le_div_iff₀ hD (Real.rpow_pos_of_pos hX _), one_mul]
        exact hM
      _ = 2 * x.X ^ (-1 / 2 : ℝ) := by
        rw [show (-1 / 2 : ℝ) = -(1 / 2 : ℝ) by ring, Real.rpow_neg hX.le, div_eq_mul_inv]
      _ ≤ _ := by gcongr
  have h₄ : (q : ℝ) * x.X ^ (-1 + κ) ≤ x.X ^ (-3 / 8 : ℝ) := by
    calc
      _ ≤ x.X ^ (1 / 2 : ℝ) * x.X ^ (-1 + κ) :=
        mul_le_mul_of_nonneg_right hqSqrt (Real.rpow_nonneg hX.le _)
      _ = x.X ^ (1 / 2 + (-1 + κ)) := (Real.rpow_add hX _ _).symm
      _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith)
  calc
    _ ≤ C * x.X ^ (1 + η) *
        (1 / (q : ℝ) + (q : ℝ) / x.X + 1 / (x.D : ℝ) + (q : ℝ) * x.X ^ (-1 + κ)) :=
      reference_le_near_sample h hC hq₀ hv hvX ha hb hβ hγ hτ hθ
    _ ≤ C * x.X ^ (1 + η) * (5 * x.X ^ (-3 / 8 : ℝ)) :=
      mul_le_mul_of_nonneg_left (by linarith only [h₁, h₂, h₃, h₄]) (by positivity)
    _ = _ := by
      rw [show 5 / 8 + η = (1 + η) + (-3 / 8) by ring, Real.rpow_add hX (1 + η) (-3 / 8)]
      ring

/-- A minor-arc sample makes every reduced reference on its widened
neighborhood small, independently of the sample's Dirichlet denominator. -/
theorem reference_le_near_minorArc {x : Scale} {f : Circle → ℂ} {ref : ℕ → ℝ → ℂ}
    {η C κ : ℝ} (h : ArcBounds x f ref η C) (hC : 0 < C) (hκ : 0 ≤ κ)
    {θ α : Circle} (hMinor : θ ∈ x.minorArcs)
    (hNear : α ∈ centeredArc θ (x.X ^ (-1 + κ)))
    {v b : ℕ} (hv : 0 < v) (hvX : (v : ℝ) ≤ 2 * x.X) (hb : b ∈ reducedNumerators v)
    {τ : ℝ} (hτ : |τ| ≤ 1) (hα : α = arcPoint v b τ) :
    ‖ref v τ‖ ≤ 4 * C * x.X ^ (2 / 3 + κ + η) := by
  let T := x.X ^ κ
  let S := (v : ℝ) * (1 + x.X * |τ|)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hT : 1 ≤ T := Real.one_le_rpow (by linarith [x.two_le]) hκ
  have hTpos : 0 < T := zero_lt_one.trans_le hT
  have hvR : 0 < (v : ℝ) := by exact_mod_cast hv
  have hS : 0 < S := by dsimp [S]; positivity
  have hvS : (v : ℝ) ≤ S := by
    dsimp [S]
    exact le_mul_of_one_le_right hvR.le (le_add_of_nonneg_right (by positivity))
  have hw : x.X ^ (-1 + κ) = T / x.X := by
    dsimp [T]
    rw [← Real.rpow_sub_one hX.ne']
    congr 1
    ring
  have hQ : (x.Q0 : ℝ) ≤ 2 * T * S := by
    by_cases hLarge : (x.Q0 : ℝ) ≤ 2 * T * v
    · exact hLarge.trans (mul_le_mul_of_nonneg_left hvS (by positivity))
    have hvQ : v ≤ x.Q0 := by
      have hle : (v : ℝ) ≤ 2 * T * v := le_mul_of_one_le_left hvR.le (by linarith only [hT])
      exact_mod_cast (hle.trans (lt_of_not_ge hLarge).le)
    have hOutside : x.majorRadius v < ‖θ - rationalPoint v b‖ := by
      apply lt_of_not_ge
      intro hle
      apply hMinor
      refine ⟨v, Finset.mem_Icc.mpr ⟨hv, hvQ⟩, b, hb, ?_⟩
      rw [centeredArc_eq_closedBall, Metric.mem_closedBall, dist_eq_norm]
      exact hle
    have hNear' : ‖θ - α‖ ≤ T / x.X := by
      rw [centeredArc_eq_closedBall, Metric.mem_closedBall, dist_eq_norm, hw] at hNear
      simpa only [norm_sub_rev θ α] using hNear
    have hOffset : ‖α - rationalPoint v b‖ ≤ |τ| := by
      rw [hα, arcPoint, add_sub_cancel_left]
      exact circle_norm_coe_le_abs _
    have hDist : ‖θ - rationalPoint v b‖ ≤ |τ| + T / x.X := by
      rw [add_comm]
      exact (norm_sub_le_norm_sub_add_norm_sub θ α (rationalPoint v b)).trans
        (add_le_add hNear' hOffset)
    have hscaled := (div_le_iff₀ (mul_pos hvR hX)).mp (hOutside.le.trans hDist)
    have heq : (|τ| + T / x.X) * ((v : ℝ) * x.X) = (v : ℝ) * x.X * |τ| + T * v := by
      field_simp
    rw [heq] at hscaled
    have hsmall : (x.Q0 : ℝ) ≤ 2 * ((v : ℝ) * x.X * |τ|) := by
      linarith only [hscaled, lt_of_not_ge hLarge]
    have hden : (v : ℝ) * x.X * |τ| ≤ S := by dsimp [S]; nlinarith only [hvR]
    have hTwo : 2 * S ≤ 2 * T * S := by nlinarith only [mul_le_mul_of_nonneg_right hT hS.le]
    exact hsmall.trans ((mul_le_mul_of_nonneg_left hden (by norm_num)).trans hTwo)
  have hDen : x.X ^ (1 / 3 - κ) ≤ 4 * S := by
    rw [Real.rpow_sub hX]
    apply (div_le_iff₀ hTpos).mpr
    exact x.cubeRoot_le_two_mul_Q0.trans ((mul_le_mul_of_nonneg_left hQ (by norm_num)).trans_eq (by ring))
  calc
    _ ≤ C * x.X ^ (1 + η) / S := h.reference_le hv hvX hτ
    _ ≤ C * x.X ^ (1 + η) * (4 / x.X ^ (1 / 3 - κ)) := by
      rw [div_eq_mul_one_div]
      exact mul_le_mul_of_nonneg_left
        ((div_le_div_iff₀ hS (Real.rpow_pos_of_pos hX _)).mpr (by simpa using hDen)) (by positivity)
    _ = 4 * C * (x.X ^ (1 + η) * x.X ^ (-(1 / 3 - κ))) := by
      rw [div_eq_mul_inv, ← Real.rpow_neg hX.le]
      ring
    _ = _ := by
      rw [← Real.rpow_add hX]
      congr 2
      ring
/-- Short real offsets are already the centred representatives of their images in the circle. -/
private theorem circleRepresentative_coe_short {β : ℝ} (hβ : |β| < 1 / 2) :
    circleRepresentative (β : Circle) = β := by
  have hI : β ∈ Set.Ioc (-(1 / 2 : ℝ)) (-(1 / 2) + 1) := by
    obtain ⟨hl, hu⟩ := abs_lt.mp hβ
    exact ⟨hl, hu.le.trans_eq (by norm_num)⟩
  exact congrArg Subtype.val (AddCircle.equivIoc_coe_eq hI)
/-- Squared error on one lifted arc, using its reduced denominator and centred real offset. -/
private def foldedLiftIntegrand (f : Circle → ℂ) (ref : ℕ → ℝ → ℂ)
    (d a : ℕ) (θ : Circle) : ℝ :=
  ‖f θ - ref (d / d.gcd a) (circleRepresentative (θ - rationalPoint d a))‖ ^ 2
/-- Sum the localized squared errors over all lifts with the given denominator. -/
def foldedErrorDensity (f : Circle → ℂ) (ref : ℕ → ℝ → ℂ)
    (d : ℕ) (Δ : ℝ) (θ : Circle) : ℝ :=
  ∑ a ∈ range d, (centeredArc (rationalPoint d a) Δ).indicator (foldedLiftIntegrand f ref d a) θ
/-- The localized folded error density is pointwise nonnegative. -/
theorem foldedErrorDensity_nonneg (f : Circle → ℂ) (ref : ℕ → ℝ → ℂ)
    (d : ℕ) (Δ : ℝ) (θ : Circle) : 0 ≤ foldedErrorDensity f ref d Δ θ :=
  Finset.sum_nonneg fun _ _ => Set.indicator_nonneg (fun _ _ => sq_nonneg _) _
/-- On a lifted arc there is a reduced fraction whose squared reference error is bounded by the folded density. -/
theorem foldedErrorDensity_of_mem_lift {f : Circle → ℂ} {ref : ℕ → ℝ → ℂ}
    {d : ℕ} (hd : 0 < d) {a : ℕ} (ha : a ∈ range d) {Δ : ℝ}
    (hΔ : Δ < 1 / 2) {θ : Circle} (hθ : θ ∈ centeredArc (rationalPoint d a) Δ) :
    ∃ (v b : ℕ) (β : ℝ), 0 < v ∧ v ≤ d ∧ b ∈ reducedNumerators v ∧
      |β| ≤ Δ ∧ θ = arcPoint v b β ∧
      ‖f θ - ref v β‖ ^ 2 ≤ foldedErrorDensity f ref d Δ θ := by
  obtain ⟨hv, hvd, hb, hcenter⟩ := reduced_rationalPoint_of_mem_range hd ha
  obtain ⟨β, hβ, heq⟩ := hθ
  have hrep : circleRepresentative (θ - rationalPoint d a) = β := by
    rw [heq, add_sub_cancel_left]
    exact circleRepresentative_coe_short (hβ.trans_lt hΔ)
  refine ⟨d / d.gcd a, a / d.gcd a, β, hv, hvd, hb, hβ, ?_, ?_⟩
  · rw [heq, hcenter, arcPoint]
  · have h := Finset.single_le_sum
      (f := fun a => (centeredArc (rationalPoint d a) Δ).indicator (foldedLiftIntegrand f ref d a) θ)
      (fun a _ => Set.indicator_nonneg (fun _ _ => sq_nonneg _) _) ha
    rwa [Set.indicator_of_mem (show θ ∈ centeredArc (rationalPoint d a) Δ from ⟨β, hβ, heq⟩),
      foldedLiftIntegrand, hrep] at h
/-- The folded error density is integrable with mass controlled by the denominator and lift radius. -/
theorem foldedErrorDensity_integral (η C : ℝ) (hη : 0 < η) (hC : 0 < C) :
    ∃ A : ℝ, 0 < A ∧ ∀ (x : Scale) (f : Circle → ℂ) (ref : ℕ → ℝ → ℂ),
      Measurable f → (∀ q, Measurable (ref q)) → ArcBounds x f ref (η / 2) C →
      ∀ (d : ℕ) (Δ : ℝ), 1 ≤ d → (d : ℝ) ≤ x.X → 1 / x.X ≤ Δ → Δ < 1 / 2 →
      Integrable (foldedErrorDensity f ref d Δ) circleMeasure ∧
      (∫ θ, foldedErrorDensity f ref d Δ θ ∂circleMeasure) ≤ A * x.X ^ (1 + η) * d * Δ := by
  classical
  obtain ⟨A, hA, hmean⟩ := allNumerators_shortMeanSquare η C hη hC
  refine ⟨A, hA, ?_⟩
  intro x f ref hf href h d Δ hd hdX hlo hhi
  have hX : 0 < x.X := by linarith [x.two_le]
  let E (a : ℕ) := centeredArc (rationalPoint d a) Δ
  let g (a : ℕ) := foldedLiftIntegrand f ref d a
  have hE (a : ℕ) : MeasurableSet (E a) := by
    simp only [E, centeredArc_eq_closedBall]
    exact Metric.isClosed_closedBall.measurableSet
  have hg (a : ℕ) : Measurable (g a) := by
    unfold g foldedLiftIntegrand
    exact (hf.sub ((href _).comp (measurable_circleRepresentative.comp
      (measurable_id.sub measurable_const)))).norm.pow_const 2
  have hident (a : ℕ) (ha : a ∈ range d) (β : ℝ) (hβ : |β| ≤ Δ) :
      g a (rationalPoint d a + (β : Circle)) =
        ‖arcError f ref (d / d.gcd a) (a / d.gcd a) β‖ ^ 2 := by
    obtain ⟨_, _, _, hr⟩ := reduced_rationalPoint_of_mem_range hd ha
    unfold g foldedLiftIntegrand arcError arcPoint
    rw [add_sub_cancel_left, circleRepresentative_coe_short (hβ.trans_lt hhi)]
    rw [hr]
  have hpoint (a : ℕ) (ha : a ∈ range d) (θ : Circle) (hθ : θ ∈ E a) :
      g a θ ≤ C * x.X ^ (1 + η / 2) * d * (1 + x.X * Δ) := by
    obtain ⟨hv, hvd, hb, _⟩ := reduced_rationalPoint_of_mem_range hd ha
    obtain ⟨β, hβ, heq⟩ := hθ
    have hQ : ((d / d.gcd a : ℕ) : ℝ) ≤ d := by exact_mod_cast hvd
    have hQX : ((d / d.gcd a : ℕ) : ℝ) ≤ 2 * x.X := hQ.trans (by linarith)
    have hband : 1 ≤ 1 + x.X * |β| := le_add_of_nonneg_right (by positivity)
    rw [heq, hident a ha β hβ]
    refine ((h _ _ hv hQX hband).2.1 _ hb β ⟨hβ.trans (by linarith), le_rfl, by linarith⟩).trans ?_
    gcongr
  have hI (a : ℕ) (ha : a ∈ range d) : Integrable ((E a).indicator (g a)) circleMeasure := by
    apply IntegrableOn.integrable_indicator _ (hE a)
    refine (integrableOn_const (C := C * x.X ^ (1 + η / 2) * d * (1 + x.X * Δ))
      (measure_ne_top _ _)).mono' (hg a).aestronglyMeasurable ?_
    refine (ae_restrict_mem (hE a)).mono (fun θ hθ => ?_)
    rw [Real.norm_of_nonneg (show 0 ≤ g a θ from sq_nonneg _)]
    exact hpoint a ha θ hθ
  have hIntegral (a : ℕ) (ha : a ∈ range d) :
      (∫ θ, (E a).indicator (g a) θ ∂circleMeasure) =
        ∫ β in Set.Icc (-Δ) Δ, ‖arcError f ref (d / d.gcd a) (a / d.gcd a) β‖ ^ 2 := by
    rw [integral_indicator (hE a)]
    have heq := setIntegral_centeredArc_inter (rationalPoint d a) Δ hhi
      (S := Set.univ) MeasurableSet.univ (g a)
    simp only [Set.inter_univ, Set.mem_univ, and_true, abs_le] at heq
    rw [show E a = centeredArc (rationalPoint d a) Δ from rfl, heq]
    apply integral_congr_ae
    exact (ae_restrict_mem measurableSet_Icc).mono fun β hβ => hident a ha β (abs_le.mpr hβ)
  change Integrable (fun θ => ∑ a ∈ range d, (E a).indicator (g a) θ) circleMeasure ∧ _
  refine ⟨integrable_finsetSum _ hI, ?_⟩
  unfold foldedErrorDensity
  rw [integral_finsetSum _ hI]
  exact (Finset.sum_congr rfl hIntegral).le.trans
    (hmean x f ref hf href h d Δ hd hdX hlo (hhi.le.trans (by norm_num)))
/-- Integrating a constant over a short centred arc gives twice its radius times that constant. -/
private theorem setIntegral_const_centeredArc (θ : Circle) {w : ℝ}
    (hw : 0 ≤ w) (hw' : w < 1 / 2) (A : ℝ) :
    (∫ _ in centeredArc θ w, A ∂circleMeasure) = (2 * w) * A := by
  have h := setIntegral_centeredArc_inter θ w hw' (S := Set.univ) MeasurableSet.univ
    (fun _ => A)
  simp only [Set.inter_univ, Set.mem_univ, and_true, abs_le] at h
  rw [h, setIntegral_const, smul_eq_mul, Measure.real]
  change (volume (Set.Icc (-w) w)).toReal * A = _
  rw [Real.volume_Icc, ENNReal.toReal_ofReal (by linarith)]
  ring
/-- The trigonometric polynomial used in the folded sample estimate is continuous. -/
private theorem continuous_foldedTrigPolynomial (H : ℕ) (c : ℤ → ℂ) :
    Continuous (trigPolynomial H c) :=
  continuous_finsetSum _ (fun n _ => continuous_const.mul (fourier n).continuous)
/-- The reproducing kernel used at folded samples is continuous. -/
private theorem continuous_foldedReproducingKernel (H : ℕ) :
    Continuous (reproducingKernel H) :=
  continuous_finsetSum _ (fun n _ => continuous_const.mul (fourier n).continuous)

/-- Reproduction and Young's inequality charge a large sampled modulus to
the local squared-error mass. The kernel bound may be used uniformly on the
neighborhood, so its width is explicit in the estimate. -/
theorem foldedLocalErrorMass {N : ℕ} (hN : 1 ≤ N) (c : ℤ → ℂ) (θ : Circle)
    {w H R M K L : ℝ} (hw : 0 < w) (hw' : w < 1 / 2)
    (hH : 0 < H) (hK : 0 < K) (hM : 0 ≤ M) (hL : 0 ≤ L)
    (hlarge : H / 3 ≤ ‖trigPolynomial N c θ‖)
    (hpoly : ∀ v : Circle, ‖trigPolynomial N c v‖ ≤ M)
    (hker : ∀ v : Circle, ‖reproducingKernel N v‖ ≤ K)
    (hfar : ∀ v : Circle, w < ‖v‖ → ‖reproducingKernel N v‖ ≤ L)
    (href : (2 * w) * K * R ≤ H / 12) (htail : M * L ≤ H / 12)
    {G : Circle → ℝ} (hG : Integrable G circleMeasure)
    (hloc : ∀ v ∈ centeredArc θ w, ∃ u : ℝ, ‖trigPolynomial N c v‖ ≤ R + u ∧ u ^ 2 ≤ G v) :
    H ^ 2 ≤ 72 * K ^ 2 * w * ∫ v in centeredArc θ w, G v ∂circleMeasure := by
  let p := trigPolynomial N c
  let k := reproducingKernel N
  let W := centeredArc θ w
  let I := ∫ v in W, G v ∂circleMeasure
  let t := H / (12 * K * w)
  have ht : 0 < t := by dsimp [t]; positivity
  have hW : MeasurableSet W := by
    rw [show W = Metric.closedBall θ w from centeredArc_eq_closedBall θ w]
    exact Metric.isClosed_closedBall.measurableSet
  let F (v : Circle) := p v * k (θ - v)
  have hF : Continuous F := (continuous_foldedTrigPolynomial _ _).mul
    ((continuous_foldedReproducingKernel _).comp (continuous_const.sub continuous_id))
  have hFI : Integrable F circleMeasure :=
    hF.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace F)
  have hReprod : (∫ v, F v ∂circleMeasure) = p θ := by
    have hVolume : (volume : Measure Circle) = circleMeasure := by
      rw [AddCircle.volume_eq_smul_haarAddCircle]
      simp [circleMeasure]
    have h := integral_sub_left_eq_self (fun v : Circle => p (θ - v) * k v) volume θ
    simp only [sub_sub_cancel] at h
    rw [hVolume] at h
    exact h.trans (reproducingKernel_reproduces N hN c θ)
  let bound (v : Circle) := K * (R + t / 2 + G v / (2 * t))
  have hBound (v : Circle) (hv : v ∈ W) : ‖F v‖ ≤ bound v := by
    obtain ⟨u, hu, huG⟩ := hloc v hv
    have hY : u ≤ t / 2 + G v / (2 * t) := by
      have haux : u - t / 2 ≤ G v / (2 * t) := (le_div_iff₀ (by positivity)).mpr
        (by nlinarith only [sq_nonneg (u - t), huG])
      linarith only [haux]
    change ‖p v * k (θ - v)‖ ≤ _
    rw [norm_mul]
    calc
      _ ≤ ‖p v‖ * K := mul_le_mul_of_nonneg_left (hker _) (norm_nonneg _)
      _ ≤ _ := by
        rw [mul_comm, show bound v = K * (R + t / 2 + G v / (2 * t)) from rfl]
        exact mul_le_mul_of_nonneg_left (by linarith only [hu, hY]) hK.le
  have hBoundInt : Integrable bound circleMeasure := by
    change Integrable (fun v => K * ((R + t / 2) + G v / (2 * t))) circleMeasure
    exact ((integrable_const _).add (hG.div_const _)).const_mul _
  have hInt : (∫ v in W, ‖F v‖ ∂circleMeasure) ≤
      K * ((2 * w) * R + w * t + I / (2 * t)) := by
    refine (setIntegral_mono_on hFI.norm.integrableOn hBoundInt.integrableOn hW hBound).trans_eq ?_
    change (∫ v in W, K * ((R + t / 2) + G v / (2 * t)) ∂circleMeasure) = _
    rw [integral_const_mul, integral_add (integrable_const _)
      ((hG.div_const _).integrableOn), integral_div,
      setIntegral_const_centeredArc θ hw.le hw']
    rw [show (∫ v in W, G v ∂circleMeasure) = I from rfl]
    ring
  have hFar (v : Circle) (hv : v ∈ Wᶜ) : ‖F v‖ ≤ M * L := by
    have hv' : w < ‖v - θ‖ := by
      have hvw : v ∉ centeredArc θ w := hv
      rw [centeredArc_eq_closedBall, Metric.mem_closedBall, dist_eq_norm] at hvw
      exact lt_of_not_ge hvw
    have hne : ‖θ - v‖ = ‖v - θ‖ := norm_sub_rev _ _
    change ‖p v * k (θ - v)‖ ≤ _
    rw [norm_mul]
    exact mul_le_mul (hpoly _) (hfar _ (hne ▸ hv')) (norm_nonneg _) hM
  have hFarInt : (∫ v in Wᶜ, ‖F v‖ ∂circleMeasure) ≤ M * L := by
    refine (setIntegral_mono_on hFI.norm.integrableOn (integrable_const _).integrableOn
      hW.compl hFar).trans ?_
    rw [setIntegral_const, smul_eq_mul]
    apply mul_le_of_le_one_left (mul_nonneg hM hL)
    unfold Measure.real
    have hmeas : circleMeasure Wᶜ ≤ 1 := by
      simpa only [measure_univ] using
        (measure_mono (μ := circleMeasure) (Set.subset_univ Wᶜ))
    simpa only [ENNReal.toReal_one] using ENNReal.toReal_mono (by simp : (1 : ℝ≥0∞) ≠ ⊤) hmeas
  have hTotal : H / 3 ≤ K * ((2 * w) * R + w * t + I / (2 * t)) + M * L := by
    refine hlarge.trans ?_
    change ‖p θ‖ ≤ _
    rw [← hReprod]
    refine (norm_integral_le_integral_norm F).trans ?_
    rw [← integral_add_compl hW hFI.norm]
    exact add_le_add hInt hFarInt
  have htval : K * w * t = H / 12 := by dsimp [t]; field_simp
  have hcharged : H / 12 ≤ K * (I / (2 * t)) := by
    rw [mul_add, mul_add] at hTotal
    nlinarith only [hTotal, href, htail, htval]
  have hscaled : (H / 12) * (2 * t) ≤ K * I := by
    rw [← mul_div_assoc] at hcharged
    exact (le_div_iff₀ (by positivity)).mp hcharged
  have hFinal : H ^ 2 / (72 * K * w) ≤ K * I := by
    refine (le_of_eq ?_).trans hscaled
    dsimp [t]
    ring
  have hFinal' := (div_le_iff₀ (by positivity : 0 < 72 * K * w)).mp hFinal
  exact hFinal'.trans_eq (by dsimp [I, W]; ring)

/-- The common degree cutoff for the two signals used in folded sampling. -/
def ArcSignal.HasSamplingTruncation (f : ArcSignal) : Prop :=
  ∃ B : ℝ, 0 < B ∧ ∀ x : Scale, ∃ c : ℤ → ℂ, ∀ θ : Circle,
    ‖f.value x θ - trigPolynomial x.H0 c θ‖ ≤ B / x.X
/-- Write a trigonometric polynomial with only positive frequencies as a natural-index sum. -/
theorem trigPolynomial_positiveSum (H : ℕ) (c : ℕ → ℂ) (θ : Circle) :
    trigPolynomial H (fun n : ℤ => if 0 < n then c n.toNat else 0) θ =
      ∑ n ∈ Icc 1 H, c n * frequency n θ := by
  classical
  let emb : ℕ ↪ ℤ := ⟨Int.ofNat, Int.ofNat_injective⟩
  have hs : ((Icc (-(H : ℤ)) (H : ℤ)).filter (fun n => 0 < n)) = (Icc 1 H).map emb := by
    ext n
    constructor
    · intro hn
      obtain ⟨hnI, hn₀⟩ := Finset.mem_filter.mp hn
      have hco := Int.toNat_of_nonneg hn₀.le
      apply Finset.mem_map.mpr
      refine ⟨n.toNat, Finset.mem_Icc.mpr ⟨?_, ?_⟩, hco⟩
      · omega
      · have hh := (Finset.mem_Icc.mp hnI).2
        omega
    · intro hn
      obtain ⟨j, hj, rfl⟩ := Finset.mem_map.mp hn
      obtain ⟨hj₁, hj₂⟩ := Finset.mem_Icc.mp hj
      apply Finset.mem_filter.mpr
      change ((j : ℤ) ∈ Icc (-(H : ℤ)) (H : ℤ)) ∧ 0 < (j : ℤ)
      exact ⟨Finset.mem_Icc.mpr ⟨by omega, by omega⟩, by omega⟩
  unfold trigPolynomial
  simp only [ite_mul, zero_mul, ← Finset.sum_filter, hs, Finset.sum_map]
  simp [emb]
/-- Use the arc estimates to obtain a uniform pointwise bound for the signal on the circle. -/
private theorem arcBounds_foldedValue_le {x : Scale} {f : Circle → ℂ}
    {ref : ℕ → ℝ → ℂ} {η C : ℝ} (hη : η ≤ 1 / 2) (hC : 0 < C)
    (hf : Measurable f) (href : ∀ q, Measurable (ref q)) (h : ArcBounds x f ref η C)
    (θ : Circle) : ‖f θ‖ ≤ (4 * C + 1) * x.X ^ 2 := by
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hpow₁ : x.X ^ (1 + η) ≤ x.X ^ (2 : ℕ) := by
    rw [← Real.rpow_natCast]
    exact Real.rpow_le_rpow_of_exponent_le hX₁ (by push_cast; linarith)
  have hpow₂ : x.X ^ (3 / 2 + η) ≤ x.X ^ (2 : ℕ) := by
    rw [← Real.rpow_natCast]
    exact Real.rpow_le_rpow_of_exponent_le hX₁ (by push_cast; linarith)
  obtain ⟨q, hq, a, ha, β, hβ, rfl⟩ := dirichletArcs_cover x θ
  obtain ⟨hq₁, hqD⟩ := Finset.mem_Icc.mp hq
  have hqR : (1 : ℝ) ≤ q := by exact_mod_cast hq₁
  have hqX : (q : ℝ) ≤ 2 * x.X := (Nat.cast_le.mpr hqD).trans
    (x.D_le_sqrt.trans (x.sqrt_le_X.trans (by linarith)))
  have hR := h.reference_le hq₁ hqX (hβ.trans (x.dirichletRadius_le_one hq₁))
  have hDen : (1 : ℝ) ≤ (q : ℝ) * (1 + x.X * |β|) :=
    (le_mul_of_one_le_right (Nat.cast_nonneg _) (le_add_of_nonneg_right (by positivity))).trans'
      hqR
  have hRef : ‖ref q β‖ ≤ C * x.X ^ 2 := hR.trans
    ((div_le_self (by positivity) hDen).trans (mul_le_mul_of_nonneg_left hpow₁ hC.le))
  have hE := (arcError_dirichletBounds x f ref η C hC hf href h q hq₁ hqD).1 a ha β hβ
  have hError : ‖arcError f ref q a β‖ ≤ (3 * C + 1) * x.X := by
    apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp
    refine hE.trans ((mul_le_mul_of_nonneg_left hpow₂ (by positivity)).trans ?_)
    rw [mul_pow]
    apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
    nlinarith only [hC, sq_nonneg (3 * C)]
  have hAdd : f (arcPoint q a β) = arcError f ref q a β + ref q β := by simp [arcError]
  have hX₂ : x.X ≤ x.X ^ (2 : ℕ) := by
    nlinarith only [mul_le_mul_of_nonneg_left hX₁ hX.le]
  calc
    _ ≤ ‖arcError f ref q a β‖ + ‖ref q β‖ := hAdd ▸ norm_add_le _ _
    _ ≤ ((3 * C + 1) * x.X) + C * x.X ^ 2 := add_le_add hError hRef
    _ ≤ _ := by nlinarith only [mul_le_mul_of_nonneg_left hX₂ (by positivity : 0 ≤ 3 * C + 1)]
/-- A fixed multiple of a negative power of X eventually falls below any positive threshold. -/
private theorem eventually_small_negative_power (A t ζ : ℝ) (ht : 0 < t) (hζ : 0 < ζ) :
    ∃ Y : ℝ, ∀ X : ℝ, Y ≤ X → A * X ^ (-ζ) ≤ t := by
  have h := ((tendsto_rpow_neg_atTop hζ).const_mul A).eventually_le_const
    (show A * 0 < t by simpa using ht)
  exact Filter.eventually_atTop.mp h

set_option maxHeartbeats 700000 in
/-- Centered folded counting for a single signal with the common Fourier cutoff. -/
theorem foldedLargeValues_of_samplingTruncation (s : SamplingParameters) (hδ : s.delta ≤ 1 / 8)
    (f : ArcSignal) (hArc : f.HasArcBounds) (hApprox : f.HasSamplingTruncation)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale) (samples : FareySamples x s), X₀ ≤ x.X →
      (∀ q ∈ samples.denominators, x.sampleHeight samples.layer / 2 ≤ ‖f.value x (samples.point q)‖) →
      FoldedSampleBound samples ε C := by
  classical
  let κ := min (ε / 16) (1 / 256 : ℝ)
  have hκ : 0 < κ := lt_min (by positivity) (by norm_num)
  have hκ₀ : κ ≤ 1 / 256 := min_le_right _ _
  have hκε : 6 * κ ≤ ε := by linarith only [min_le_left (ε / 16) (1 / 256 : ℝ), hε]
  let A : ℕ := ⌈5 / κ⌉₊ + 1
  have hA : 5 + κ ≤ κ * (A : ℝ) := by
    have h := (div_le_iff₀ hκ).mp (Nat.le_ceil (5 / κ))
    dsimp [A]
    push_cast
    linarith only [h]
  obtain ⟨C, X₁, hC, hX₁, hBounds⟩ := hArc (κ / 2) (by positivity)
  obtain ⟨B, hB, hTrunc⟩ := hApprox
  obtain ⟨J, hJ, hDecay⟩ := reproducingKernel_decay A
  obtain ⟨P, hP, hEnergy⟩ := foldedErrorDensity_integral κ C hκ hC
  obtain ⟨X₂, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 2 κ hκ
  let M₀ := 4 * C + 1 + B
  let B₀ := 1 + B + 2 * J * (5 * C + B) + M₀ * J * (2 : ℝ) ^ A
  obtain ⟨X₃, hSmall⟩ := eventually_small_negative_power B₀ (1 / 12) (1 / 32) (by norm_num) (by norm_num)
  let X₀ := max X₁ (max X₂ (max X₃ (Real.exp 1)))
  let Cout := 2 + 1440 * J ^ 2 * P
  refine ⟨Cout, X₀, by positivity, hX₁.trans (le_max_left _ _), ?_⟩
  intro x samples hx hLarge d r hd hdX hr hr'
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁' : 1 ≤ x.X := by linarith [x.two_le]
  have hhd := hBounds x ((le_max_left _ _).trans hx)
  have hx₂ : max X₂ (max X₃ (Real.exp 1)) ≤ x.X := (le_max_right _ _).trans hx
  have hx₃ : max X₃ (Real.exp 1) ≤ x.X := (le_max_right _ _).trans hx₂
  have hlog := hLog x ((le_max_left _ _).trans hx₂)
  have hsmall := hSmall x.X ((le_max_left _ _).trans hx₃)
  have hlog₁ : 1 ≤ x.log := by
    unfold Scale.log
    have hl : Real.exp 1 ≤ 2 * x.X := by
      linarith only [(le_max_right X₃ (Real.exp 1)).trans hx₃, x.two_le]
    simpa only [Real.log_exp] using (Real.log_le_log (Real.exp_pos _) hl)
  have hlog₂ : 1 ≤ x.log ^ 2 := by nlinarith only [hlog₁, sq_nonneg (x.log - 1)]
  obtain ⟨c, hc⟩ := hTrunc x
  let N := x.H0
  let H := x.sampleHeight samples.layer
  let w := x.X ^ (-1 + κ)
  let K := J * (N : ℝ)
  let R := (5 * C + B) * x.X ^ (5 / 8 + κ / 2)
  let M := M₀ * x.X ^ (2 : ℕ)
  let L := J * (2 : ℝ) ^ A * x.X ^ (-4 : ℝ)
  let I := samples.denominators.filter (fun q => ‖d • samples.point q‖ ≤ r)
  have hIeq : samples.foldedCount d r = I.card := rfl
  have hHmin : x.X ^ (11 / 16 : ℝ) ≤ H :=
    Real.rpow_le_rpow_of_exponent_le hX₁' (by
      linarith only [hδ, samples.layer.a_le_delta])
  have hH₁ : 1 ≤ H := (Real.one_le_rpow hX₁' (by norm_num)).trans hHmin
  have hH : 0 < H := zero_lt_one.trans_le hH₁
  have hw : 0 < w := Real.rpow_pos_of_pos hX _
  have hw₁ : 1 / x.X ≤ w := by
    rw [one_div, ← Real.rpow_neg_one]
    exact Real.rpow_le_rpow_of_exponent_le hX₁' (by linarith only [hκ])
  have hdR₁ : (1 : ℝ) ≤ d := by exact_mod_cast hd
  have hdR : 0 < (d : ℝ) := zero_lt_one.trans_le hdR₁
  have hscale : 1 ≤ x.X ^ κ := Real.one_le_rpow hX₁' hκ.le
  have hRpow : x.X ^ κ / x.X = w := by dsimp [w]; rw [← Real.rpow_sub_one hX.ne']; congr 1; ring
  have hSpread : r + (d : ℝ) * w ≤ (r + (d : ℝ) / x.X) * x.X ^ κ := by
    have hr' := le_mul_of_one_le_right hr hscale
    rw [← hRpow]
    linarith only [hr', show (d : ℝ) * (x.X ^ κ / x.X) = d / x.X * x.X ^ κ by ring,
      show (r + (d : ℝ) / x.X) * x.X ^ κ = r * x.X ^ κ + d / x.X * x.X ^ κ by ring]
  have hIcard : (I.card : ℝ) ≤ x.X ^ (1 / 2 : ℝ) := by
    have hsub : I ⊆ Icc 1 x.D := by
      intro q hq
      have hbd := samples.bounds q (Finset.mem_filter.mp hq).1
      refine Finset.mem_Icc.mpr ⟨?_, hbd.2.1⟩
      exact_mod_cast (Real.rpow_pos_of_pos hX _).trans hbd.1
    have hcard : I.card ≤ x.D := by simpa [Nat.card_Icc] using Finset.card_le_card hsub
    rw [← Real.sqrt_eq_rpow]
    exact (Nat.cast_le.mpr hcard).trans x.D_le_sqrt
  rw [hIeq]
  by_cases hfold : (1 : ℝ) / 2 ≤ r + (d : ℝ) * w
  · have hm : 1 ≤ 2 * ((r + (d : ℝ) / x.X) * x.X ^ κ) := by linarith only [hSpread, hfold]
    have he : x.X ^ (1 / 2 + κ) ≤ x.X ^ (1 / 2 + samples.layer.a + ε) :=
      Real.rpow_le_rpow_of_exponent_le hX₁' (by linarith only [samples.layer.a_nonneg, hκε, hκ])
    calc
      _ ≤ x.X ^ (1 / 2 : ℝ) := hIcard
      _ ≤ x.X ^ (1 / 2 : ℝ) * (2 * ((r + (d : ℝ) / x.X) * x.X ^ κ)) :=
        le_mul_of_one_le_right (by positivity) hm
      _ = 2 * x.X ^ (1 / 2 + κ) * (r + (d : ℝ) / x.X) := by rw [Real.rpow_add hX]; ring
      _ ≤ _ := by
        gcongr
        exact le_add_of_nonneg_right (by positivity)
  have hfold' := lt_of_not_ge hfold
  let Δ := r / (d : ℝ) + w
  have hΔeq : (d : ℝ) * Δ = r + (d : ℝ) * w := by dsimp [Δ]; field_simp
  have hΔlo : 1 / x.X ≤ Δ := hw₁.trans (le_add_of_nonneg_left (by positivity))
  have hΔhi : Δ < 1 / 2 := by
    have heq : Δ = (r + (d : ℝ) * w) / (d : ℝ) := by dsimp [Δ]; field_simp
    rw [heq]
    exact (div_le_self (by positivity) hdR₁).trans_lt hfold'
  let G := foldedErrorDensity (f.value x) (f.reference x) d Δ
  have hEG := hEnergy x (f.value x) (f.reference x) (f.continuous_value x).measurable
    (f.measurable_reference x) hhd d Δ hd hdX hΔlo hΔhi
  have hG : Integrable G circleMeasure := hEG.1
  have hG₀ (θ : Circle) : 0 ≤ G θ := foldedErrorDensity_nonneg _ _ _ _ _
  have hNlo : x.X / 2 ≤ (N : ℝ) := by
    have hf := Nat.lt_floor_add_one (x.X * x.log ^ 2)
    have hle := le_mul_of_one_le_right hX.le hlog₂
    exact le_of_lt (by dsimp [N, Scale.H0]; linarith only [hf, hle, x.two_le])
  have hN : 1 ≤ N := by
    have hh : (1 : ℝ) ≤ (N : ℝ) := (by linarith only [x.two_le] : 1 ≤ x.X / 2).trans hNlo
    exact_mod_cast hh
  have hNhi : (N : ℝ) ≤ x.X ^ (1 + κ) := by
    rw [Real.rpow_add hX 1 κ, Real.rpow_one]
    exact (Nat.floor_le (by positivity)).trans (mul_le_mul_of_nonneg_left hlog hX.le)
  have hK : 0 < K := mul_pos hJ (Nat.cast_pos.mpr hN)
  have hKK : K ≤ J * x.X ^ (1 + κ) := mul_le_mul_of_nonneg_left hNhi hJ.le
  have hsmall_aux (E : ℝ) (hE : E ≤ B₀) : E * x.X ^ (-(1 / 32 : ℝ)) ≤ 1 / 12 :=
    (mul_le_mul_of_nonneg_right hE (Real.rpow_nonneg hX.le _)).trans hsmall
  have hB₀ge : 1 ≤ B₀ := by
    dsimp [B₀]
    have hh : 0 ≤ B + 2 * J * (5 * C + B) + M₀ * J * (2 : ℝ) ^ A := by dsimp [M₀]; positivity
    linarith only [hh]
  have hw' : w < 1 / 2 := by
    have hle : w ≤ x.X ^ (-(1 / 32 : ℝ)) :=
      Real.rpow_le_rpow_of_exponent_le hX₁' (by linarith only [hκ₀])
    have hs := hsmall_aux 1 hB₀ge
    linarith only [hle, hs]
  have happSmall : B / x.X ≤ H / 6 := by
    have hb : B ≤ B₀ := by dsimp [B₀, M₀]; linarith only [show 0 ≤ 2 * J * (5 * C + B) by positivity,
      show 0 ≤ (4 * C + 1 + B) * J * (2 : ℝ) ^ A by positivity]
    have hb' : B / x.X ≤ B * x.X ^ (-(1 / 32 : ℝ)) := by
      rw [div_eq_mul_inv, ← Real.rpow_neg_one]
      exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁' (by norm_num)) hB.le
    linarith only [hb', hsmall_aux B hb, hH₁]
  have hpoly (θ : Circle) : ‖trigPolynomial N c θ‖ ≤ M := by
    have hval := arcBounds_foldedValue_le (show κ / 2 ≤ 1 / 2 by linarith only [hκ₀]) hC
      (f.continuous_value x).measurable (f.measurable_reference x) hhd θ
    have htrunc : ‖trigPolynomial N c θ‖ - ‖f.value x θ‖ ≤ B / x.X :=
      (norm_sub_norm_le (trigPolynomial N c θ) (f.value x θ)).trans
        (by rw [norm_sub_rev]; exact hc θ)
    have hb : B / x.X ≤ B * x.X ^ (2 : ℕ) := by
      exact (div_le_self hB.le hX₁').trans
        (le_mul_of_one_le_right hB.le (one_le_pow₀ hX₁'))
    dsimp [M, M₀]
    linarith only [hval, htrunc, hb]
  have hKernel (θ : Circle) : ‖reproducingKernel N θ‖ ≤ K := by
    refine (hDecay N θ hN).trans (div_le_self (by positivity) ?_)
    exact one_le_pow₀ (le_add_of_nonneg_right (by positivity))
  have hFar (θ : Circle) (hθ : w < ‖θ‖) : ‖reproducingKernel N θ‖ ≤ L := by
    have hBase : x.X ^ κ / 2 ≤ 1 + (N : ℝ) * ‖θ‖ := by
      have hw_eq : (x.X / 2) * w = x.X ^ κ / 2 := by rw [← hRpow]; field_simp
      have hm := mul_le_mul hNlo hθ.le hw.le (Nat.cast_nonneg N)
      linarith only [hm, hw_eq]
    calc
      _ ≤ J * N / (1 + (N : ℝ) * ‖θ‖) ^ A := hDecay N θ hN
      _ ≤ J * x.X ^ (1 + κ) / (x.X ^ κ / 2) ^ A := by
        apply div_le_div₀ (by positivity)
        · exact mul_le_mul_of_nonneg_left hNhi hJ.le
        · positivity
        · exact pow_le_pow_left₀ (by positivity) hBase _
      _ = J * (2 : ℝ) ^ A * x.X ^ (1 + κ - κ * (A : ℝ)) := by
        rw [div_pow, ← Real.rpow_natCast (x.X ^ κ), ← Real.rpow_mul hX.le,
          Real.rpow_sub hX]
        field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hX₁' (by linarith only [hA])) (by positivity)
  have hTail : M * L ≤ H / 12 := by
    have hConst : M₀ * J * (2 : ℝ) ^ A ≤ B₀ := by
      dsimp [B₀, M₀]
      linarith only [hB, show 0 ≤ 2 * J * (5 * C + B) by positivity]
    have hl : M * L ≤ (M₀ * J * (2 : ℝ) ^ A) * x.X ^ (-(1 / 32 : ℝ)) := by
      calc
        _ = (M₀ * J * (2 : ℝ) ^ A) * x.X ^ (-2 : ℝ) := by
          dsimp [M, L]
          rw [← Real.rpow_natCast, show ((2 : ℕ) : ℝ) = 2 by norm_num,
            show (-2 : ℝ) = 2 + (-4) by ring, Real.rpow_add hX 2 (-4)]
          ring
        _ ≤ _ := mul_le_mul_of_nonneg_left
          (Real.rpow_le_rpow_of_exponent_le hX₁' (by norm_num)) (by positivity)
    linarith only [hl, hsmall_aux _ hConst, hH₁]
  have hRef : (2 * w) * K * R ≤ H / 12 := by
    have hConst : 2 * J * (5 * C + B) ≤ B₀ := by
      dsimp [B₀, M₀]
      linarith only [hB, show 0 ≤ (4 * C + 1 + B) * J * (2 : ℝ) ^ A by positivity]
    have hp : 5 / 8 + (5 / 2) * κ ≤ 11 / 16 - 1 / 32 := by linarith only [hκ₀]
    calc
      _ ≤ (2 * w) * (J * x.X ^ (1 + κ)) * R := by gcongr
      _ = (2 * J * (5 * C + B)) * x.X ^ (5 / 8 + (5 / 2) * κ) := by
        dsimp [w, R]
        rw [show 5 / 8 + (5 / 2) * κ = (-1 + κ) + (1 + κ) + (5 / 8 + κ / 2) by ring,
          Real.rpow_add hX ((-1 + κ) + (1 + κ)) (5 / 8 + κ / 2),
          Real.rpow_add hX (-1 + κ) (1 + κ)]
        ring
      _ ≤ (2 * J * (5 * C + B)) * x.X ^ (11 / 16 - 1 / 32) :=
        mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁' hp) (by positivity)
      _ = (2 * J * (5 * C + B) * x.X ^ (-(1 / 32 : ℝ))) * x.X ^ (11 / 16 : ℝ) := by
        rw [sub_eq_add_neg, Real.rpow_add hX (11 / 16) (-(1 / 32))]
        ring
      _ ≤ (1 / 12) * H := mul_le_mul (hsmall_aux _ hConst) hHmin (by positivity) (by norm_num)
      _ = _ := by ring
  have hMass (q : ℕ) (hq : q ∈ I) :
      H ^ 2 ≤ 72 * K ^ 2 * w * ∫ θ in centeredArc (samples.point q) w, G θ ∂circleMeasure := by
    obtain ⟨hqS, hqFold⟩ := Finset.mem_filter.mp hq
    have ht := (norm_sub_norm_le (f.value x (samples.point q)) (trigPolynomial N c (samples.point q))).trans
      (hc (samples.point q))
    have hbig : H / 3 ≤ ‖trigPolynomial N c (samples.point q)‖ := by
      linarith only [hLarge q hqS, ht, happSmall]
    apply foldedLocalErrorMass hN c _ hw hw' hH hK (by positivity) (by positivity)
      hbig hpoly hKernel hFar hRef hTail hG
    intro θ hθ
    obtain ⟨j, hj, hjLift⟩ := samples.foldedNeighborhood_mem_lift hd hqFold hθ
    obtain ⟨v, a, τ, hv, hvd, ha, hτ, hθ', herr⟩ :=
      foldedErrorDensity_of_mem_lift (f := f.value x) (ref := f.reference x) hd hj hΔhi hjLift
    obtain ⟨γ, hγ, hγ'⟩ := hθ
    have hθeq : arcPoint q (samples.numerator q) (samples.offset q + γ) = arcPoint v a τ := by
      rw [← hθ', hγ']
      simp only [FareySamples.point, arcPoint, AddCircle.coe_add, add_assoc]
    have hvX : (v : ℝ) ≤ 2 * x.X := (Nat.cast_le.mpr hvd).trans (hdX.trans (by linarith))
    have hRef' := reference_le_near_sample_rpow samples hδ hhd hC hqS hv hvX ha
      (show κ ≤ 1 / 8 by linarith only [hκ₀]) hγ (hτ.trans (by linarith)) hθeq
    have hApp : B / x.X ≤ B * x.X ^ (5 / 8 + κ / 2) := by
      rw [div_eq_mul_inv, ← Real.rpow_neg_one]
      exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁'
        (by linarith only [hκ])) hB.le
    have hTr : ‖trigPolynomial N c θ‖ - ‖f.value x θ‖ ≤ B / x.X :=
      (norm_sub_norm_le (trigPolynomial N c θ) (f.value x θ)).trans
        (by rw [norm_sub_rev]; exact hc θ)
    have hF : ‖f.value x θ‖ ≤ ‖f.value x θ - f.reference x v τ‖ + ‖f.reference x v τ‖ := by
      conv_lhs => rw [← sub_add_cancel (f.value x θ) (f.reference x v τ)]
      exact norm_add_le _ _
    refine ⟨_, ?_, herr⟩
    dsimp [R]
    linarith only [hTr, hF, hRef', hApp]
  let U := 2 * ⌈4 * samples.blockScale ^ 2 * w + 4⌉₊ + 1
  have hOverlap (θ : Circle) :
      (I.filter fun q => θ ∈ centeredArc (samples.point q) w).card ≤ U := by
    refine (Finset.card_le_card (Finset.filter_subset_filter _ (Finset.filter_subset _ _))).trans ?_
    exact samples.neighborhoodMultiplicity hw.le θ
  have hU : (U : ℝ) ≤ 20 * x.X ^ κ := by
    have hQ : 0 ≤ samples.blockScale :=
      (Real.rpow_nonneg hX.le _).trans samples.scale_ge
    have hQX : samples.blockScale ^ 2 ≤ x.X :=
      (pow_le_pow_left₀ hQ (samples.scale_le.trans x.D_le_sqrt) _).trans_eq (Real.sq_sqrt hX.le)
    have hQw : samples.blockScale ^ 2 * w ≤ x.X ^ κ := by
      refine (mul_le_mul_of_nonneg_right hQX hw.le).trans_eq ?_
      rw [← hRpow]
      field_simp
    have hce := Nat.ceil_lt_add_one (show 0 ≤ 4 * samples.blockScale ^ 2 * w + 4 by positivity)
    dsimp [U]
    push_cast
    linarith only [hce, hQw, hscale]
  have hKScale : K ^ 2 * w ≤ J ^ 2 * x.X ^ (1 + 3 * κ) := by
    calc
      _ ≤ (J * x.X ^ (1 + κ)) ^ 2 * w := by gcongr
      _ = _ := by
        dsimp [w]
        rw [mul_pow, ← Real.rpow_natCast (x.X ^ (1 + κ)), ← Real.rpow_mul hX.le,
          show 1 + 3 * κ = (1 + κ) * ((2 : ℕ) : ℝ) + (-1 + κ) by push_cast; ring,
          Real.rpow_add hX ((1 + κ) * ((2 : ℕ) : ℝ)) (-1 + κ)]
        ring
  have hGScale : (∫ θ, G θ ∂circleMeasure) ≤
      P * x.X ^ (1 + 2 * κ) * (r + (d : ℝ) / x.X) := by
    have he : P * x.X ^ (1 + κ) * d * Δ = (P * x.X ^ (1 + κ)) * ((d : ℝ) * Δ) := by ring
    refine hEG.2.trans ?_
    rw [he, hΔeq]
    refine (mul_le_mul_of_nonneg_left hSpread (by positivity)).trans_eq ?_
    rw [show 1 + 2 * κ = (1 + κ) + κ by ring, Real.rpow_add hX (1 + κ) κ]
    ring
  have hsum : (I.card : ℝ) * H ^ 2 ≤
      1440 * J ^ 2 * P * x.X ^ (2 + 6 * κ) * (r + (d : ℝ) / x.X) := by
    have hGint : 0 ≤ ∫ θ, G θ ∂circleMeasure := integral_nonneg hG₀
    calc
      _ = ∑ _ ∈ I, H ^ 2 := by simp
      _ ≤ ∑ q ∈ I, 72 * K ^ 2 * w * ∫ θ in centeredArc (samples.point q) w, G θ ∂circleMeasure :=
        Finset.sum_le_sum hMass
      _ = (72 * K ^ 2 * w) * ∑ q ∈ I, ∫ θ in centeredArc (samples.point q) w, G θ ∂circleMeasure := by
        rw [Finset.mul_sum]
      _ ≤ (72 * K ^ 2 * w) * ((U : ℝ) * ∫ θ, G θ ∂circleMeasure) := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        refine sum_setIntegral_le_of_multiplicity I _ U ?_ hG hG₀ hOverlap
        intro q _
        rw [centeredArc_eq_closedBall]
        exact Metric.isClosed_closedBall.measurableSet
      _ = 72 * (K ^ 2 * w) * ((U : ℝ) * ∫ θ, G θ ∂circleMeasure) := by ring
      _ ≤ 72 * (J ^ 2 * x.X ^ (1 + 3 * κ)) *
          ((20 * x.X ^ κ) * (P * x.X ^ (1 + 2 * κ) * (r + d / x.X))) := by gcongr
      _ = _ := by
        rw [show 2 + 6 * κ = ((1 + 3 * κ) + κ) + (1 + 2 * κ) by ring,
          Real.rpow_add hX ((1 + 3 * κ) + κ) (1 + 2 * κ), Real.rpow_add hX (1 + 3 * κ) κ]
        ring
  have hfinal : 1440 * J ^ 2 * P * x.X ^ (2 + 6 * κ) * (r + (d : ℝ) / x.X) ≤
      (Cout * x.X ^ (1 / 2 + samples.layer.a + ε) * (r + (d : ℝ) / x.X)) * H ^ 2 := by
    rw [show H ^ 2 = x.X ^ (3 / 2 - samples.layer.a) from x.sampleHeight_sq _]
    rw [show Cout * x.X ^ (1 / 2 + samples.layer.a + ε) * (r + (d : ℝ) / x.X) *
      x.X ^ (3 / 2 - samples.layer.a) = Cout * x.X ^ (2 + ε) * (r + (d : ℝ) / x.X) by
        rw [show 2 + ε = (1 / 2 + samples.layer.a + ε) + (3 / 2 - samples.layer.a) by ring,
          Real.rpow_add hX (1 / 2 + samples.layer.a + ε) (3 / 2 - samples.layer.a)]
        ring]
    gcongr
    dsimp [Cout]
    linarith
  exact le_of_mul_le_mul_right (hsum.trans hfinal) (sq_pos_of_pos hH)
/-- A signal given by a finite positive-frequency sum up to H₀ admits the required sampling truncation. -/
theorem ArcSignal.hasSamplingTruncation_of_positiveSum (f : ArcSignal)
    (h : ∀ x : Scale, ∃ c : ℕ → ℂ, ∀ θ : Circle,
      f.value x θ = ∑ n ∈ Icc 1 x.H0, c n * frequency n θ) : f.HasSamplingTruncation := by
  refine ⟨1, by norm_num, fun x => ?_⟩
  obtain ⟨c, hc⟩ := h x
  refine ⟨fun n => if 0 < n then c n.toNat else 0, fun θ => ?_⟩
  rw [hc θ, trigPolynomial_positiveSum, sub_self, norm_zero]
  have hX : 0 < x.X := by linarith [x.two_le]
  positivity
/-- Subtraction preserves the sampling truncation property. -/
theorem ArcSignal.HasSamplingTruncation.sub {f g : ArcSignal}
    (hf : f.HasSamplingTruncation) (hg : g.HasSamplingTruncation) : (f.sub g).HasSamplingTruncation := by
  obtain ⟨B, hB, hf⟩ := hf
  obtain ⟨D, hD, hg⟩ := hg
  refine ⟨B + D, add_pos hB hD, fun x => ?_⟩
  obtain ⟨c, hc⟩ := hf x
  obtain ⟨e, he⟩ := hg x
  refine ⟨fun n => c n - e n, fun θ => ?_⟩
  have heq : trigPolynomial x.H0 (fun n => c n - e n) θ =
      trigPolynomial x.H0 c θ - trigPolynomial x.H0 e θ := by
    simp only [trigPolynomial, sub_mul, Finset.sum_sub_distrib]
  change ‖f.value x θ - g.value x θ - trigPolynomial x.H0 (fun n => c n - e n) θ‖ ≤ _
  rw [heq]
  rw [show f.value x θ - g.value x θ - (trigPolynomial x.H0 c θ - trigPolynomial x.H0 e θ) =
    (f.value x θ - trigPolynomial x.H0 c θ) - (g.value x θ - trigPolynomial x.H0 e θ) by abel]
  exact (norm_sub_le _ _).trans ((add_le_add (hc θ) (he θ)).trans_eq (add_div _ _ _).symm)
/-- Negating a signal preserves its sampling truncation property. -/
theorem ArcSignal.HasSamplingTruncation.neg {f : ArcSignal}
    (hf : f.HasSamplingTruncation) : f.neg.HasSamplingTruncation := by
  obtain ⟨B, hB, hf⟩ := hf
  refine ⟨B, hB, fun x => ?_⟩
  obtain ⟨c, hc⟩ := hf x
  refine ⟨fun n => -c n, fun θ => ?_⟩
  have heq : trigPolynomial x.H0 (fun n => -c n) θ = -trigPolynomial x.H0 c θ := by
    simp only [trigPolynomial, neg_mul, Finset.sum_neg_distrib]
  change ‖-f.value x θ - trigPolynomial x.H0 (fun n => -c n) θ‖ ≤ _
  rw [heq,
    show -f.value x θ - (-trigPolynomial x.H0 c θ) = -(f.value x θ - trigPolynomial x.H0 c θ) by abel,
    norm_neg]
  exact hc θ
/-- The damped Mangoldt signal admits a sampling truncation. -/
theorem mangoldtSignal_hasSamplingTruncation : mangoldtSignal.HasSamplingTruncation := by
  let s : Savings := ⟨1 / 15, 1 / 10000000, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩
  obtain ⟨C, hC, h⟩ := smoothedSums_truncation s 1
  refine ⟨C, hC, fun x => ?_⟩
  let c (n : ℕ) : ℂ := ((ArithmeticFunction.vonMangoldt n * x.damping n : ℝ) : ℂ)
  refine ⟨fun n => if 0 < n then c n.toNat else 0, fun θ => ?_⟩
  have heq : trigPolynomial x.H0 (fun n : ℤ => if 0 < n then c n.toNat else 0) θ =
      truncatedMangoldt x θ := trigPolynomial_positiveSum x.H0 c θ
  rw [heq]
  have hθ := (le_add_of_nonneg_right (norm_nonneg _)).trans (h x θ)
  simpa only [mangoldtSignal, Nat.cast_one, Real.rpow_neg_one, div_eq_mul_inv] using hθ
/-- The weighted quartic prime signal admits a sampling truncation. -/
theorem quarticSignal_hasSamplingTruncation (s : Savings) : (quarticSignal s).HasSamplingTruncation := by
  classical
  obtain ⟨C, hC, h⟩ := smoothedSums_truncation s 1
  refine ⟨C, hC, fun x => ?_⟩
  let P := (primeTuples x s).filter (fun p => tupleProduct p ≤ x.H0)
  let a (p : FourTuple) : ℂ :=
    (Real.log (tupleProduct p) * x.damping (tupleProduct p) * ∏ i, primeWeight x s (p i) : ℝ)
  let c (n : ℕ) : ℂ := -(1 / 4 : ℂ) * ∑ p ∈ P.filter (fun p => tupleProduct p = n), a p
  have hMap : Set.MapsTo tupleProduct ↑P ↑(Icc 1 x.H0) := by
    intro p hp
    obtain ⟨hP, hH⟩ := Finset.mem_filter.mp (Finset.mem_coe.mp hp)
    refine Finset.mem_Icc.mpr ⟨?_, hH⟩
    exact Finset.prod_pos fun i _ =>
      (Finset.mem_filter.mp (Fintype.mem_piFinset.mp hP i)).2.pos
  refine ⟨fun n => if 0 < n then c n.toNat else 0, fun θ => ?_⟩
  rw [trigPolynomial_positiveSum]
  have hSum : (∑ n ∈ Icc 1 x.H0, c n * frequency n θ) =
      -(1 / 4 : ℂ) * ∑ p ∈ P, a p * frequency (tupleProduct p) θ := by
    rw [← Finset.sum_fiberwise_of_maps_to hMap (fun p => a p * frequency (tupleProduct p) θ), mul_sum]
    apply Finset.sum_congr rfl
    intro n _
    dsimp [c]
    rw [mul_assoc, Finset.sum_mul]
    exact congrArg (fun z => -(1 / 4 : ℂ) * z)
      (Finset.sum_congr rfl fun p hp => by rw [(Finset.mem_filter.mp hp).2.symm])
  rw [hSum]
  have hθ := (le_add_of_nonneg_left (norm_nonneg _)).trans (h x θ)
  simpa only [quarticSignal, P, a, Nat.cast_one, Real.rpow_neg_one, div_eq_mul_inv] using hθ

/-- Split the sample set according to which signal attains the common height. -/
theorem hasFoldedLargeValues_of_samplingTruncation (s : SamplingParameters) (hδ : s.delta ≤ 1 / 8)
    (f g : ArcSignal) (hf : f.HasArcBounds) (hg : g.HasArcBounds)
    (hfTrunc : f.HasSamplingTruncation) (hgTrunc : g.HasSamplingTruncation) :
    HasFoldedLargeValues s f g := by
  classical
  intro ε hε
  obtain ⟨C, X₁, hC, hX₁, hF⟩ := foldedLargeValues_of_samplingTruncation s hδ f hf hfTrunc ε hε
  obtain ⟨D, X₂, hD, hX₂, hG⟩ := foldedLargeValues_of_samplingTruncation s hδ g hg hgTrunc ε hε
  refine ⟨C + D, max X₁ X₂, add_pos hC hD, hX₁.trans (le_max_left _ _), ?_⟩
  intro x samples hx hLarge
  let large (q : ℕ) : Prop := x.sampleHeight samples.layer / 2 ≤ ‖f.value x (samples.point q)‖
  let samplesF : FareySamples x s := { samples with
    denominators := samples.denominators.filter large
    bounds := fun q hq => samples.bounds q (Finset.mem_filter.mp hq).1 }
  let samplesG : FareySamples x s := { samples with
    denominators := samples.denominators.filter (fun q => ¬large q)
    bounds := fun q hq => samples.bounds q (Finset.mem_filter.mp hq).1 }
  have hLargeF (q : ℕ) (hq : q ∈ samplesF.denominators) :
      x.sampleHeight samplesF.layer / 2 ≤ ‖f.value x (samplesF.point q)‖ :=
    (Finset.mem_filter.mp hq).2
  have hLargeG (q : ℕ) (hq : q ∈ samplesG.denominators) :
      x.sampleHeight samplesG.layer / 2 ≤ ‖g.value x (samplesG.point q)‖ := by
    obtain ⟨hqS, hqN⟩ := Finset.mem_filter.mp hq
    exact (le_max_iff.mp (hLarge q hqS)).resolve_left hqN
  have hBoundF := hF x samplesF ((le_max_left _ _).trans hx) hLargeF
  have hBoundG := hG x samplesG ((le_max_right _ _).trans hx) hLargeG
  intro d r hd hdX hr hr'
  have hSplit : samples.foldedCount d r = samplesF.foldedCount d r + samplesG.foldedCount d r := by
    let fold (q : ℕ) : Prop := ‖d • samples.point q‖ ≤ r
    change (samples.denominators.filter fold).card =
      ((samples.denominators.filter large).filter fold).card +
        ((samples.denominators.filter (fun q => ¬large q)).filter fold).card
    rw [Finset.filter_comm (p := large) (q := fold),
      Finset.filter_comm (p := fun q => ¬large q) (q := fold)]
    exact (Finset.card_filter_add_card_filter_not large).symm
  rw [hSplit, Nat.cast_add]
  calc
    _ ≤ C * x.X ^ (1 / 2 + samples.layer.a + ε) * (r + d / x.X) +
        D * x.X ^ (1 / 2 + samples.layer.a + ε) * (r + d / x.X) :=
      add_le_add (hBoundF d r hd hdX hr hr') (hBoundG d r hd hdX hr hr')
    _ = _ := by ring

/- Archived historical estimate. theorem folded_largeValues (hGRH : DirichletLZerosOnLine) (s : Savings) (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) (samples : FareySamples x s), X₀ ≤ x.X →
        samples.largeAtSamples (smoothedMangoldt x) (quarticPrimeSum x s) → FoldedSampleBound samples ε C :=
  hasFoldedLargeValues_of_samplingTruncation s.sampling s.sampling.delta_lt.le mangoldtSignal
    (quarticSignal s) (mangoldt_arcBounds hGRH) (quartic_arcBounds hGRH s)
    mangoldtSignal_hasSamplingTruncation (quarticSignal_hasSamplingTruncation s) ε hε -/

end LeanGoldbach
