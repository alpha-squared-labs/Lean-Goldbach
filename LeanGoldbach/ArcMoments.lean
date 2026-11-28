/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Sampling

/-! Local reference and mixed error moments for (DLV-E12). -/

noncomputable section

open Finset MeasureTheory
open scoped BigOperators

namespace LeanGoldbach
/-- Offsets in the Dirichlet arc about a/q whose circle points belong to the minor arcs. -/
def minorArcOffsets (x : Scale) (q a : ℕ) : Set ℝ :=
  {β | |β| ≤ x.dirichletRadius q ∧ arcPoint q a β ∈ x.minorArcs}
/-- The minor-arc offsets form a measurable subset of the real line. -/
theorem measurableSet_minorArcOffsets (x : Scale) (q a : ℕ) :
    MeasurableSet (minorArcOffsets x q a) :=
  (measurableSet_le continuous_abs.measurable measurable_const).inter
    ((continuous_arcPoint q a).measurable x.measurableSet_majorArcs.compl)
/-- Every Dirichlet denominator up to D is at most 2X. -/
private theorem denominator_le_two_mul_scale (x : Scale) {q : ℕ} (hq : q ≤ x.D) :
    (q : ℝ) ≤ 2 * x.X :=
  (Nat.cast_le.mpr hq).trans (x.D_le_sqrt.trans (x.sqrt_le_X.trans (by linarith [x.two_le])))
/-- A reduced fraction representing a minor-arc point must satisfy q(1+X|β|) ≥ Q₀. -/
private theorem minorArc_cutoff_le (x : Scale) {q a : ℕ} {β : ℝ} (hq : 1 ≤ q)
    (ha : a ∈ reducedNumerators q) (hminor : arcPoint q a β ∈ x.minorArcs) :
    (x.Q0 : ℝ) ≤ (q : ℝ) * (1 + x.X * |β|) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hH : 1 ≤ 1 + x.X * |β| := le_add_of_nonneg_right (by positivity)
  by_cases hqQ : q ≤ x.Q0
  · have houtside : x.majorRadius q < |β| := lt_of_not_ge fun h =>
      hminor ⟨q, Finset.mem_Icc.mpr ⟨hq, hqQ⟩, a, ha, β, h, rfl⟩
    have ht := (div_lt_iff₀ (show 0 < (q : ℝ) * x.X by positivity)).mp houtside
    calc
      _ ≤ |β| * ((q : ℝ) * x.X) := ht.le
      _ ≤ _ := by nlinarith [Nat.cast_nonneg (α := ℝ) q]
  · have hc : (x.Q0 : ℝ) ≤ q := Nat.cast_le.mpr (le_of_not_ge hqQ)
    exact hc.trans (le_mul_of_one_le_right (Nat.cast_nonneg _) hH)
/-- Bound a local reference by the minor-arc cutoff saving. -/
theorem reference_le_on_minorArc {x : Scale} {f : Circle → ℂ} {ref : ℕ → ℝ → ℂ}
    {η C : ℝ} (hC : 0 < C) (h : ArcBounds x f ref η C) {q a : ℕ} {β : ℝ}
    (hq : 1 ≤ q) (hqD : q ≤ x.D) (ha : a ∈ reducedNumerators q) (hβ : β ∈ minorArcOffsets x q a) :
    ‖ref q β‖ ≤ 2 * C * x.X ^ (3 / 4 + η) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hQ : (0 : ℝ) < x.Q0 := Nat.cast_pos.mpr x.Q0_pos
  have hcut := minorArc_cutoff_le x hq ha hβ.2
  calc
    _ ≤ C * x.X ^ (1 + η) / ((q : ℝ) * (1 + x.X * |β|)) :=
      h.reference_le hq (denominator_le_two_mul_scale x hqD) (hβ.1.trans (x.dirichletRadius_le_one hq))
    _ ≤ C * x.X ^ (1 + η) / (x.Q0 : ℝ) := div_le_div_of_nonneg_left (by positivity) hQ hcut
    _ ≤ C * x.X ^ (1 + η) / (x.X ^ (1 / 3 : ℝ) / 2) :=
      div_le_div_of_nonneg_left (by positivity) (by positivity) (by linarith [x.cubeRoot_le_two_mul_Q0])
    _ = 2 * C * x.X ^ (2 / 3 + η) := by
      rw [show (2 / 3 : ℝ) + η = (1 + η) - 1 / 3 by ring, Real.rpow_sub hX (1 + η) (1 / 3)]
      ring
    _ ≤ _ := by
      exact mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le (by linarith [x.two_le]) (by linarith)) (by positivity)
