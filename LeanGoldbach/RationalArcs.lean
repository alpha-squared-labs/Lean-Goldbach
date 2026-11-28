/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Basic
import LeanGoldbach.Vendored.TypeI

/-! Geometry of reduced rational centers on the unit circle. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach
/-- The integer Dirichlet denominator cutoff is positive. -/
theorem Scale.D_pos (x : Scale) : 0 < x.D :=
  Nat.le_floor (by simpa using Real.one_le_sqrt.mpr (by linarith [x.two_le]))
/-- The integer Dirichlet cutoff does not exceed √X. -/
theorem Scale.D_le_sqrt (x : Scale) : (x.D : ℝ) ≤ Real.sqrt x.X :=
  Nat.floor_le (Real.sqrt_nonneg _)
/-- The square root of an admissible scale is at most the scale itself. -/
theorem Scale.sqrt_le_X (x : Scale) : Real.sqrt x.X ≤ x.X := by
  calc
    _ = x.X ^ (1 / 2 : ℝ) := Real.sqrt_eq_rpow _
    _ ≤ x.X ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le (by linarith [x.two_le]) (by norm_num)
    _ = _ := Real.rpow_one _
/-- Twice the integer Dirichlet cutoff covers √X. -/
theorem Scale.sqrt_le_two_mul_D (x : Scale) : Real.sqrt x.X ≤ 2 * (x.D : ℝ) := by
  have hfloor : Real.sqrt x.X < (x.D : ℝ) + 1 := Nat.lt_floor_add_one _
  have hD : (1 : ℝ) ≤ x.D := by exact_mod_cast x.D_pos
  linarith
/-- The major-arc denominator cutoff is positive. -/
theorem Scale.Q0_pos (x : Scale) : 0 < x.Q0 :=
  Nat.le_floor (by simpa using Real.one_le_rpow (by linarith [x.two_le]) (by norm_num : (0 : ℝ) ≤ 1 / 3))
/-- The major-arc denominator cutoff lies within the Dirichlet cutoff. -/
theorem Scale.Q0_le_D (x : Scale) : x.Q0 ≤ x.D := by
  apply Nat.floor_mono
  rw [Real.sqrt_eq_rpow]
  exact Real.rpow_le_rpow_of_exponent_le (by linarith [x.two_le]) (by norm_num)
/-- Twice the rounded major-arc cutoff covers the cube root of X. -/
theorem Scale.cubeRoot_le_two_mul_Q0 (x : Scale) :
    x.X ^ (1 / 3 : ℝ) ≤ 2 * (x.Q0 : ℝ) := by
  have hfloor : x.X ^ (1 / 3 : ℝ) < (x.Q0 : ℝ) + 1 := Nat.lt_floor_add_one _
  have hQ : (1 : ℝ) ≤ x.Q0 := by exact_mod_cast x.Q0_pos
  linarith
/-- The Dirichlet radius of a positive denominator is at most one. -/
theorem Scale.dirichletRadius_le_one (x : Scale) {q : ℕ} (hq : 1 ≤ q) : x.dirichletRadius q ≤ 1 := by
  have hq' : (1 : ℝ) ≤ q := by exact_mod_cast hq
  have hD : (1 : ℝ) ≤ x.D := by exact_mod_cast x.D_pos
  apply (div_le_iff₀ (show 0 < (q : ℝ) * x.D by positivity)).mpr
  simpa only [one_mul] using one_le_mul_of_one_le_of_one_le hq' hD
