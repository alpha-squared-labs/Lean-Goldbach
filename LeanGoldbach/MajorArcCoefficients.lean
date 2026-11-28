/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.RationalArcs

/-! Fourier coefficients of rational-arc references. -/

noncomputable section
open Finset MeasureTheory

namespace LeanGoldbach
/-- Taking the centred representative recovers any real offset of absolute value less than one half. -/
private theorem circleRepresentative_coe_short {β : ℝ} (hβ : |β| < 1 / 2) :
    circleRepresentative (β : Circle) = β := by
  have hI : β ∈ Set.Ioc (-(1 / 2 : ℝ)) (-(1 / 2) + 1) := by
    obtain ⟨hl, hu⟩ := abs_lt.mp hβ
    exact ⟨hl, hu.le.trans_eq (by norm_num)⟩
  exact congrArg Subtype.val (AddCircle.equivIoc_coe_eq hI)
/-- Lift an integral over a short circle arc to the corresponding interval in the real offset. -/
private theorem centeredArc_lift {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (c : Circle) (r : ℝ) (hr : r < 1 / 2) {g : Circle → E}
    (hg : AEStronglyMeasurable g circleMeasure) :
    (IntegrableOn g (centeredArc c r) circleMeasure ↔
      IntegrableOn (fun β : ℝ => g (c + (β : Circle))) (Set.Icc (-r) r)) ∧
    (∫ θ in centeredArc c r, g θ ∂circleMeasure) =
      ∫ β in Set.Icc (-r) r, g (c + (β : Circle)) := by
  let A := centeredArc c r
  let I := Set.Ioc (-(1 / 2 : ℝ)) (1 / 2)
  let J := Set.Icc (-r) r
  let φ (β : ℝ) := c + (β : Circle)
  have hA : MeasurableSet A := by
    rw [show A = Metric.closedBall c r from centeredArc_eq_closedBall c r]
    exact Metric.isClosed_closedBall.measurableSet
  have hJ : MeasurableSet J := measurableSet_Icc
  have hJI : J ⊆ I := by
    intro β hβ
    obtain ⟨hl, hu⟩ := abs_lt.mp ((abs_le.mpr hβ).trans_lt hr)
    exact ⟨hl, hu.le⟩
  have hVolume : (volume : Measure Circle) = circleMeasure := by
    rw [AddCircle.volume_eq_smul_haarAddCircle]
    simp [circleMeasure]
  have hMap : MeasurePreserving φ (volume.restrict I) circleMeasure := by
    have hi := UnitAddCircle.measurePreserving_mk (-(1 / 2))
    rw [show -(1 / 2 : ℝ) + 1 = 1 / 2 by norm_num] at hi
    rw [← hVolume]
    exact (measurePreserving_add_left volume c).comp hi
  have hEq : A.indicator g ∘ φ =ᵐ[volume.restrict I] J.indicator (g ∘ φ) := by
    refine (ae_restrict_mem measurableSet_Ioc).mono fun β hβ => ?_
    have hnorm := (AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2
      (by simpa using abs_le.mpr ⟨hβ.1.le, hβ.2⟩)
    have hmem : φ β ∈ A ↔ β ∈ J := by
      dsimp [φ, A, J]
      rw [centeredArc_eq_closedBall, Metric.mem_closedBall, dist_eq_norm, add_sub_cancel_left, hnorm]
      exact abs_le
    change A.indicator g (φ β) = J.indicator (g ∘ φ) β
    by_cases h : β ∈ J
    · rw [Set.indicator_of_mem h, Set.indicator_of_mem (hmem.mpr h)]
      rfl
    · rw [Set.indicator_of_notMem h, Set.indicator_of_notMem (fun hn => h (hmem.mp hn))]
  have hRestrict : (volume.restrict I).restrict J = volume.restrict J := by
    rw [Measure.restrict_restrict hJ, Set.inter_eq_left.mpr hJI]
  constructor
  · change IntegrableOn g A circleMeasure ↔ IntegrableOn (g ∘ φ) J volume
    rw [← integrable_indicator_iff hA, ← hMap.integrable_comp (hg.indicator hA),
      integrable_congr hEq, integrable_indicator_iff hJ, IntegrableOn, hRestrict]
    rfl
  · change (∫ θ in A, g θ ∂circleMeasure) = ∫ β in J, (g ∘ φ) β
    calc
      _ = ∫ θ, A.indicator g θ ∂circleMeasure := (integral_indicator hA).symm
      _ = ∫ β, (A.indicator g ∘ φ) β ∂(volume.restrict I) := by
        rw [← hMap.map_eq]
        apply integral_map hMap.measurable.aemeasurable
        rw [hMap.map_eq]
        exact hg.indicator hA
      _ = ∫ β, J.indicator (g ∘ φ) β ∂(volume.restrict I) := integral_congr_ae hEq
      _ = _ := by rw [integral_indicator hJ, hRestrict]
/-- Summing a Fourier character over the reduced fractions at denominator q gives the Ramanujan sum. -/
theorem sum_reducedNumerators_frequency (q : ℕ) (n : ℤ) :
    (∑ a ∈ reducedNumerators q, frequency n (rationalPoint q a)) =
      TauCeti.ramanujanSum q n := by
  rw [TauCeti.ramanujanSum_def]
  have h : ((range q).filter (fun a => q.Coprime a)) = reducedNumerators q := by
    ext a
    simp only [mem_filter, reducedNumerators, Nat.coprime_comm]
  rw [h]
  apply Finset.sum_congr rfl
  intro a _
  simp only [frequency, rationalPoint, fourier_coe_apply, Complex.ofReal_one, div_one,
    Complex.ofReal_div, Complex.ofReal_mul, Complex.ofReal_natCast, Complex.ofReal_intCast]
  congr 1
  ring

/-- Extract the Fourier coefficient of a reference defined by summing its contributions
over rational arcs. Every term with a fixed denominator has the same real integral. -/
theorem coefficient_piecewiseReference (bound : ℕ) (radius : ℕ → ℝ) (ref : ℕ → ℝ → ℂ)
    (hr : ∀ q ∈ Icc 1 bound, radius q < 1 / 2) (hm : ∀ q, Measurable (ref q))
    (hi : ∀ q ∈ Icc 1 bound, IntegrableOn (ref q) (Set.Icc (-radius q) (radius q)))
    (N : ℕ) :
    coefficient (piecewiseReference bound radius ref) N =
      ∑ q ∈ Icc 1 bound, TauCeti.ramanujanSum q (N : ℤ) *
        ∫ β in Set.Icc (-radius q) (radius q), ref q β * frequency (-(N : ℤ)) (β : Circle) := by
  classical
  let n := -(N : ℤ)
  let A (q a : ℕ) := centeredArc (rationalPoint q a) (radius q)
  let g (q a : ℕ) (θ : Circle) :=
    ref q (circleRepresentative (θ - rationalPoint q a)) * frequency n θ
  have hA (q a : ℕ) : MeasurableSet (A q a) := by
    rw [show A q a = Metric.closedBall (rationalPoint q a) (radius q) from centeredArc_eq_closedBall _ _]
    exact Metric.isClosed_closedBall.measurableSet
  have hlocal (q a : ℕ) (hq : q ∈ Icc 1 bound) (β : ℝ) (hβ : |β| ≤ radius q) :
      g q a (rationalPoint q a + (β : Circle)) =
        ref q β * frequency n (rationalPoint q a + (β : Circle)) := by
    dsimp only [g]
    rw [add_sub_cancel_left, circleRepresentative_coe_short (hβ.trans_lt (hr q hq))]
  have hgm (q a : ℕ) : Measurable (g q a) :=
    ((hm q).comp (measurable_circleRepresentative.comp (measurable_id.sub measurable_const))).mul
      (fourier n).continuous.measurable
  have hChart (q a : ℕ) (hq : q ∈ Icc 1 bound) :=
    centeredArc_lift (rationalPoint q a) (radius q) (hr q hq) (hgm q a).aestronglyMeasurable
  have hI (q a : ℕ) (hq : q ∈ Icc 1 bound) : Integrable ((A q a).indicator (g q a)) circleMeasure := by
    refine IntegrableOn.integrable_indicator ((hChart q a hq).1.mpr ?_) (hA q a)
    have hfreq : Continuous (fun β : ℝ => frequency n (rationalPoint q a + (β : Circle))) :=
      (fourier n).continuous.comp (continuous_const.add (AddCircle.continuous_mk' 1))
    have hProduct := (hi q hq).mul_bdd hfreq.aestronglyMeasurable
      (Filter.Eventually.of_forall fun β => (norm_frequency n (rationalPoint q a + (β : Circle))).le)
    exact IntegrableOn.congr_fun hProduct (fun β hβ => (hlocal q a hq β (abs_le.mpr hβ)).symm)
      measurableSet_Icc
  have hSplit : (fun θ => piecewiseReference bound radius ref θ * frequency n θ) =
      fun θ => ∑ q ∈ Icc 1 bound, ∑ a ∈ reducedNumerators q, (A q a).indicator (g q a) θ := by
    funext θ
    unfold piecewiseReference
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun q hq => ?_
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun a _ => ?_
    split_ifs with h
    · have hβ := Classical.choose_spec h
      have hθ : θ ∈ A q a := h
      have hoffset : θ - rationalPoint q a = ((Classical.choose h : ℝ) : Circle) := by
        conv_lhs => rw [hβ.2, arcPoint, add_sub_cancel_left]
      rw [Set.indicator_of_mem hθ]
      dsimp only [g]
      rw [hoffset, circleRepresentative_coe_short (hβ.1.trans_lt (hr q hq))]
    · rw [zero_mul, Set.indicator_of_notMem (show θ ∉ A q a from h)]
  change (∫ θ, piecewiseReference bound radius ref θ * frequency n θ ∂circleMeasure) = _
  rw [hSplit, integral_finsetSum _ (fun q hq => integrable_finsetSum _ (fun a _ => hI q a hq))]
  refine Finset.sum_congr rfl fun q hq => ?_
  rw [integral_finsetSum _ (fun a _ => hI q a hq)]
  let L := ∫ β in Set.Icc (-radius q) (radius q), ref q β * frequency n (β : Circle)
  have hArc (a : ℕ) : (∫ θ, (A q a).indicator (g q a) θ ∂circleMeasure) =
      frequency n (rationalPoint q a) * L := by
    rw [integral_indicator (hA q a),
      show A q a = centeredArc (rationalPoint q a) (radius q) from rfl,
      (hChart q a hq).2, ← integral_const_mul]
    refine integral_congr_ae ((ae_restrict_mem measurableSet_Icc).mono fun β hβ => ?_)
    have hadd : frequency n (rationalPoint q a + (β : Circle)) =
        frequency n (rationalPoint q a) * frequency n (β : Circle) := by
      simp only [frequency, fourier_apply, smul_add, AddCircle.toCircle_add, _root_.Circle.coe_mul]
    change g q a (rationalPoint q a + (β : Circle)) =
      frequency n (rationalPoint q a) * (ref q β * frequency n (β : Circle))
    rw [hlocal q a hq β (abs_le.mpr hβ), hadd]
    ring
  calc
    _ = ∑ a ∈ reducedNumerators q, frequency n (rationalPoint q a) * L :=
      Finset.sum_congr rfl fun a _ => hArc a
    _ = _ := by
      rw [← Finset.sum_mul, sum_reducedNumerators_frequency, show n = -(N : ℤ) from rfl,
        TauCeti.ramanujanSum_neg]

end LeanGoldbach