/-- Bound the integral of a negative power of a positive affine function by its half-line integral. -/
private theorem integral_affine_rpow_le {a b r U : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hU : 0 ≤ U) (hr : r < -1) :
    (∫ t in (0 : ℝ)..U, (a + b * t) ^ r) ≤ b⁻¹ * (-a ^ (r + 1) / (r + 1)) := by
  calc
    _ = b⁻¹ * (∫ t in a..a + b * U, t ^ r) := by
      simpa only [mul_zero, add_zero, smul_eq_mul] using
        intervalIntegral.integral_comp_add_mul (a := 0) (b := U) (fun t : ℝ => t ^ r) hb.ne' a
    _ ≤ b⁻¹ * (∫ t in Set.Ioi a, t ^ r) := by
      apply mul_le_mul_of_nonneg_left _ (inv_nonneg.mpr hb.le)
      rw [intervalIntegral.integral_of_le (le_add_of_nonneg_right (mul_nonneg hb.le hU))]
      exact setIntegral_mono_set (integrableOn_Ioi_rpow_of_lt hr ha)
        (ae_restrict_of_forall_mem measurableSet_Ioi (fun t ht => Real.rpow_nonneg (ha.trans ht).le _))
        Set.Ioc_subset_Ioi_self.eventuallySubset
    _ = _ := by rw [integral_Ioi_rpow_of_lt hr ha]