/-- The Dirichlet radius is below half the circle once X ≥ 16. -/
theorem Scale.dirichletRadius_lt_half (x : Scale) (hX : 16 ≤ x.X) {q : ℕ} (hq : 1 ≤ q) :
    x.dirichletRadius q < 1 / 2 := by
  have hq' : (1 : ℝ) ≤ q := by exact_mod_cast hq
  have hD : 4 ≤ x.D := Nat.le_floor (by
    have h := Real.sqrt_le_sqrt hX
    rwa [show Real.sqrt 16 = 4 by rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]] at h)
  have hD' : (4 : ℝ) ≤ x.D := by exact_mod_cast hD
  apply (div_lt_iff₀ (show 0 < (q : ℝ) * x.D by positivity)).mpr
  linarith [mul_le_mul_of_nonneg_right hq' (Nat.cast_nonneg (α := ℝ) x.D)]
/-- Each major arc fits inside the Dirichlet arc with the same centre. -/
theorem Scale.majorRadius_le_dirichletRadius (x : Scale) {q : ℕ} (hq : 1 ≤ q) :
    x.majorRadius q ≤ x.dirichletRadius q := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hD : (0 : ℝ) < x.D := Nat.cast_pos.mpr x.D_pos
  have hQD : (x.Q0 : ℝ) * x.D ≤ x.X := calc
    _ ≤ (x.D : ℝ) ^ 2 := by rw [pow_two]; gcongr; exact_mod_cast x.Q0_le_D
    _ ≤ (Real.sqrt x.X) ^ 2 := by gcongr; exact x.D_le_sqrt
    _ = x.X := Real.sq_sqrt hX.le
  unfold majorRadius dirichletRadius
  apply (div_le_div_iff₀ (mul_pos hq' hX) (mul_pos hq' hD)).2
  calc
    _ = (q : ℝ) * ((x.Q0 : ℝ) * x.D) := by ring
    _ ≤ (q : ℝ) * x.X := mul_le_mul_of_nonneg_left hQD hq'.le
    _ = _ := by ring
/-- The point on a rational arc varies continuously with the real offset. -/
theorem continuous_arcPoint (q a : ℕ) : Continuous (arcPoint q a) :=
  continuous_const.add (AddCircle.continuous_mk' (1 : ℝ))
/-- Passing a real offset to the circle can only decrease its distance from zero. -/
theorem circle_norm_coe_le_abs (β : ℝ) : ‖(β : Circle)‖ ≤ |β| := by
  rw [← TauCeti.distInt_eq_norm]
  exact TauCeti.distInt_le_abs _
/-- Membership of one point in the arc around another is symmetric in the two points. -/
theorem mem_centeredArc_comm {α θ : Circle} {radius : ℝ} :
    α ∈ centeredArc θ radius ↔ θ ∈ centeredArc α radius := by
  have h {v w : Circle} (hv : v ∈ centeredArc w radius) : w ∈ centeredArc v radius := by
    obtain ⟨β, hβ, heq⟩ := hv
    refine ⟨-β, by simpa only [abs_neg] using hβ, ?_⟩
    rw [AddCircle.coe_neg, heq]
    abel
  exact ⟨h, h⟩
/-- Choose the representative of a circle point in (−1/2, 1/2]. -/
def circleRepresentative (θ : Circle) : ℝ :=
  (AddCircle.measurableEquivIoc (1 : ℝ) (-(1 / 2)) θ).1
/-- The centred real representative is a measurable function of the circle point. -/
theorem measurable_circleRepresentative : Measurable circleRepresentative :=
  measurable_subtype_coe.comp (AddCircle.measurableEquivIoc (1 : ℝ) (-(1 / 2))).measurable
/-- Projecting the centred representative back to the circle recovers the point. -/
@[simp] theorem coe_circleRepresentative (θ : Circle) : (circleRepresentative θ : Circle) = θ :=
  AddCircle.coe_equivIoc
/-- The absolute value of the centred representative is the circle norm. -/
theorem abs_circleRepresentative (θ : Circle) : |circleRepresentative θ| = ‖θ‖ := by
  have h := (AddCircle.measurableEquivIoc (1 : ℝ) (-(1 / 2)) θ).2
  have hr : |circleRepresentative θ| ≤ (1 : ℝ) / 2 := by
    apply abs_le.mpr
    exact ⟨h.1.le, h.2.trans_eq (by norm_num)⟩
  have heq := (AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).mpr (by simpa using hr)
  rw [coe_circleRepresentative] at heq
  exact heq.symm
/-- The arc specified by a bound on real offsets is the metric closed ball. -/
theorem centeredArc_eq_closedBall (θ : Circle) (radius : ℝ) :
    centeredArc θ radius = Metric.closedBall θ radius := by
  ext α
  rw [Metric.mem_closedBall, dist_eq_norm]
  constructor
  · rintro ⟨β, hβ, rfl⟩
    rw [add_sub_cancel_left]
    exact (circle_norm_coe_le_abs β).trans hβ
  · intro hr
    refine ⟨circleRepresentative (α - θ), (abs_circleRepresentative _).trans_le hr, ?_⟩
    rw [coe_circleRepresentative, add_sub_cancel]

/-- Integrate on a short arc using its real offset from the center. -/
theorem setIntegral_centeredArc_inter (c : Circle) (r : ℝ) (hr : r < 1 / 2)
    {S : Set Circle} (hS : MeasurableSet S) (g : Circle → ℝ) :
    (∫ θ in centeredArc c r ∩ S, g θ ∂circleMeasure) =
      ∫ β in {β : ℝ | |β| ≤ r ∧ c + (β : Circle) ∈ S}, g (c + (β : Circle)) := by
  let A := centeredArc c r ∩ S
  let I := Set.Ioc (-(1 / 2 : ℝ)) (1 / 2)
  let φ (β : ℝ) := c + (β : Circle)
  let J := {β : ℝ | |β| ≤ r ∧ φ β ∈ S}
  have hVolume : (volume : Measure Circle) = circleMeasure := by
    rw [AddCircle.volume_eq_smul_haarAddCircle]
    simp [circleMeasure]
  have hA : MeasurableSet A := by
    dsimp [A]
    rw [centeredArc_eq_closedBall]
    exact Metric.isClosed_closedBall.measurableSet.inter hS
  have hJ : MeasurableSet J := (measurableSet_le continuous_abs.measurable measurable_const).inter
    ((continuous_const.add (AddCircle.continuous_mk' (1 : ℝ))).measurable hS)
  have hJI : J ⊆ I := by
    intro β hβ
    have h := abs_lt.mp (hβ.1.trans_lt hr)
    exact ⟨h.1, h.2.le⟩
  have hmem (β : ℝ) (hβ : β ∈ I) : φ β ∈ A ↔ β ∈ J := by
    have hb : |β| ≤ 1 / 2 := abs_le.mpr ⟨hβ.1.le, hβ.2⟩
    have hnorm := (AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2 (by simpa using hb)
    change (c + (β : Circle) ∈ centeredArc c r ∧ c + (β : Circle) ∈ S) ↔
      |β| ≤ r ∧ c + (β : Circle) ∈ S
    rw [centeredArc_eq_closedBall, Metric.mem_closedBall, dist_eq_norm, add_sub_cancel_left, hnorm]
  have hIndicator : I.indicator (fun β => A.indicator g (φ β)) = J.indicator (fun β => g (φ β)) := by
    funext β
    by_cases hβ : β ∈ I
    · rw [Set.indicator_of_mem hβ]
      by_cases hβJ : β ∈ J
      · rw [Set.indicator_of_mem ((hmem β hβ).2 hβJ), Set.indicator_of_mem hβJ]
      · rw [Set.indicator_of_notMem (fun h => hβJ ((hmem β hβ).1 h)), Set.indicator_of_notMem hβJ]
    · rw [Set.indicator_of_notMem hβ, Set.indicator_of_notMem (fun h => hβ (hJI h))]
  calc
    _ = ∫ θ, A.indicator g θ ∂circleMeasure := (integral_indicator hA).symm
    _ = ∫ θ, A.indicator g (c + θ) ∂circleMeasure := by
      rw [← hVolume]
      exact ((measurePreserving_add_left volume c).integral_comp
        (Homeomorph.addLeft c).isClosedEmbedding.measurableEmbedding _).symm
    _ = ∫ β in I, A.indicator g (φ β) := by
      have h := UnitAddCircle.integral_preimage (-(1 / 2)) (fun θ => A.indicator g (c + θ))
      rw [show -(1 / 2 : ℝ) + 1 = 1 / 2 by norm_num, hVolume] at h
      exact h.symm
    _ = _ := by rw [← integral_indicator measurableSet_Ioc, hIndicator, integral_indicator hJ]
/-- Bound the integral of a nonnegative function on a finite cover by the sum of the covering integrals. -/
theorem setIntegral_finsetCover_le {α ι : Type*} [MeasurableSpace α] {μ : Measure α} {g : α → ℝ}
    {S : Set α} (hS : MeasurableSet S) (t : Finset ι) (A : ι → Set α)
    (hA : ∀ i ∈ t, MeasurableSet (A i)) (hg : ∀ i ∈ t, IntegrableOn g (A i) μ)
    (hg₀ : ∀ α, 0 ≤ g α) (hcover : ∀ α ∈ S, ∃ i ∈ t, α ∈ A i) :
    (∫ x in S, g x ∂μ) ≤ ∑ i ∈ t, ∫ x in A i, g x ∂μ := by
  classical
  have hI (i : ι) (hi : i ∈ t) : Integrable ((A i).indicator g) μ :=
    (hg i hi).integrable_indicator (hA i hi)
  have hnonneg (U : Set α) (x : α) : 0 ≤ U.indicator g x := by
    by_cases hx : x ∈ U <;> simp [hx, hg₀ x]
  have hpoint (x : α) : S.indicator g x ≤ ∑ i ∈ t, (A i).indicator g x := by
    by_cases hx : x ∈ S
    · obtain ⟨i, hi, hxi⟩ := hcover x hx
      have h := Finset.single_le_sum (f := fun j => (A j).indicator g x) (fun j _ => hnonneg (A j) x) hi
      simpa only [Set.indicator_of_mem hx, Set.indicator_of_mem hxi] using h
    · rw [Set.indicator_of_notMem hx]
      exact Finset.sum_nonneg (fun i _ => hnonneg (A i) x)
  calc
    _ = ∫ x, S.indicator g x ∂μ := (integral_indicator hS).symm
    _ ≤ ∫ x, ∑ i ∈ t, (A i).indicator g x ∂μ := integral_mono_of_nonneg
      (Filter.Eventually.of_forall (hnonneg S)) (integrable_finsetSum t hI) (Filter.Eventually.of_forall hpoint)
    _ = _ := by
      rw [integral_finsetSum t hI]
      exact Finset.sum_congr rfl (fun i hi => integral_indicator (hA i hi))

/-- Integrate on a finite family of sets with a uniform overlap bound. -/
theorem sum_setIntegral_le_of_multiplicity {α ι : Type*} [MeasurableSpace α] {μ : Measure α}
    {g : α → ℝ} (t : Finset ι) (A : ι → Set α) (U : ℕ)
    (hA : ∀ i ∈ t, MeasurableSet (A i)) (hg : Integrable g μ) (hg₀ : ∀ x, 0 ≤ g x)
    (hU : ∀ x, by classical exact (t.filter (fun i => x ∈ A i)).card ≤ U) :
    (∑ i ∈ t, ∫ x in A i, g x ∂μ) ≤ U * ∫ x, g x ∂μ := by
  classical
  have hI (i : ι) (hi : i ∈ t) : Integrable ((A i).indicator g) μ := hg.indicator (hA i hi)
  have hpoint (x : α) : (∑ i ∈ t, (A i).indicator g x) ≤ (U : ℝ) * g x := by
    calc
      _ = ∑ _ ∈ t.filter (fun i => x ∈ A i), g x := by
        rw [Finset.sum_filter]
        rfl
      _ = ((t.filter (fun i => x ∈ A i)).card : ℝ) * g x := by simp
      _ ≤ _ := mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (hU x)) (hg₀ x)
  calc
    _ = ∫ x, (∑ i ∈ t, (A i).indicator g x) ∂μ := by
      rw [integral_finsetSum t hI]
      exact Finset.sum_congr rfl (fun i hi => (integral_indicator (hA i hi)).symm)
    _ ≤ ∫ x, (U : ℝ) * g x ∂μ :=
      integral_mono (integrable_finsetSum t hI) (hg.const_mul _) hpoint
    _ = _ := integral_const_mul _ _
/-- Bound a circle integral by integrals in real offsets over a finite rational-arc cover. -/
theorem setIntegral_rationalArcCover_le (n : ℕ) (radius : ℕ → ℝ)
    (hr : ∀ q ∈ Icc 1 n, radius q < 1 / 2) {S : Set Circle} (hS : MeasurableSet S)
    {g : Circle → ℝ} (hg : Integrable g circleMeasure) (hnonneg : ∀ θ, 0 ≤ g θ)
    (hcover : ∀ θ ∈ S, ∃ q ∈ Icc 1 n, ∃ a ∈ reducedNumerators q,
      θ ∈ centeredArc (rationalPoint q a) (radius q)) :
    (∫ θ in S, g θ ∂circleMeasure) ≤ ∑ q ∈ Icc 1 n, ∑ a ∈ reducedNumerators q,
      ∫ β in {β : ℝ | |β| ≤ radius q ∧ arcPoint q a β ∈ S}, g (arcPoint q a β) := by
  let t := (Icc 1 n).sigma reducedNumerators
  let A (i : Sigma (fun _ : ℕ => ℕ)) := centeredArc (rationalPoint i.1 i.2) (radius i.1) ∩ S
  calc
    _ ≤ ∑ i ∈ t, ∫ θ in A i, g θ ∂circleMeasure := by
      refine setIntegral_finsetCover_le hS t A (fun i _ => ?_) (fun _ _ => hg.integrableOn) hnonneg ?_
      · dsimp only [A]
        rw [centeredArc_eq_closedBall]
        exact Metric.isClosed_closedBall.measurableSet.inter hS
      · intro θ hθ
        obtain ⟨q, hq, a, ha, h⟩ := hcover θ hθ
        exact ⟨⟨q, a⟩, Finset.mem_sigma.mpr ⟨hq, ha⟩, h, hθ⟩
    _ = _ := by
      dsimp only [t]
      rw [Finset.sum_sigma']
      refine Finset.sum_congr rfl (fun i hi => ?_)
      exact setIntegral_centeredArc_inter (rationalPoint i.1 i.2) (radius i.1)
        (hr i.1 (Finset.mem_sigma.mp hi).1) hS g
/-- The union of the major arcs is measurable. -/
theorem Scale.measurableSet_majorArcs (x : Scale) : MeasurableSet x.majorArcs := by
  rw [show x.majorArcs = ⋃ q ∈ Icc 1 x.Q0, ⋃ a ∈ reducedNumerators q,
        centeredArc (rationalPoint q a) (x.majorRadius q) by
    ext θ
    simp [Scale.majorArcs]]
  refine Finset.measurableSet_biUnion _ (fun q _ => Finset.measurableSet_biUnion _ (fun a _ => ?_))
  rw [centeredArc_eq_closedBall]
  exact Metric.isClosed_closedBall.measurableSet
/-- The local reference assembled from measurable profiles on short arcs is measurable. -/
theorem measurable_piecewiseReference (bound : ℕ) (radius : ℕ → ℝ) (ref : ℕ → ℝ → ℂ)
    (hradius : ∀ q ∈ Icc 1 bound, radius q < 1 / 2) (href : ∀ q, Measurable (ref q)) :
    Measurable (piecewiseReference bound radius ref) := by
  classical
  have hf (q a : ℕ) (hq : q ∈ Icc 1 bound) :
      (fun θ => if h : ∃ β : ℝ, |β| ≤ radius q ∧ θ = arcPoint q a β
        then ref q (Classical.choose h) else 0) =
      (centeredArc (rationalPoint q a) (radius q)).indicator
        (fun θ => ref q (circleRepresentative (θ - rationalPoint q a))) := by
    funext θ
    by_cases h : ∃ β : ℝ, |β| ≤ radius q ∧ θ = arcPoint q a β
    · have hb := Classical.choose_spec h
      have hmem : θ ∈ centeredArc (rationalPoint q a) (radius q) := h
      have hchoose : |Classical.choose h| < 1 / 2 := hb.1.trans_lt (hradius q hq)
      have hβ : (Classical.choose h) ∈ Set.Ioc (-(1 / 2 : ℝ)) (-(1 / 2) + 1) := by
        obtain ⟨h₁, h₂⟩ := abs_lt.mp hchoose
        exact ⟨h₁, h₂.le.trans_eq (by norm_num)⟩
      have hθ : θ - rationalPoint q a = ((Classical.choose h : ℝ) : Circle) := by
        conv_lhs => rw [hb.2, arcPoint, add_sub_cancel_left]
      have hrep : circleRepresentative (θ - rationalPoint q a) = Classical.choose h := by
        rw [hθ]
        exact congrArg Subtype.val (AddCircle.equivIoc_coe_eq hβ)
      rw [Set.indicator_of_mem hmem, hrep, dite_eq_left h]
    · have hmem : θ ∉ centeredArc (rationalPoint q a) (radius q) := h
      rw [Set.indicator_of_notMem hmem, dite_eq_right h]
  unfold piecewiseReference
  apply Finset.measurable_sum
  intro q hq
  apply Finset.measurable_sum
  intro a _
  rw [hf q a hq]
  apply ((href q).comp (measurable_circleRepresentative.comp (measurable_id.sub measurable_const))).indicator
  rw [centeredArc_eq_closedBall]
  exact Metric.isClosed_closedBall.measurableSet
/-- If two shifted points coincide, their circle distance is bounded by the difference of their real offsets. -/
theorem norm_sub_le_abs_sub_of_add_eq {v w : Circle} {β γ : ℝ}
    (h : v + (β : Circle) = w + (γ : Circle)) : ‖v - w‖ ≤ |γ - β| := by
  have heq : v - w = ((γ - β : ℝ) : Circle) := by
    rw [AddCircle.coe_sub]
    calc
      v - w = (v + (β : Circle)) - (w + (β : Circle)) := by abel
      _ = _ := by rw [h]; abel
  rw [heq]
  exact circle_norm_coe_le_abs _
/-- Count points separated by at least one in the real interval [−k,k]. -/
theorem card_le_of_separated_real {ι : Type*} (indices : Finset ι) (u : ι → ℝ) (k : ℕ)
    (hbound : ∀ i ∈ indices, |u i| ≤ k)
    (hsep : ∀ i ∈ indices, ∀ j ∈ indices, i ≠ j → 1 ≤ |u i - u j|) :
    indices.card ≤ 2 * k + 1 := by
  let floors : Finset ℤ := Icc (-(k : ℤ)) (k : ℤ)
  have hcard : floors.card = 2 * k + 1 := by
    dsimp [floors]
    rw [Int.card_Icc]
    omega
  rw [← hcard]
  apply Finset.card_le_card_of_injOn (fun i => ⌊u i⌋)
  · intro i hi
    obtain ⟨hlo, hhi⟩ := abs_le.mp (hbound i hi)
    change ⌊u i⌋ ∈ Icc (-(k : ℤ)) (k : ℤ)
    refine Finset.mem_Icc.mpr ⟨Int.le_floor.mpr (by simpa using hlo), ?_⟩
    exact Int.floor_le_iff.mpr (by push_cast; linarith)
  · intro i hi j hj heq
    by_contra hne
    have h₁ := Int.floor_le (u i)
    have h₂ := Int.lt_floor_add_one (u i)
    have h₃ := Int.floor_le (u j)
    have h₄ := Int.lt_floor_add_one (u j)
    change ⌊u i⌋ = ⌊u j⌋ at heq
    rw [heq] at h₁ h₂
    exact (not_lt_of_ge (hsep i hi j hj hne)) (abs_lt.mpr ⟨by linarith, by linarith⟩)
/-- Bound the distance between two real offsets by the sum of their absolute values. -/
private theorem abs_sub_bound (β γ : ℝ) : |β - γ| ≤ |β| + |γ| := by
  simpa only [sub_eq_add_neg, abs_neg] using abs_add_le β (-γ)
/-- Every circle point has a reduced Dirichlet approximant with denominator at most D. -/
theorem dirichletArcs_cover (x : Scale) (θ : Circle) :
    ∃ q ∈ Icc 1 x.D, ∃ a ∈ reducedNumerators q, ∃ β : ℝ,
      |β| ≤ x.dirichletRadius q ∧ θ = arcPoint q a β := by
  obtain ⟨t, ht⟩ := QuotientAddGroup.mk_surjective θ
  obtain ⟨r, hr, hden⟩ := Real.exists_rat_abs_sub_le_and_den_le t x.D_pos
  let q := r.den
  let rem := r.num % (q : ℤ)
  let a := rem.toNat
  have hq : 0 < q := Rat.pos r
  have hqz : 0 < (q : ℤ) := by exact_mod_cast hq
  have hrem₀ : 0 ≤ rem := Int.emod_nonneg _ hqz.ne'
  have ha : (a : ℤ) = rem := Int.toNat_of_nonneg hrem₀
  have ha_lt : a < q := by
    have h := Int.emod_lt_of_pos r.num hqz
    change rem < (q : ℤ) at h
    rw [← ha] at h
    exact_mod_cast h
  have ha_coprime : a.Coprime q := by
    change a.gcd q = 1
    rw [← Int.gcd_natCast_natCast, ha, show rem = r.num % (q : ℤ) by rfl, Int.gcd_emod, Int.gcd_def]
    simpa only [Int.natAbs_natCast, q] using r.reduced
  refine ⟨q, Finset.mem_Icc.mpr ⟨hq, hden⟩, a,
    Finset.mem_filter.mpr ⟨Finset.mem_range.mpr ha_lt, ha_coprime⟩, t - (r : ℝ), ?_, ?_⟩
  · refine hr.trans ?_
    unfold Scale.dirichletRadius
    have hqR : 0 < (q : ℝ) := by exact_mod_cast hq
    have hDR : 0 < (x.D : ℝ) := by exact_mod_cast x.D_pos
    apply one_div_le_one_div_of_le (mul_pos hqR hDR)
    change (q : ℝ) * x.D ≤ ((x.D : ℝ) + 1) * q
    nlinarith
  · have hR : (r : ℝ) - (a : ℝ) / q = ((r.num / (q : ℤ)) : ℤ) := by
      have hdecomp : (a : ℤ) + (q : ℤ) * (r.num / (q : ℤ)) = r.num := by
        rw [ha]
        exact Int.emod_add_mul_ediv r.num (q : ℤ)
      have hdecompR : (a : ℝ) + (q : ℝ) * ((r.num / (q : ℤ) : ℤ) : ℝ) = (r.num : ℝ) := by
        exact_mod_cast hdecomp
      rw [Rat.cast_def]
      change (r.num : ℝ) / q - (a : ℝ) / q = _
      have hne : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
      field_simp
      linarith
    have hcenter : ((r : ℝ) : Circle) = rationalPoint q a := by
      apply sub_eq_zero.mp
      change ((r : ℝ) : Circle) - (((a : ℝ) / q : ℝ) : Circle) = 0
      rw [← AddCircle.coe_sub]
      exact (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨_, by rw [hR, zsmul_eq_mul, mul_one]⟩
    change ((t : ℝ) : Circle) = _ at ht
    rw [← ht, arcPoint, ← hcenter, ← AddCircle.coe_add]
    congr 1
    ring
/-- Distinct reduced fractions are separated on the circle by at least the reciprocal denominator product. -/
theorem reducedCenters_gap {q q' a a' : ℕ}
    (hq : 0 < q) (hq' : 0 < q') (ha : a ∈ reducedNumerators q) (ha' : a' ∈ reducedNumerators q')
    (hne : q ≠ q' ∨ a ≠ a') :
    1 / ((q : ℝ) * q') ≤ ‖rationalPoint q a - rationalPoint q' a'‖ := by
  obtain ⟨ha_range, ha_coprime⟩ := Finset.mem_filter.mp ha
  obtain ⟨ha'_range, ha'_coprime⟩ := Finset.mem_filter.mp ha'
  have ha_lt := Finset.mem_range.mp ha_range
  have ha'_lt := Finset.mem_range.mp ha'_range
  let k : ℤ := (a : ℤ) * q' - (a' : ℤ) * q
  have hmod : ¬ ((q * q' : ℕ) : ℤ) ∣ k := by
    intro h
    have hlt : |k| < ((q * q' : ℕ) : ℤ) := by
      have ha_mul : (a : ℤ) * q' < (q : ℤ) * q' := by
        exact_mod_cast Nat.mul_lt_mul_of_pos_right ha_lt hq'
      have ha'_mul : (a' : ℤ) * q < (q' : ℤ) * q := by
        exact_mod_cast Nat.mul_lt_mul_of_pos_right ha'_lt hq
      have ha_nn : 0 ≤ (a : ℤ) * q' := by positivity
      have ha'_nn : 0 ≤ (a' : ℤ) * q := by positivity
      rw [abs_lt, Nat.cast_mul]
      change -((q : ℤ) * q') < (a : ℤ) * q' - (a' : ℤ) * q ∧
        (a : ℤ) * q' - (a' : ℤ) * q < (q : ℤ) * q'
      rw [mul_comm (q' : ℤ) (q : ℤ)] at ha'_mul
      constructor <;> omega
    have hk : k = 0 := by
      by_contra hne
      exact (not_le_of_gt hlt) (Int.le_abs_of_dvd hne h)
    have hprod : a * q' = a' * q := by
      have h := sub_eq_zero.mp hk
      exact_mod_cast h
    have hqq' : q ∣ q' := ha_coprime.symm.dvd_of_dvd_mul_left
      (hprod ▸ dvd_mul_left q a')
    have hq'q : q' ∣ q := ha'_coprime.symm.dvd_of_dvd_mul_left
      (hprod.symm ▸ dvd_mul_left q' a)
    have heq := Nat.dvd_antisymm hqq' hq'q
    subst q'
    rcases hne with hd | ha
    · exact hd rfl
    · exact ha (Nat.mul_right_cancel hq hprod)
  have hreal : (a : ℝ) / q - (a' : ℝ) / q' = (k : ℝ) / ((q * q' : ℕ) : ℝ) := by
    have hqR : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
    have hq'R : (q' : ℝ) ≠ 0 := by exact_mod_cast hq'.ne'
    dsimp [k]
    push_cast
    field_simp
  have hdist := TauCeti.one_div_le_distInt_intCast_div hmod
  rw [rationalPoint, rationalPoint, ← AddCircle.coe_sub, hreal, ← TauCeti.distInt_eq_norm]
  simpa only [Nat.cast_mul] using hdist
/-- Reducing the numerator modulo a positive denominator preserves the circle point. -/
theorem rationalPoint_mod (q a : ℕ) (hq : 0 < q) : rationalPoint q a = rationalPoint q (a % q) := by
  have hqR : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
  have hadd : ((a % q : ℕ) : ℝ) + (q : ℝ) * (a / q : ℕ) = (a : ℝ) := by
    exact_mod_cast Nat.mod_add_div a q
  have hdiff : (a : ℝ) / q - (a % q : ℕ) / (q : ℝ) = (a / q : ℕ) := by
    field_simp
    linarith
  apply sub_eq_zero.mp
  change (((a : ℝ) / q : ℝ) : Circle) - ((((a % q : ℕ) : ℝ) / q : ℝ) : Circle) = 0
  rw [← AddCircle.coe_sub, hdiff]
  apply (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr
  refine ⟨((a / q : ℕ) : ℤ), ?_⟩
  rw [zsmul_eq_mul, mul_one, Int.cast_natCast]
/-- Multiplication by a divisor folds a reduced rational point to the reduced point with the corresponding smaller denominator. -/
theorem reducedPoint_nsmul {q r a : ℕ} (hq : 0 < q) (hr : 0 < r) (hd : r ∣ q)
    (ha : a ∈ reducedNumerators q) :
    a % (q / r) ∈ reducedNumerators (q / r) ∧
      r • rationalPoint q a = rationalPoint (q / r) (a % (q / r)) := by
  have hqr : 0 < q / r := Nat.div_pos (Nat.le_of_dvd hq hd) hr
  have hc := (Finset.mem_filter.mp ha).2.of_dvd_right (Nat.div_dvd_of_dvd hd)
  refine ⟨Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.mod_lt _ hqr), ?_⟩, ?_⟩
  · exact (ZMod.coprime_mod_iff_coprime ..).mpr hc
  · rw [← rationalPoint_mod _ _ hqr]
    have heq : (q / r : ℕ) * r = q := Nat.div_mul_cancel hd
    have heqR : ((q / r : ℕ) : ℝ) * (r : ℝ) = (q : ℝ) := by exact_mod_cast heq
    have hq₀ : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
    have hqr₀ : ((q / r : ℕ) : ℝ) ≠ 0 := by exact_mod_cast hqr.ne'
    rw [rationalPoint, ← AddCircle.coe_nsmul, nsmul_eq_mul, rationalPoint]
    congr 1
    field_simp
    calc
      _ = (a : ℝ) * (((q / r : ℕ) : ℝ) * (r : ℝ)) := by ring
      _ = _ := by rw [heqR]
/-- Count the Dirichlet arcs from denominators in [Q,2Q) covering a fixed point. -/
def dirichletCoverMultiplicity (x : Scale) (Q : ℝ) (θ : Circle) : ℕ := by
  classical
  let denominators : Finset ℕ := Icc 1 x.D
  exact ∑ q ∈ denominators.filter (fun q : ℕ => Q ≤ (q : ℝ) ∧ (q : ℝ) < 2 * Q),
    ((reducedNumerators q).filter
      (fun a => θ ∈ centeredArc (rationalPoint q a) (x.dirichletRadius q))).card
/-- A dyadic denominator block has uniformly bounded covering multiplicity. -/
theorem dirichletArcs_blockMultiplicity :
    ∃ C : ℕ, ∀ (x : Scale) (Q : ℝ) (θ : Circle), 1 ≤ Q → Q ≤ x.D →
      dirichletCoverMultiplicity x Q θ ≤ C := by
  classical
  refine ⟨9, ?_⟩
  intro x Q θ hQ hD
  let denominators := (Icc 1 x.D).filter (fun q : ℕ => Q ≤ (q : ℝ) ∧ (q : ℝ) < 2 * Q)
  let numerators (q : ℕ) := (reducedNumerators q).filter
    (fun a => θ ∈ centeredArc (rationalPoint q a) (x.dirichletRadius q))
  let centers := denominators.sigma numerators
  have hdata : ∀ i ∈ centers, 0 < i.1 ∧ Q ≤ (i.1 : ℝ) ∧ (i.1 : ℝ) < 2 * Q ∧
      i.2 ∈ reducedNumerators i.1 ∧
      θ ∈ centeredArc (rationalPoint i.1 i.2) (x.dirichletRadius i.1) := by
    intro i hi
    obtain ⟨hq, ha⟩ := Finset.mem_sigma.mp hi
    obtain ⟨hq, hlow, hhigh⟩ := Finset.mem_filter.mp hq
    obtain ⟨ha, hθ⟩ := Finset.mem_filter.mp ha
    exact ⟨(Finset.mem_Icc.mp hq).1, hlow, hhigh, ha, hθ⟩
  have hoff (i : ↑centers) : ∃ β : ℝ, |β| ≤ x.dirichletRadius i.1.1 ∧
      θ = rationalPoint i.1.1 i.1.2 + (β : Circle) := (hdata i.1 i.2).2.2.2.2
  choose β hβ hθ using hoff
  have hQpos : 0 < Q := by linarith
  have hpack : centers.attach.card ≤ 2 * 4 + 1 := by
    apply card_le_of_separated_real _ (fun i => 4 * Q ^ 2 * β i)
    · intro i _
      have hq := (hdata i.1 i.2).2.1
      have hr : x.dirichletRadius i.1.1 ≤ 1 / Q ^ 2 := by
        apply one_div_le_one_div_of_le (by positivity)
        calc
          Q ^ 2 = Q * Q := sq _
          _ ≤ (i.1.1 : ℝ) * x.D := mul_le_mul hq hD hQpos.le (Nat.cast_nonneg _)
      rw [abs_mul, abs_of_pos (show 0 < 4 * Q ^ 2 by positivity)]
      calc
        _ ≤ (4 * Q ^ 2) * (1 / Q ^ 2) := mul_le_mul_of_nonneg_left ((hβ i).trans hr) (by positivity)
        _ = (4 : ℝ) := by field_simp
    · intro i _ j _ hne
      obtain ⟨hi, _, hiQ, hai, _⟩ := hdata i.1 i.2
      obtain ⟨hj, _, hjQ, haj, _⟩ := hdata j.1 j.2
      have hne' : i.1.1 ≠ j.1.1 ∨ i.1.2 ≠ j.1.2 := by
        by_contra! hsame
        apply hne
        apply Subtype.ext
        exact Sigma.ext hsame.1 (heq_of_eq hsame.2)
      have hgap := reducedCenters_gap hj hi haj hai (Or.imp Ne.symm Ne.symm hne')
      have hgap' : 1 / (4 * Q ^ 2) ≤ |β i - β j| := by
        refine le_trans (one_div_le_one_div_of_le (by positivity) ?_) (hgap.trans ?_)
        · calc
            (j.1.1 : ℝ) * (i.1.1 : ℝ) ≤ (2 * Q) * (2 * Q) :=
              mul_le_mul hjQ.le hiQ.le (Nat.cast_nonneg _) (by positivity)
            _ = 4 * Q ^ 2 := by ring
        · exact norm_sub_le_abs_sub_of_add_eq ((hθ j).symm.trans (hθ i))
      rw [← mul_sub, abs_mul, abs_of_pos (show 0 < 4 * Q ^ 2 by positivity), mul_comm]
      exact (div_le_iff₀ (by positivity : 0 < 4 * Q ^ 2)).mp hgap'
  change (∑ q ∈ denominators, (numerators q).card) ≤ 9
  rw [← Finset.card_sigma]
  simpa [centers] using hpack
/-- The rounded cube-root cutoff satisfies both size inequalities required to separate major arcs. -/
private theorem majorCutoff_bounds (x : Scale) (hX : 16 ≤ x.X) :
    2 * (x.Q0 : ℝ) ^ 2 < x.X ∧ 4 * (x.Q0 : ℝ) < x.X := by
  let z := x.X ^ (1 / 3 : ℝ)
  have hXX : 0 ≤ x.X := by linarith
  have hz₀ : 0 ≤ z := Real.rpow_nonneg hXX _
  have hz : z ^ (3 : ℕ) = x.X := by
    dsimp [z]
    rw [← Real.rpow_mul_natCast hXX, show (1 / 3 : ℝ) * (3 : ℕ) = 1 by norm_num, Real.rpow_one]
  have hz2 : 2 < z := by
    by_contra! hle
    have h := pow_le_pow_left₀ hz₀ hle 3
    rw [hz] at h
    linarith
  have hQz : (x.Q0 : ℝ) ≤ z := Nat.floor_le hz₀
  have hs : 2 * z ^ 2 < z ^ 3 := by
    rw [show z ^ 3 = z * z ^ 2 by ring]
    exact mul_lt_mul_of_pos_right hz2 (sq_pos_of_pos (by linarith : 0 < z))
  have h₄ : 4 * z < z ^ 3 := by
    have hsq : 4 < z ^ 2 := by nlinarith [sq_nonneg (z - 2)]
    simpa only [pow_succ] using mul_lt_mul_of_pos_right hsq (by linarith : 0 < z)
  exact ⟨(by gcongr : 2 * (x.Q0 : ℝ) ^ 2 ≤ 2 * z ^ 2).trans_lt (hs.trans_eq hz),
    (mul_le_mul_of_nonneg_left hQz (by norm_num)).trans_lt (h₄.trans_eq hz)⟩
/-- Every major arc has radius less than half the circle for X ≥ 16. -/
theorem Scale.majorRadius_lt_half (x : Scale) (hX : 16 ≤ x.X) {q : ℕ} (hq : 1 ≤ q) :
    x.majorRadius q < 1 / 2 := by
  have hX₀ : 0 < x.X := by linarith
  have hq₁ : (1 : ℝ) ≤ q := by exact_mod_cast hq
  have hqX := mul_le_mul_of_nonneg_right hq₁ hX₀.le
  apply (div_lt_iff₀ (show 0 < (q : ℝ) * x.X by positivity)).mpr
  linarith [(majorCutoff_bounds x hX).2]
/-- A major-arc point has a unique reduced denominator, numerator and real offset. -/
theorem majorArcs_unique (x : Scale) (hX : 16 ≤ x.X) (θ : Circle) (hθ : θ ∈ x.majorArcs) :
    ∃! t : ℕ × ℕ × ℝ, t.1 ∈ Icc 1 x.Q0 ∧ t.2.1 ∈ reducedNumerators t.1 ∧
      |t.2.2| ≤ x.majorRadius t.1 ∧ θ = arcPoint t.1 t.2.1 t.2.2 := by
  obtain ⟨q, hq, a, ha, β, hβ, hθ⟩ := hθ
  refine ⟨(q, a, β), ⟨hq, ha, hβ, hθ⟩, ?_⟩
  rintro ⟨q', a', β'⟩ ⟨hq', ha', hβ', hθ'⟩
  dsimp only at hq' ha' hβ' hθ'
  have hpoints : rationalPoint q a + (β : Circle) =
      rationalPoint q' a' + (β' : Circle) := hθ.symm.trans hθ'
  have hqR : 0 < (q : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hq).1
  have hq'R : 0 < (q' : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hq').1
  have hXX : 0 < x.X := by linarith
  obtain ⟨hc₂, hc₄⟩ := majorCutoff_bounds x hX
  have hnorm : ‖rationalPoint q a - rationalPoint q' a'‖ ≤ |β| + |β'| := by
    exact (norm_sub_le_abs_sub_of_add_eq hpoints).trans
      (by simpa only [add_comm] using abs_sub_bound β' β)
  have hsame : q = q' ∧ a = a' := by
    by_contra hne
    have hgap := reducedCenters_gap (Finset.mem_Icc.mp hq).1 (Finset.mem_Icc.mp hq').1 ha ha'
      (not_and_or.mp hne)
    have hle := hgap.trans (hnorm.trans (add_le_add hβ hβ'))
    have hz : (1 : ℝ) ≤ (x.Q0 : ℝ) * ((q : ℝ) + (q' : ℝ)) / x.X := calc
      _ = (1 / ((q : ℝ) * q')) * ((q : ℝ) * q') := by field_simp
      _ ≤ (x.majorRadius q + x.majorRadius q') * ((q : ℝ) * q') :=
        mul_le_mul_of_nonneg_right hle (by positivity)
      _ = _ := by unfold Scale.majorRadius; field_simp; ring
    have hqQ : (q : ℝ) ≤ x.Q0 := by exact_mod_cast (Finset.mem_Icc.mp hq).2
    have hq'Q : (q' : ℝ) ≤ x.Q0 := by exact_mod_cast (Finset.mem_Icc.mp hq').2
    have hquot : (x.Q0 : ℝ) * ((q : ℝ) + (q' : ℝ)) / x.X ≤ 2 * (x.Q0 : ℝ) ^ 2 / x.X := by
      apply div_le_div_of_nonneg_right _ hXX.le
      rw [show 2 * (x.Q0 : ℝ) ^ 2 = (x.Q0 : ℝ) * (x.Q0 + x.Q0) by ring]
      exact mul_le_mul_of_nonneg_left (add_le_add hqQ hq'Q) (Nat.cast_nonneg _)
    have hlt := (div_lt_iff₀ hXX).2 (show 2 * (x.Q0 : ℝ) ^ 2 < 1 * x.X by simpa using hc₂)
    exact (not_le_of_gt hlt) (hz.trans hquot)
  obtain ⟨rfl, rfl⟩ := hsame
  have hco : ((β' - β : ℝ) : Circle) = 0 := by
    rw [AddCircle.coe_sub, sub_eq_zero]
    exact (add_left_cancel hpoints).symm
  have hβabs : |β' - β| ≤ (1 : ℝ) / 2 := by
    have hb : x.majorRadius q ≤ (x.Q0 : ℝ) / x.X := by
      unfold Scale.majorRadius
      apply div_le_div_of_nonneg_left (Nat.cast_nonneg _) hXX
      have h1 : 1 ≤ (q : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hq).1
      nlinarith
    have hwidth : 2 * ((x.Q0 : ℝ) / x.X) < (1 : ℝ) / 2 := by
      rw [← mul_div_assoc, div_lt_iff₀ hXX]
      linarith
    exact (abs_sub_bound _ _).trans ((add_le_add (hβ'.trans hb) (hβ.trans hb)).trans
      (by linarith))
  have hzero : |β' - β| = 0 := by
    have h := (AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2 (by simpa using hβabs)
    rw [hco, norm_zero] at h
    exact h.symm
  rw [sub_eq_zero.mp (abs_eq_zero.mp hzero)]
/-- On its major arc, the piecewise reference agrees with the prescribed local profile. -/
theorem piecewiseReference_eq_of_arcPoint (x : Scale) (hX : 16 ≤ x.X) (ref : ℕ → ℝ → ℂ)
    {q a : ℕ} {β : ℝ} (hq : q ∈ Icc 1 x.Q0) (ha : a ∈ reducedNumerators q)
    (hβ : |β| ≤ x.majorRadius q) :
    piecewiseReference x.Q0 x.majorRadius ref (arcPoint q a β) = ref q β := by
  classical
  let θ := arcPoint q a β
  have hmajor : θ ∈ x.majorArcs := ⟨q, hq, a, ha, β, hβ, rfl⟩
  obtain ⟨t, _, hu⟩ := majorArcs_unique x hX θ hmajor
  have hSame (q' a' : ℕ) (β' : ℝ) (hq' : q' ∈ Icc 1 x.Q0) (ha' : a' ∈ reducedNumerators q')
      (hβ' : |β'| ≤ x.majorRadius q') (heq : θ = arcPoint q' a' β') : (q', a', β') = (q, a, β) :=
    (hu _ ⟨hq', ha', hβ', heq⟩).trans (hu _ ⟨hq, ha, hβ, rfl⟩).symm
  change piecewiseReference x.Q0 x.majorRadius ref θ = _
  unfold piecewiseReference
  rw [Finset.sum_eq_single_of_mem q hq]
  · rw [Finset.sum_eq_single_of_mem a ha]
    · have h : ∃ v : ℝ, |v| ≤ x.majorRadius q ∧ θ = arcPoint q a v := ⟨β, hβ, rfl⟩
      rw [dite_eq_left h]
      exact congrArg (ref q) (congrArg (fun p : ℕ × ℕ × ℝ => p.2.2)
        (hSame q a _ hq ha (Classical.choose_spec h).1 (Classical.choose_spec h).2))
    · intro a' ha' hne
      apply dite_eq_right
      rintro ⟨β', hβ', heq⟩
      exact hne (congrArg (fun p : ℕ × ℕ × ℝ => p.2.1) (hSame q a' β' hq ha' hβ' heq))
  · intro q' hq' hne
    apply Finset.sum_eq_zero
    intro a' ha'
    apply dite_eq_right
    rintro ⟨β', hβ', heq⟩
    exact hne (congrArg (fun p : ℕ × ℕ × ℝ => p.1) (hSame q' a' β' hq' ha' hβ' heq))
/-- On every minor-arc point the piecewise major-arc reference vanishes. -/
theorem piecewiseReference_eq_zero_of_mem_minorArcs (x : Scale) (ref : ℕ → ℝ → ℂ)
    {θ : Circle} (hθ : θ ∈ x.minorArcs) :
    piecewiseReference x.Q0 x.majorRadius ref θ = 0 := by
  classical
  unfold piecewiseReference
  apply Finset.sum_eq_zero
  intro q hq
  apply Finset.sum_eq_zero
  intro a ha
  exact dite_eq_right (fun ⟨β, hβ, heq⟩ => hθ ⟨q, hq, a, ha, β, hβ, heq⟩)

end LeanGoldbach