/-- The reciprocal integer power of a positive affine function of |t| is continuous. -/
private theorem continuous_inv_affine_abs_pow (a b : ℝ) (ha : 0 < a) (hb : 0 ≤ b) (n : ℕ) :
    Continuous (fun t : ℝ => ((a + b * |t|) ^ n)⁻¹) :=
  ((continuous_const.add (continuous_const.mul continuous_abs)).pow n).inv₀
    (fun t => pow_ne_zero _ (add_pos_of_pos_of_nonneg ha (mul_nonneg hb (abs_nonneg t))).ne')
/-- Bound the integral of the reciprocal fourth power on a symmetric interval. -/
private theorem integral_inv_affine_abs_fourth_le {a b U : ℝ} (ha : 0 < a) (hb : 0 < b) (hU : 0 ≤ U) :
    (∫ t in Set.Icc (-U) U, ((a + b * |t|) ^ 4)⁻¹) ≤ 2 / (3 * b * a ^ 3) := by
  let f (t : ℝ) := ((a + b * |t|) ^ 4)⁻¹
  have hcont := continuous_inv_affine_abs_pow a b ha hb.le 4
  have hOn : (∫ t in (0 : ℝ)..U, f t) = ∫ t in (0 : ℝ)..U, (a + b * t) ^ (-4 : ℝ) := by
    apply intervalIntegral.integral_congr
    intro t ht
    rw [Set.uIcc_of_le hU] at ht
    change ((a + b * |t|) ^ 4)⁻¹ = (a + b * t) ^ (-4 : ℝ)
    rw [abs_of_nonneg ht.1, Real.rpow_neg (add_nonneg ha.le (mul_nonneg hb.le ht.1)) (4 : ℝ), Real.rpow_ofNat]
  have hReflect : (∫ t in -U..(0 : ℝ), f t) = ∫ t in (0 : ℝ)..U, f t := by
    calc
      _ = ∫ t in (0 : ℝ)..U, f (-t) := by
        simpa only [neg_zero] using (intervalIntegral.integral_comp_neg (a := 0) (b := U) f).symm
      _ = _ := by simp only [f, abs_neg]
  calc
    _ = ∫ t in -U..U, f t := by
      rw [intervalIntegral.integral_of_le (by linarith), setIntegral_congr_set Ioc_ae_eq_Icc]
    _ = (∫ t in -U..(0 : ℝ), f t) + ∫ t in (0 : ℝ)..U, f t :=
      (intervalIntegral.integral_add_adjacent_intervals
        (hcont.intervalIntegrable (-U) 0) (hcont.intervalIntegrable 0 U)).symm
    _ = 2 * (∫ t in (0 : ℝ)..U, (a + b * t) ^ (-4 : ℝ)) := by rw [hReflect, hOn]; ring
    _ ≤ 2 * (b⁻¹ * (-a ^ ((-4 : ℝ) + 1) / (-4 + 1))) :=
      mul_le_mul_of_nonneg_left (integral_affine_rpow_le ha hb hU (by norm_num)) (by norm_num)
    _ = _ := by
      rw [show (-4 : ℝ) + 1 = -3 by norm_num, Real.rpow_neg ha.le (3 : ℝ), Real.rpow_ofNat]
      field_simp
/-- Bound the sum of reciprocal shifted cubes by a reciprocal square. -/
private theorem sum_shift_inv_cube_le (n : ℕ) {a : ℝ} (ha : 0 < a) :
    (∑ q ∈ Icc 1 n, ((a + (q : ℝ)) ^ 3)⁻¹) ≤ (2 * a ^ 2)⁻¹ := by
  let f (t : ℝ) := (a + t) ^ (-3 : ℝ)
  have hanti : AntitoneOn f (Set.Icc 0 (0 + (n : ℝ))) := by
    intro t ht v _ htv
    exact Real.rpow_le_rpow_of_nonpos (add_pos_of_pos_of_nonneg ha ht.1) (add_le_add (le_refl a) htv) (by norm_num)
  have hsum : (∑ q ∈ range n, f ((q + 1 : ℕ) : ℝ)) ≤ ∫ t in (0 : ℝ)..n, f t := by
    simpa only [zero_add] using hanti.sum_le_integral
  have hshift : (∑ q ∈ range n, f ((q + 1 : ℕ) : ℝ)) = ∑ q ∈ Icc 1 n, f q := by
    rw [Finset.range_eq_Ico, Finset.sum_Ico_add' (fun q : ℕ => f q) 0 n (c := 1),
      Finset.Ico_add_one_right_eq_Icc]
  have hbound : (∫ t in (0 : ℝ)..n, f t) ≤ (2 * a ^ 2)⁻¹ := calc
    _ = ∫ t in (0 : ℝ)..n, (a + 1 * t) ^ (-3 : ℝ) := by simp [f]
    _ ≤ (1 : ℝ)⁻¹ * (-a ^ ((-3 : ℝ) + 1) / (-3 + 1)) :=
      integral_affine_rpow_le ha (by norm_num) (Nat.cast_nonneg _) (by norm_num)
    _ = _ := by
      rw [show (-3 : ℝ) + 1 = -2 by norm_num, Real.rpow_neg ha.le (2 : ℝ), Real.rpow_ofNat]
      simp only [inv_one, one_mul]
      field_simp
  rw [hshift] at hsum
  refine (Finset.sum_congr rfl fun q _ => ?_).trans_le (hsum.trans hbound)
  dsimp only [f]
  rw [Real.rpow_neg (by positivity) (3 : ℝ), Real.rpow_ofNat]

set_option maxHeartbeats 480000 in
/-- Sum the fourth moments of one reference over the minor-arc offsets at all reduced fractions. -/ private theorem arcReference_minorFourthMoment (x : Scale) {f : Circle → ℂ} {ref : ℕ → ℝ → ℂ}
    {η C : ℝ} (hC : 0 < C) (href : ∀ q, Measurable (ref q)) (hArc : ArcBounds x f ref η C) :
    (∀ q ∈ Icc 1 x.D, ∀ a ∈ reducedNumerators q,
      IntegrableOn (fun β => ‖ref q β‖ ^ 4) (minorArcOffsets x q a)) ∧
    (∑ q ∈ Icc 1 x.D, ∑ a ∈ reducedNumerators q,
      ∫ β in minorArcOffsets x q a, ‖ref q β‖ ^ 4) ≤ 32 * C ^ 4 * x.X ^ (7 / 3 + 4 * η) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hQ : (0 : ℝ) < x.Q0 := Nat.cast_pos.mpr x.Q0_pos
  let P := (2 * C * x.X ^ (1 + η)) ^ 4
  let L := P * (2 / (3 * x.X))
  have hP₀ : 0 ≤ P := by dsimp [P]; positivity
  have hL₀ : 0 ≤ L := by dsimp [L]; positivity
  have hterm (q : ℕ) (hq : q ∈ Icc 1 x.D) (a : ℕ) (ha : a ∈ reducedNumerators q) :
      IntegrableOn (fun β => ‖ref q β‖ ^ 4) (minorArcOffsets x q a) ∧
      (∫ β in minorArcOffsets x q a, ‖ref q β‖ ^ 4) ≤
        L * (((x.Q0 : ℝ) + (q : ℝ)) ^ 3)⁻¹ / (q : ℝ) := by
    obtain ⟨hq₁, hqD⟩ := Finset.mem_Icc.mp hq
    have hq₀ : (0 : ℝ) < q := Nat.cast_pos.mpr hq₁
    let D := x.dirichletRadius q
    let I := Set.Icc (-D) D
    let J := minorArcOffsets x q a
    let u := (x.Q0 : ℝ) + (q : ℝ)
    let v := (q : ℝ) * x.X
    let g (β : ℝ) := ((u + v * |β|) ^ 4)⁻¹
    have hu : 0 < u := add_pos hQ hq₀
    have hv : 0 < v := mul_pos hq₀ hX
    have hD : 0 ≤ D := by dsimp [D, Scale.dirichletRadius]; positivity
    have hgi : IntegrableOn (fun β => P * g β) I :=
      (continuous_const.mul (continuous_inv_affine_abs_pow u v hu hv.le 4)).integrableOn_Icc
    have hsub : J ⊆ I := fun _ hb => abs_le.mp hb.1
    have hB (β : ℝ) (hβ : β ∈ J) : ‖ref q β‖ ^ 4 ≤ P * g β := by
      let W := (q : ℝ) * (1 + x.X * |β|)
      have hW : 0 < W := by dsimp [W]; positivity
      have hcut : (x.Q0 : ℝ) ≤ W := minorArc_cutoff_le x hq₁ ha hβ.2
      have hUV : u + v * |β| ≤ 2 * W := by dsimp [u, v, W] at *; nlinarith only [hcut]
      have hden : 0 < u + v * |β| := by positivity
      have hbound : ‖ref q β‖ ≤ 2 * C * x.X ^ (1 + η) / (u + v * |β|) := calc
        _ ≤ C * x.X ^ (1 + η) / W := hArc.reference_le hq₁ (denominator_le_two_mul_scale x hqD)
          (hβ.1.trans (x.dirichletRadius_le_one hq₁))
        _ = 2 * C * x.X ^ (1 + η) / (2 * W) := by field_simp
        _ ≤ _ := div_le_div_of_nonneg_left (by positivity) hden hUV
      refine (pow_le_pow_left₀ (norm_nonneg _) hbound 4).trans_eq ?_
      dsimp only [P, g]
      rw [div_pow, div_eq_mul_inv]
    have hae : ∀ᵐ β ∂volume.restrict J, ‖ref q β‖ ^ 4 ≤ P * g β :=
      (ae_restrict_mem (measurableSet_minorArcOffsets x q a)).mono hB
    constructor
    · apply (hgi.mono_set hsub).mono' ((href q).norm.pow_const 4).aestronglyMeasurable
      exact hae.mono (fun β hβ => by simpa only [Real.norm_of_nonneg (pow_nonneg (norm_nonneg (ref q β)) 4)] using hβ)
    · calc
        _ ≤ ∫ β in J, P * g β := integral_mono_of_nonneg (Filter.Eventually.of_forall (fun _ => by positivity))
          (hgi.mono_set hsub) hae
        _ ≤ ∫ β in I, P * g β := setIntegral_mono_set hgi (Filter.Eventually.of_forall (fun _ => by positivity))
          (Filter.Eventually.of_forall (fun _ hb => hsub hb))
        _ ≤ P * (2 / (3 * v * u ^ 3)) := by
          rw [integral_const_mul]
          exact mul_le_mul_of_nonneg_left (integral_inv_affine_abs_fourth_le hu hv hD) hP₀
        _ = _ := by dsimp only [v, u, L]; field_simp
  refine ⟨fun q hq a ha => (hterm q hq a ha).1, ?_⟩
  have hper (q : ℕ) (hq : q ∈ Icc 1 x.D) :
      (∑ a ∈ reducedNumerators q, ∫ β in minorArcOffsets x q a, ‖ref q β‖ ^ 4) ≤
        L * (((x.Q0 : ℝ) + (q : ℝ)) ^ 3)⁻¹ := by
    let Z := L * (((x.Q0 : ℝ) + (q : ℝ)) ^ 3)⁻¹
    have hZ : 0 ≤ Z := by dsimp [Z]; positivity
    have hq₀ : (0 : ℝ) < q := Nat.cast_pos.mpr (Finset.mem_Icc.mp hq).1
    have hcard : ((reducedNumerators q).card : ℝ) ≤ q := by
      rw [reducedNumerators_card]
      exact_mod_cast Nat.totient_le q
    calc
      _ ≤ ∑ _ ∈ reducedNumerators q, Z / (q : ℝ) := Finset.sum_le_sum (fun a ha => (hterm q hq a ha).2)
      _ = ((reducedNumerators q).card : ℝ) * (Z / (q : ℝ)) := by simp [nsmul_eq_mul]
      _ ≤ (q : ℝ) * (Z / (q : ℝ)) := mul_le_mul_of_nonneg_right hcard (div_nonneg hZ hq₀.le)
      _ = Z := by field_simp
  have hQinv : (2 * (x.Q0 : ℝ) ^ 2)⁻¹ ≤ 2 * x.X ^ (-(2 / 3) : ℝ) := by
    have hSq := pow_le_pow_left₀ (Real.rpow_nonneg hX.le _) x.cubeRoot_le_two_mul_Q0 2
    have hXp : (x.X ^ (1 / 3 : ℝ)) ^ 2 = x.X ^ (2 / 3 : ℝ) := by
      rw [← Real.rpow_mul_natCast hX.le]
      norm_num
    rw [hXp] at hSq
    calc
      _ ≤ (x.X ^ (2 / 3 : ℝ) / 2)⁻¹ := inv_anti₀ (by positivity) (by nlinarith only [hSq])
      _ = _ := by rw [Real.rpow_neg hX.le (2 / 3)]; ring
  have hP : P = (16 * C ^ 4) * x.X ^ (4 + 4 * η) := by
    dsimp only [P]
    rw [mul_pow, mul_pow, ← Real.rpow_mul_natCast hX.le]
    congr 2 <;> push_cast <;> ring
  calc
    _ ≤ ∑ q ∈ Icc 1 x.D, L * (((x.Q0 : ℝ) + (q : ℝ)) ^ 3)⁻¹ := Finset.sum_le_sum hper
    _ ≤ L * (2 * (x.Q0 : ℝ) ^ 2)⁻¹ := by
      rw [← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left (sum_shift_inv_cube_le x.D hQ) hL₀
    _ ≤ L * (2 * x.X ^ (-(2 / 3) : ℝ)) := mul_le_mul_of_nonneg_left hQinv hL₀
    _ = (64 / 3) * C ^ 4 * x.X ^ (7 / 3 + 4 * η) := by
      dsimp only [L]
      rw [hP, div_eq_mul_inv (2 : ℝ) (3 * x.X), mul_inv_rev, ← Real.rpow_neg_one,
        show 7 / 3 + 4 * η = (4 + 4 * η) + (-1) + (-(2 / 3)) by ring,
        Real.rpow_add hX ((4 + 4 * η) + (-1)) (-(2 / 3)), Real.rpow_add hX (4 + 4 * η) (-1)]
      ring
    _ ≤ _ := by gcongr; norm_num
/-- Sum of the fourth powers of the absolute values of the two local references. -/
def referenceFourthIntegrand (x : Scale) (f g : ArcSignal) (q : ℕ) (β : ℝ) : ℝ :=
  ‖f.reference x q β‖ ^ 4 + ‖g.reference x q β‖ ^ 4
/-- The combined minor-arc fourth moments of two references are of order X^(7/3+ε). -/
theorem minorArc_referenceFourthMoment (f g : ArcSignal)
    (hLeft : f.HasArcBounds) (hRight : g.HasArcBounds)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      (∀ q ∈ Icc 1 x.D, ∀ a ∈ reducedNumerators q,
        IntegrableOn (referenceFourthIntegrand x f g q) (minorArcOffsets x q a)) ∧
      (∑ q ∈ Icc 1 x.D, ∑ a ∈ reducedNumerators q,
        ∫ β in minorArcOffsets x q a, referenceFourthIntegrand x f g q β) ≤
        C * x.X ^ (7 / 3 + ε) := by
  let η := ε / 4
  have hη : 0 < η := by dsimp [η]; positivity
  obtain ⟨A, XA, hA, hXA, hArcF⟩ := hLeft η hη
  obtain ⟨B, XB, hB, _, hArcT⟩ := hRight η hη
  refine ⟨32 * A ^ 4 + 32 * B ^ 4, max XA XB, by positivity, hXA.trans (le_max_left _ _), ?_⟩
  intro x hx
  obtain ⟨hIF, hF⟩ := arcReference_minorFourthMoment x hA (f.measurable_reference x)
    (hArcF x ((le_max_left _ _).trans hx))
  obtain ⟨hIT, hT⟩ := arcReference_minorFourthMoment x hB (g.measurable_reference x)
    (hArcT x ((le_max_right _ _).trans hx))
  refine ⟨fun q hq a ha => (hIF q hq a ha).add (hIT q hq a ha), ?_⟩
  have hsplit : (∑ q ∈ Icc 1 x.D, ∑ a ∈ reducedNumerators q,
        ∫ β in minorArcOffsets x q a,
          ‖f.reference x q β‖ ^ 4 + ‖g.reference x q β‖ ^ 4) =
      (∑ q ∈ Icc 1 x.D, ∑ a ∈ reducedNumerators q, ∫ β in minorArcOffsets x q a, ‖f.reference x q β‖ ^ 4) +
      (∑ q ∈ Icc 1 x.D, ∑ a ∈ reducedNumerators q, ∫ β in minorArcOffsets x q a, ‖g.reference x q β‖ ^ 4) := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun q hq => ?_)
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun a ha => integral_add (hIF q hq a ha) (hIT q hq a ha))
  unfold referenceFourthIntegrand
  rw [hsplit, add_mul, show ε = 4 * η by dsimp [η]; ring]
  exact add_le_add hF hT

set_option maxHeartbeats 440000 in
/-- A reference contributes two inverse powers of the band parameter, which makes the error
second moment summable over the bands of a fixed denominator. -/
private theorem arcError_referenceMoment {x : Scale} {f g : Circle → ℂ} {ref other : ℕ → ℝ → ℂ}
    {η A B : ℝ} (hA : 0 < A) (hB : 0 < B) (hf : Measurable f) (href : ∀ q, Measurable (ref q))
    (hother : ∀ q, Measurable (other q)) (hArc : ArcBounds x f ref η A) (hRef : ArcBounds x g other η B)
    {q : ℕ} (hq : 1 ≤ q) (hqX : (q : ℝ) ≤ 2 * x.X) {Δ : ℝ} (hΔ : 0 ≤ Δ) (hΔ₁ : Δ ≤ 1) :
    (∀ a ∈ reducedNumerators q,
      IntegrableOn (fun β => ‖arcError f ref q a β‖ ^ 2 * ‖other q β‖ ^ 2) (Set.Icc (-Δ) Δ)) ∧
    (∑ a ∈ reducedNumerators q, ∫ β in Set.Icc (-Δ) Δ, ‖arcError f ref q a β‖ ^ 2 * ‖other q β‖ ^ 2) ≤
      (2 * A * B ^ 2 * x.X ^ (2 + 3 * η)) * (q : ℝ)⁻¹ := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hq₀ : (0 : ℝ) < q := Nat.cast_pos.mpr hq
  obtain ⟨k, _, hcover⟩ := dyadic_cover (1 + x.X * Δ) (le_add_of_nonneg_right (mul_nonneg hX.le hΔ))
  let J := range (k + 1)
  let I := Set.Icc (-Δ) Δ
  let R (i : ℕ) := (2 : ℝ) ^ i
  let band (i : ℕ) := arcBand x (R i)
  let W (i : ℕ) := B * x.X ^ (1 + η) / ((q : ℝ) * R i)
  have hR (i : ℕ) : 1 ≤ R i := one_le_pow₀ (by norm_num)
  have hcov (β : ℝ) (hβ : β ∈ I) : ∃ i ∈ J, β ∈ band i := by
    have hβ' := abs_le.mpr hβ
    obtain ⟨i, hi, hlow, hhigh⟩ := hcover (1 + x.X * |β|)
      ⟨le_add_of_nonneg_right (mul_nonneg hX.le (abs_nonneg β)), by gcongr⟩
    exact ⟨i, hi, hβ'.trans hΔ₁, hlow, hhigh⟩
  let E (a : ℕ) (β : ℝ) := ‖arcError f ref q a β‖ ^ 2
  let F (a : ℕ) (β : ℝ) := E a β * ‖other q β‖ ^ 2
  have hEm (a : ℕ) : Measurable (E a) :=
    ((hf.comp (continuous_arcPoint q a).measurable).sub (href q)).norm.pow_const 2
  have hFm (a : ℕ) : Measurable (F a) := (hEm a).mul ((hother q).norm.pow_const 2)
  have hF₀ (a : ℕ) (β : ℝ) : 0 ≤ F a β := by dsimp only [F, E]; positivity
  have hBnd (a i : ℕ) (β : ℝ) (hβ : β ∈ band i) : F a β ≤ W i ^ 2 * E a β := by
    have h := pow_le_pow_left₀ (norm_nonneg _) ((hRef q (R i) hq hqX (hR i)).1 β hβ) 2
    exact (mul_le_mul_of_nonneg_left h (sq_nonneg _)).trans_eq (mul_comm _ _)
  have hEI (a : ℕ) (ha : a ∈ reducedNumerators q) (i : ℕ) : IntegrableOn (E a) (band i) := by
    have hfinite : volume (band i) ≠ ⊤ := ne_top_of_le_ne_top
      (by simp [Real.volume_Icc] : volume (Set.Icc (-1 : ℝ) 1) ≠ ⊤)
      (measure_mono (fun _ hβ => abs_le.mp hβ.1))
    apply Measure.integrableOn_of_bounded hfinite (hEm a).aestronglyMeasurable
    exact (ae_restrict_mem (measurableSet_arcBand x (R i))).mono (fun β hβ => by
      change ‖E a β‖ ≤ _
      rw [Real.norm_of_nonneg (sq_nonneg ‖arcError f ref q a β‖)]
      exact (hArc q (R i) hq hqX (hR i)).2.1 a ha β hβ)
  have hFI (a : ℕ) (ha : a ∈ reducedNumerators q) (i : ℕ) : IntegrableOn (F a) (band i) := by
    apply ((hEI a ha i).const_mul (W i ^ 2)).mono' (hFm a).aestronglyMeasurable
    exact (ae_restrict_mem (measurableSet_arcBand x (R i))).mono (fun β hβ => by
      change ‖F a β‖ ≤ _
      rw [Real.norm_of_nonneg (hF₀ a β)]
      exact hBnd a i β hβ)
  constructor
  · intro a ha
    exact (integrableOn_finset_iUnion.mpr (fun i (_ : i ∈ J) => hFI a ha i)).mono_set (fun β hβ => by
      obtain ⟨i, hi, hbi⟩ := hcov β hβ
      exact Set.mem_iUnion.mpr ⟨i, Set.mem_iUnion.mpr ⟨hi, hbi⟩⟩)
  · have hPer (i : ℕ) : (∑ a ∈ reducedNumerators q, ∫ β in band i, F a β) ≤
        (A * B ^ 2 * x.X ^ (2 + 3 * η)) * (q : ℝ)⁻¹ * (R i)⁻¹ := by
      have hpow : (x.X ^ (1 + η)) ^ 2 * x.X ^ η = x.X ^ (2 + 3 * η) := by
        rw [← Real.rpow_mul_natCast hX.le, ← Real.rpow_add hX]
        congr 1
        push_cast
        ring
      calc
        _ ≤ ∑ a ∈ reducedNumerators q, W i ^ 2 * (∫ β in band i, E a β) := by
          apply Finset.sum_le_sum
          intro a ha
          rw [← integral_const_mul]
          exact integral_mono_of_nonneg (Filter.Eventually.of_forall (hF₀ a)) ((hEI a ha i).const_mul _)
            ((ae_restrict_mem (measurableSet_arcBand x (R i))).mono (fun β hβ => hBnd a i β hβ))
        _ ≤ W i ^ 2 * (A * x.X ^ η * (q : ℝ) * R i) := by
          rw [← Finset.mul_sum]
          exact mul_le_mul_of_nonneg_left (hArc q (R i) hq hqX (hR i)).2.2 (sq_nonneg _)
        _ = (A * B ^ 2 * ((x.X ^ (1 + η)) ^ 2 * x.X ^ η)) * (q : ℝ)⁻¹ * (R i)⁻¹ := by
          dsimp only [W]
          have hRi : 0 < R i := zero_lt_one.trans_le (hR i)
          field_simp [hq₀.ne', hRi.ne']
        _ = _ := by rw [hpow]
    have hgeom : (∑ i ∈ J, (R i)⁻¹) ≤ 2 := by
      dsimp only [R]
      simp_rw [← inv_pow]
      have hlt : (2 : ℝ)⁻¹ < 1 := by norm_num
      have hnonneg : 0 ≤ (2 : ℝ)⁻¹ := by norm_num
      have h := (summable_geometric_of_lt_one hnonneg hlt).sum_le_tsum J (fun i _ => pow_nonneg hnonneg i)
      rw [tsum_geometric_of_lt_one hnonneg hlt] at h
      norm_num at h
      simpa only [one_div] using h
    calc
      _ ≤ ∑ a ∈ reducedNumerators q, ∑ i ∈ J, ∫ β in band i, F a β := by
        exact Finset.sum_le_sum (fun a ha => setIntegral_finsetCover_le measurableSet_Icc J band
          (fun i _ => measurableSet_arcBand x (R i)) (fun i _ => hFI a ha i) (hF₀ a) hcov)
      _ = ∑ i ∈ J, ∑ a ∈ reducedNumerators q, ∫ β in band i, F a β := Finset.sum_comm
      _ ≤ ∑ i ∈ J, (A * B ^ 2 * x.X ^ (2 + 3 * η)) * (q : ℝ)⁻¹ * (R i)⁻¹ :=
        Finset.sum_le_sum (fun i _ => hPer i)
      _ ≤ ((A * B ^ 2 * x.X ^ (2 + 3 * η)) * (q : ℝ)⁻¹) * 2 := by
        rw [← Finset.mul_sum]
        exact mul_le_mul_of_nonneg_left hgeom (by positivity)
      _ = _ := by ring
/-- Bound the summed second moment of one arc error weighted by the squared size of another reference. -/
private theorem arcError_referenceMoment_sum {x : Scale} {f g : Circle → ℂ} {ref other : ℕ → ℝ → ℂ}
    {η A B : ℝ} (hη : 0 ≤ η) (hlog : x.log ≤ x.X ^ η) (hA : 0 < A) (hB : 0 < B)
    (hf : Measurable f) (href : ∀ q, Measurable (ref q)) (hother : ∀ q, Measurable (other q))
    (hArc : ArcBounds x f ref η A) (hRef : ArcBounds x g other η B) :
    (∀ q ∈ Icc 1 x.D, ∀ a ∈ reducedNumerators q,
      IntegrableOn (fun β => ‖arcError f ref q a β‖ ^ 2 * ‖other q β‖ ^ 2)
        (Set.Icc (-x.dirichletRadius q) (x.dirichletRadius q))) ∧
    (∑ q ∈ Icc 1 x.D, ∑ a ∈ reducedNumerators q,
      ∫ β in Set.Icc (-x.dirichletRadius q) (x.dirichletRadius q),
        ‖arcError f ref q a β‖ ^ 2 * ‖other q β‖ ^ 2) ≤ 4 * A * B ^ 2 * x.X ^ (2 + 4 * η) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hper (q : ℕ) (hq : q ∈ Icc 1 x.D) :=
    arcError_referenceMoment hA hB hf href hother hArc hRef (Finset.mem_Icc.mp hq).1
      (denominator_le_two_mul_scale x (Finset.mem_Icc.mp hq).2)
      (by unfold Scale.dirichletRadius; positivity) (x.dirichletRadius_le_one (Finset.mem_Icc.mp hq).1)
  refine ⟨fun q hq => (hper q hq).1, ?_⟩
  have hsum : (∑ q ∈ Icc 1 x.D, (q : ℝ)⁻¹) ≤ 2 * x.X ^ η := by
    have h : (∑ q ∈ Icc 1 x.D, (q : ℝ)⁻¹) ≤ 1 + Real.log (x.D : ℝ) := by
      simpa only [harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast] using harmonic_le_one_add_log x.D
    have hlogD := Real.log_le_log (Nat.cast_pos.mpr x.D_pos) (denominator_le_two_mul_scale x le_rfl)
    have hone := Real.one_le_rpow hX₁ hη
    exact h.trans (by linarith [hlogD.trans hlog])
  calc
    _ ≤ ∑ q ∈ Icc 1 x.D, (2 * A * B ^ 2 * x.X ^ (2 + 3 * η)) * (q : ℝ)⁻¹ :=
      Finset.sum_le_sum (fun q hq => (hper q hq).2)
    _ ≤ (2 * A * B ^ 2 * x.X ^ (2 + 3 * η)) * (2 * x.X ^ η) := by
      rw [← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left hsum (by positivity)
    _ = _ := by
      rw [show 2 + 4 * η = (2 + 3 * η) + η by ring, Real.rpow_add hX (2 + 3 * η) η]
      ring
/-- The sum of squared arc errors weighted by the combined squared reference sizes. -/
def mixedErrorIntegrand (x : Scale) (f g : ArcSignal) (q a : ℕ) (β : ℝ) : ℝ :=
  (‖arcError (f.value x) (f.reference x) q a β‖ ^ 2 +
    ‖arcError (g.value x) (g.reference x) q a β‖ ^ 2) *
  (‖f.reference x q β‖ ^ 2 + ‖g.reference x q β‖ ^ 2)
/-- Sum the mixed error moments over all Dirichlet arcs using the two arc bounds. -/
theorem mixedError_moment (x : Scale) (f g : ArcSignal) {η A B : ℝ}
    (hη : 0 ≤ η) (hlog : x.log ≤ x.X ^ η) (hA : 0 < A) (hB : 0 < B)
    (hArcF : ArcBounds x (f.value x) (f.reference x) η A)
    (hArcT : ArcBounds x (g.value x) (g.reference x) η B) :
    (∀ q ∈ Icc 1 x.D, ∀ a ∈ reducedNumerators q,
      IntegrableOn (mixedErrorIntegrand x f g q a) (Set.Icc (-x.dirichletRadius q) (x.dirichletRadius q))) ∧
    (∑ q ∈ Icc 1 x.D, ∑ a ∈ reducedNumerators q,
      ∫ β in Set.Icc (-x.dirichletRadius q) (x.dirichletRadius q), mixedErrorIntegrand x f g q a β) ≤
      (4 * (A + B) * (A ^ 2 + B ^ 2)) * x.X ^ (2 + 4 * η) := by
  have hf := (f.continuous_value x).measurable
  have ht := (g.continuous_value x).measurable
  have hm (q : ℕ) := f.measurable_reference x q
  have hv := g.measurable_reference x
  obtain ⟨hIFF, hFF⟩ := arcError_referenceMoment_sum hη hlog hA hA hf hm hm hArcF hArcF
  obtain ⟨hIFT, hFT⟩ := arcError_referenceMoment_sum hη hlog hA hB hf hm hv hArcF hArcT
  obtain ⟨hITF, hTF⟩ := arcError_referenceMoment_sum hη hlog hB hA ht hv hm hArcT hArcF
  obtain ⟨hITT, hTT⟩ := arcError_referenceMoment_sum hη hlog hB hB ht hv hv hArcT hArcT
  let eF (q a : ℕ) (β : ℝ) := ‖arcError (f.value x) (f.reference x) q a β‖ ^ 2
  let eT (q a : ℕ) (β : ℝ) := ‖arcError (g.value x) (g.reference x) q a β‖ ^ 2
  let M (q : ℕ) (β : ℝ) := ‖f.reference x q β‖ ^ 2
  let V (q : ℕ) (β : ℝ) := ‖g.reference x q β‖ ^ 2
  have hsum (q a : ℕ) : mixedErrorIntegrand x f g q a =
      fun β => (eF q a β * M q β + eF q a β * V q β) + (eT q a β * M q β + eT q a β * V q β) := by
    funext β
    dsimp only [mixedErrorIntegrand, eF, eT, M, V]
    ring
  constructor
  · intro q hq a ha
    rw [hsum]
    exact ((hIFF q hq a ha).add (hIFT q hq a ha)).add ((hITF q hq a ha).add (hITT q hq a ha))
  · let I (q : ℕ) := Set.Icc (-x.dirichletRadius q) (x.dirichletRadius q)
    have hEval (q : ℕ) (hq : q ∈ Icc 1 x.D) (a : ℕ) (ha : a ∈ reducedNumerators q) :
        (∫ β in I q, mixedErrorIntegrand x f g q a β) =
          ((∫ β in I q, eF q a β * M q β) + (∫ β in I q, eF q a β * V q β)) +
          ((∫ β in I q, eT q a β * M q β) + (∫ β in I q, eT q a β * V q β)) := by
      have hLeft : IntegrableOn (fun β => eF q a β * M q β + eF q a β * V q β) (I q) :=
        (hIFF q hq a ha).add (hIFT q hq a ha)
      have hRight : IntegrableOn (fun β => eT q a β * M q β + eT q a β * V q β) (I q) :=
        (hITF q hq a ha).add (hITT q hq a ha)
      rw [hsum]
      change (∫ β in I q, (eF q a β * M q β + eF q a β * V q β) +
        (eT q a β * M q β + eT q a β * V q β)) = _
      rw [integral_add hLeft hRight]
      congr 1
      · exact integral_add (hIFF q hq a ha) (hIFT q hq a ha)
      · exact integral_add (hITF q hq a ha) (hITT q hq a ha)
    calc
      _ = (∑ q ∈ Icc 1 x.D, ∑ a ∈ reducedNumerators q,
          (((∫ β in I q, eF q a β * M q β) + (∫ β in I q, eF q a β * V q β)) +
            ((∫ β in I q, eT q a β * M q β) + (∫ β in I q, eT q a β * V q β)))) :=
        Finset.sum_congr rfl (fun q hq => Finset.sum_congr rfl (fun a ha => hEval q hq a ha))
      _ ≤ (4 * A * A ^ 2 * x.X ^ (2 + 4 * η) + 4 * A * B ^ 2 * x.X ^ (2 + 4 * η)) +
          (4 * B * A ^ 2 * x.X ^ (2 + 4 * η) + 4 * B * B ^ 2 * x.X ^ (2 + 4 * η)) := by
        simp only [Finset.sum_add_distrib]
        exact add_le_add (add_le_add hFF hFT) (add_le_add hTF hTT)
      _ = _ := by ring

end LeanGoldbach
