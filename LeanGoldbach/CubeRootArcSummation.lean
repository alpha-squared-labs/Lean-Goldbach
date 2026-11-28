/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcPartition

/-! Summation of uniform arc estimates over the actual dyadic boxes. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach
/-- The squared arc error of a signal is integrable on each frequency band under the stated arc hypotheses. -/
private theorem integrableOn_arcError_sq {x : Scale} (f : ArcSignal) {ε C : ℝ}
    (h : ArcBounds x (f.value x) (f.reference x) ε C) {q a : ℕ} {H : ℝ}
    (hq : 1 ≤ q) (hqX : (q : ℝ) ≤ 2 * x.X) (hH : 1 ≤ H) (ha : a ∈ reducedNumerators q) :
    IntegrableOn (fun β => ‖arcError (f.value x) (f.reference x) q a β‖ ^ 2) (arcBand x H) := by
  have hFinite : volume (arcBand x H) ≠ ⊤ :=
    ne_top_of_le_ne_top (by simp [Real.volume_Icc] : volume (Set.Icc (-1 : ℝ) 1) ≠ ⊤)
      (measure_mono fun _ hβ => abs_le.mp hβ.1)
  have hPoint : Continuous (arcPoint q a) :=
    continuous_const.add (AddCircle.continuous_mk' 1)
  have hMeas :=
    (((f.continuous_value x).measurable.comp hPoint.measurable).sub (f.measurable_reference x q)).norm.pow_const 2
  apply (integrableOn_const (C := C * x.X ^ (1 + ε) * q * H) hFinite).mono' hMeas.aestronglyMeasurable
  refine (ae_restrict_mem (measurableSet_arcBand x H)).mono ?_
  intro β hβ
  rw [Real.norm_of_nonneg (sq_nonneg _)]
  exact (h q H hq hqX hH).2.1 a ha β hβ

/-- A finite sum of arc estimates costs the square of the number of signals,
including in the sum of the local mean squares. -/
theorem ArcBounds.finsetSum {ι : Type*} (x : Scale) (I : Finset ι) (f : ι → ArcSignal)
    {ε C : ℝ} (hC : 0 ≤ C) (h : ∀ i ∈ I, ArcBounds x ((f i).value x) ((f i).reference x) ε C) :
    ArcBounds x ((ArcSignal.finsetSum I f).value x) ((ArcSignal.finsetSum I f).reference x)
      ε ((I.card : ℝ) ^ 2 * C) := by
  intro q H hq hqX hH
  let d : ℝ := I.card
  have hd : 0 ≤ d := Nat.cast_nonneg _
  have hX : 0 < x.X := by linarith [x.two_le]
  have hd₂ : d ≤ d ^ 2 := by
    rcases I.card.eq_zero_or_pos with hz | hz
    · simp [d, hz]
    · have hd₁ : 1 ≤ d := by dsimp only [d]; exact_mod_cast hz
      rw [pow_two]
      exact le_mul_of_one_le_right hd hd₁
  let E (i : ι) (a : ℕ) (β : ℝ) := arcError (f i |>.value x) (f i |>.reference x) q a β
  have hSum (a : ℕ) (β : ℝ) :
      arcError ((ArcSignal.finsetSum I f).value x) ((ArcSignal.finsetSum I f).reference x) q a β =
        ∑ i ∈ I, E i a β := by
    simp only [arcError, ArcSignal.finsetSum, E, Finset.sum_sub_distrib]
  have hSquare (a : ℕ) (β : ℝ) :
      ‖arcError ((ArcSignal.finsetSum I f).value x) ((ArcSignal.finsetSum I f).reference x) q a β‖ ^ 2 ≤
        d * ∑ i ∈ I, ‖E i a β‖ ^ 2 := by
    rw [hSum]
    refine (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le I _) 2).trans ?_
    simpa only [mul_one, one_mul, one_pow, sum_const, nsmul_eq_mul, mul_comm, d] using
      Finset.sum_mul_sq_le_sq_mul_sq I (fun i => ‖E i a β‖) (fun _ => (1 : ℝ))
  refine ⟨?_, ?_, ?_⟩
  · intro β hβ
    change ‖∑ i ∈ I, (f i).reference x q β‖ ≤ _
    calc
      _ ≤ ∑ _ ∈ I, C * x.X ^ (1 + ε) / ((q : ℝ) * H) :=
        (norm_sum_le I _).trans (sum_le_sum (fun i hi => (h i hi q H hq hqX hH).1 β hβ))
      _ = d * (C * x.X ^ (1 + ε) / ((q : ℝ) * H)) := by rw [sum_const, nsmul_eq_mul]
      _ ≤ d ^ 2 * (C * x.X ^ (1 + ε) / ((q : ℝ) * H)) :=
        mul_le_mul_of_nonneg_right hd₂ (by positivity)
      _ = _ := by dsimp only [d]; ring
  · intro a ha β hβ
    calc
      _ ≤ d * ∑ i ∈ I, ‖E i a β‖ ^ 2 := hSquare a β
      _ ≤ d * ∑ _ ∈ I, C * x.X ^ (1 + ε) * q * H :=
        mul_le_mul_of_nonneg_left
          (sum_le_sum (fun i hi => (h i hi q H hq hqX hH).2.1 a ha β hβ)) hd
      _ = _ := by rw [sum_const, nsmul_eq_mul]; dsimp only [d]; ring
  · have hInt (a : ℕ) (ha : a ∈ reducedNumerators q) (i : ι) (hi : i ∈ I) :
        IntegrableOn (fun β => ‖E i a β‖ ^ 2) (arcBand x H) :=
      integrableOn_arcError_sq (f i) (h i hi) hq hqX hH ha
    have hAverage (a : ℕ) (ha : a ∈ reducedNumerators q) :
        (∫ β in arcBand x H,
          ‖arcError ((ArcSignal.finsetSum I f).value x) ((ArcSignal.finsetSum I f).reference x) q a β‖ ^ 2) ≤
            d * ∑ i ∈ I, ∫ β in arcBand x H, ‖E i a β‖ ^ 2 := by
      rw [← integral_finsetSum I (fun i hi => hInt a ha i hi), ← integral_const_mul]
      exact integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ => sq_nonneg _)
        ((integrable_finsetSum I (fun i hi => hInt a ha i hi)).const_mul d)
        (Filter.Eventually.of_forall (hSquare a))
    calc
      _ ≤ ∑ a ∈ reducedNumerators q, d * ∑ i ∈ I, ∫ β in arcBand x H, ‖E i a β‖ ^ 2 :=
        sum_le_sum hAverage
      _ = d * ∑ i ∈ I, ∑ a ∈ reducedNumerators q, ∫ β in arcBand x H, ‖E i a β‖ ^ 2 := by
        rw [← mul_sum, sum_comm]
      _ ≤ d * ∑ _ ∈ I, C * x.X ^ ε * q * H :=
        mul_le_mul_of_nonneg_left (sum_le_sum (fun i hi => (h i hi q H hq hqX hH).2.2)) hd
      _ = _ := by rw [sum_const, nsmul_eq_mul]; dsimp only [d]; ring
/-- Absorb the power cost of counting a finite family into its arc-bound loss exponent. -/
theorem ArcBounds.absorb_count {x : Scale} {f : Circle → ℂ} {ref : ℕ → ℝ → ℂ}
    {ε γ C D : ℝ} (h : ArcBounds x f ref ε C) (hCount : C ≤ D * x.X ^ γ) :
    ArcBounds x f ref (ε + γ) D := by
  intro q H hq hqX hH
  have hX : 0 < x.X := by linarith [x.two_le]
  have hq₀ : 0 ≤ (q : ℝ) := Nat.cast_nonneg _
  have hH₀ : 0 ≤ H := zero_le_one.trans hH
  have hNorm (s : ℝ) : C * x.X ^ s ≤ D * x.X ^ (s + γ) := by
    calc
      _ ≤ D * x.X ^ γ * x.X ^ s := mul_le_mul_of_nonneg_right hCount (Real.rpow_nonneg hX.le _)
      _ = _ := by rw [Real.rpow_add hX]; ring
  obtain ⟨hRef, hErr, hInt⟩ := h q H hq hqX hH
  refine ⟨fun β hβ => (hRef β hβ).trans ?_, fun a ha β hβ => (hErr a ha β hβ).trans ?_, hInt.trans ?_⟩
  · rw [← add_assoc]
    exact div_le_div_of_nonneg_right (hNorm _) (mul_nonneg hq₀ hH₀)
  · rw [← add_assoc]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (hNorm _) hq₀) hH₀
  · exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (hNorm _) hq₀) hH₀
/-- A finite sum of signals satisfying arc bounds again satisfies arc bounds. -/
theorem ArcSignal.HasArcBounds.finsetSum {ι : Type*} (I : Finset ι) (f : ι → ArcSignal)
    (h : ∀ i ∈ I, (f i).HasArcBounds) : (ArcSignal.finsetSum I f).HasArcBounds := by
  classical
  intro η hη
  have hData (i : I) := h i.1 i.2 η hη
  choose C Y hC hY hArc using hData
  let B := 1 + ∑ i : I, C i
  let Z := 2 + ∑ i : I, Y i
  have hB : 0 < B := (zero_lt_one.trans_le
    (le_add_of_nonneg_right (Finset.sum_nonneg fun i _ => (hC i).le)))
  have hZ : 2 ≤ Z := le_add_of_nonneg_right (Finset.sum_nonneg fun i _ => zero_le_two.trans (hY i))
  let D := ((I.card : ℝ) ^ 2 + 1) * B
  refine ⟨D, Z, by dsimp only [D]; positivity, hZ, fun x hx => ?_⟩
  have hUniform (i : ι) (hi : i ∈ I) : ArcBounds x ((f i).value x) ((f i).reference x) η B := by
    let j : I := ⟨i, hi⟩
    have hLower : Y j ≤ Z :=
      (Finset.single_le_sum (fun l _ => zero_le_two.trans (hY l)) (mem_univ j)).trans
        (le_add_of_nonneg_left zero_le_two)
    have hUpper : C j ≤ B :=
      (Finset.single_le_sum (fun l _ => (hC l).le) (mem_univ j)).trans
        (le_add_of_nonneg_left zero_le_one)
    simpa only [add_zero] using (hArc j x (hLower.trans hx)).absorb_count
      (γ := 0) (D := B) (by simpa only [Real.rpow_zero, mul_one] using hUpper)
  have hBD : (I.card : ℝ) ^ 2 * B ≤ D := mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) hB.le
  simpa only [add_zero] using (ArcBounds.finsetSum x I f hB.le hUniform).absorb_count
    (γ := 0) (D := D) (by simpa only [Real.rpow_zero, mul_one] using hBD)
/-- Pass the component arc bounds to both factors of every cross term selected by the comparison. -/
theorem CubeRootComparison.cross_hasArcBounds {ι κ : Type*} (m : CubeRootComparison ι κ)
    (hPos : ∀ i ∈ m.positiveModes, (m.positive i).HasArcBounds ∧ (m.positiveCompensation i).HasArcBounds)
    (hNeg : ∀ j ∈ m.negativeModes, (m.negative j).HasArcBounds ∧ (m.negativeCompensation j).HasArcBounds)
    (hPosBoundary : m.positiveBoundary.HasArcBounds) (hNegBoundary : m.negativeBoundary.HasArcBounds) :
    ∀ k ∈ m.crossIndices, (m.crossFactors k).1.HasArcBounds ∧ (m.crossFactors k).2.HasArcBounds := by
  rintro (⟨i, j⟩ | b) h
  · have hm : i ∈ m.positiveModes ∧ j ∈ m.negativeModes := by
      simpa only [CubeRootComparison.crossIndices, Finset.inl_mem_disjSum, Finset.mem_product] using h
    change (m.crossPair i j).1.HasArcBounds ∧ (m.crossPair i j).2.HasArcBounds
    unfold CubeRootComparison.crossPair
    split_ifs
    · exact ⟨(hPos i hm.1).2, (hNeg j hm.2).1⟩
    · exact ⟨(hNeg j hm.2).2, (hPos i hm.1).1⟩
  · cases b
    · exact ⟨ArcSignal.HasArcBounds.finsetSum _ _ (fun i hi => (hPos i hi).2), hNegBoundary⟩
    · exact ⟨ArcSignal.HasArcBounds.finsetSum _ _ (fun j hj => (hNeg j hj).2), hPosBoundary⟩
/-- Index a logarithmic box by its arity, prime-power exponents and vector of dyadic levels. -/
abbrev CubeRootLogBoxIndex := Σ k : ℕ, Σ _ : Fin k → ℕ, Fin k → ℕ
/-- Finite set of admissible logarithmic boxes over the permitted arities, exponents and dyadic levels. -/
def cubeRootLogBoxes (x : Scale) : Finset CubeRootLogBoxIndex :=
  (Icc 1 groupedMaxAtoms).sigma fun k =>
    (roughExponents k groupedMaxAtoms).sigma fun _ => cubeRootDyadicBoxes x k
/-- Bundle the exponential sum and local reference for one logarithmic dyadic box as an arc signal. -/
def cubeRootLogBoxSignal {c : CubeRootCase} (p : CubeRootParameters c) (b : CubeRootLogBoxIndex) :
    ArcSignal where
  value x := cubeRootLogBoxValue x p b.2.1 b.2.2
  reference x := cubeRootLogBoxReference x p b.2.1 b.2.2
  continuous_value x := by
    unfold cubeRootLogBoxValue cubeRootLogTupleValue
    apply continuous_finsetSum
    intro a _
    exact (continuous_const.mul (fourier _).continuous).mul continuous_const
  measurable_reference x q :=
    measurable_cubeRootWeightedTupleReference x _ b.2.1 ((measurable_cubeRootLogTupleWeight x p _).mul
      (continuous_cubeRootDyadicWeight b.2.2).measurable) q
/-- The number of logarithmic boxes grows at most as a fixed power of log X. -/
private theorem exists_cubeRootLogBoxes_count :
    ∃ A : ℝ, 0 < A ∧ ∀ x : Scale,
      ((cubeRootLogBoxes x).card : ℝ) ≤ A * x.log ^ groupedMaxAtoms := by
  let M := groupedMaxAtoms
  let D := 3 / Real.log 2 + 2
  have hM : 0 < M := by norm_num [M, groupedMaxAtoms]
  have hD : 1 ≤ D := by dsimp only [D]; linarith [div_pos (by norm_num : (0 : ℝ) < 3) (Real.log_pos (by norm_num : (1 : ℝ) < 2))]
  refine ⟨(M : ℝ) * (M : ℝ) ^ M * D ^ M, by positivity, ?_⟩
  intro x
  have hLog : 1 ≤ x.log := by
    have h4 : 1 ≤ Real.log 4 := by
      rw [show (4 : ℝ) = 2 ^ (2 : ℕ) by norm_num, Real.log_pow]
      norm_num only [Nat.cast_ofNat]
      linarith [Real.log_two_gt_d9]
    exact h4.trans (Real.log_le_log (by norm_num) (by linarith [x.two_le]))
  have hBase : 1 ≤ D * x.log := one_le_mul_of_one_le_of_one_le hD hLog
  have hJ (k : ℕ) (hk : k ≤ M) : ((roughExponents k M).card : ℝ) ≤ (M : ℝ) ^ M := by
    have h := Finset.card_filter_le (s := Fintype.piFinset (fun _ : Fin k => Icc 1 M))
      (p := fun j => ∑ i, j i ≤ M)
    rw [Fintype.card_piFinset_const, Nat.card_Icc, Nat.add_sub_cancel] at h
    exact_mod_cast h.trans (Nat.pow_le_pow_right hM hk)
  have hR (k : ℕ) (hk : k ≤ M) : ((cubeRootDyadicBoxes x k).card : ℝ) ≤ (D * x.log) ^ M :=
    (card_cubeRootDyadicBoxes_le x k).trans (pow_le_pow_right₀ hBase hk)
  change (((Icc 1 M).sigma (fun k => (roughExponents k M).sigma fun _ => cubeRootDyadicBoxes x k)).card : ℝ) ≤ _
  simp only [Finset.card_sigma, Finset.sum_const, nsmul_eq_mul, Nat.cast_sum, Nat.cast_mul]
  calc
    _ ≤ ∑ _ ∈ Icc 1 M, (M : ℝ) ^ M * (D * x.log) ^ M := by
      apply sum_le_sum
      intro k hk
      exact mul_le_mul (hJ k (mem_Icc.mp hk).2) (hR k (mem_Icc.mp hk).2) (Nat.cast_nonneg _) (by positivity)
    _ = _ := by
      rw [sum_const, Nat.card_Icc, Nat.add_sub_cancel, nsmul_eq_mul, mul_pow]
      ring

/-- Sum uniform arc estimates over the same variable-scale cube-root boxes in
the discrete sum and its mixed reference. -/
theorem ArcSignal.HasArcBounds.of_cubeRootLogBoxes (F : ArcSignal) (f : CubeRootLogBoxIndex → ArcSignal)
    (hValue : ∀ x, F.value x = (ArcSignal.finsetSum (cubeRootLogBoxes x) f).value x)
    (hRef : ∀ x, F.reference x = (ArcSignal.finsetSum (cubeRootLogBoxes x) f).reference x)
    (hBox : ∀ η : ℝ, 0 < η → ∃ C Y : ℝ, 0 < C ∧ 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ b ∈ cubeRootLogBoxes x, ArcBounds x ((f b).value x) ((f b).reference x) η C) :
    F.HasArcBounds := by
  intro ε hε
  let η := ε / 3
  have hη : 0 < η := div_pos hε (by norm_num)
  obtain ⟨C, Y, hC, hY, h⟩ := hBox η hη
  obtain ⟨A, hA, hCount⟩ := exists_cubeRootLogBoxes_count
  obtain ⟨Z, _, hLog⟩ := Scale.eventually_log_pow_le_rpow groupedMaxAtoms η hη
  refine ⟨A ^ 2 * C, max Y Z, by positivity, hY.trans (le_max_left _ _), fun x hx => ?_⟩
  let I := cubeRootLogBoxes x
  have hX : 0 < x.X := by linarith [x.two_le]
  have hSize : (I.card : ℝ) ≤ A * x.X ^ η :=
    (hCount x).trans (mul_le_mul_of_nonneg_left (hLog x ((le_max_right _ _).trans hx)) hA.le)
  have hSize' : (I.card : ℝ) ^ 2 * C ≤ (A ^ 2 * C) * x.X ^ (2 * η) := by
    calc
      _ ≤ (A * x.X ^ η) ^ 2 * C :=
        mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (Nat.cast_nonneg _) hSize _) hC.le
      _ = _ := by
        rw [mul_pow, ← Real.rpow_mul_natCast hX.le, show η * ((2 : ℕ) : ℝ) = 2 * η by push_cast; ring]
        ring
  have hSum := (ArcBounds.finsetSum x I f hC.le (h x ((le_max_left _ _).trans hx))).absorb_count hSize'
  rwa [← hValue x, ← hRef x, show η + 2 * η = ε by dsimp only [η]; ring] at hSum
/-- Uniform arc bounds on dyadic boxes imply arc bounds for their full logarithmic signal. -/
theorem cubeRootLogSignal_hasArcBounds_of_dyadic {c : CubeRootCase} (p : CubeRootParameters c)
    (hBox : ∀ η : ℝ, 0 < η → ∃ C Y : ℝ, 0 < C ∧ 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ b ∈ cubeRootLogBoxes x, ArcBounds x ((cubeRootLogBoxSignal p b).value x)
        ((cubeRootLogBoxSignal p b).reference x) η C) :
    (cubeRootLogSignal p).HasArcBounds := by
  apply ArcSignal.HasArcBounds.of_cubeRootLogBoxes _ (cubeRootLogBoxSignal p) _ _ hBox
  · intro x
    funext α
    rw [cubeRootLogSignal_value_eq_dyadic_sum]
    simp only [ArcSignal.finsetSum, cubeRootLogBoxes, Finset.sum_sigma', cubeRootLogBoxSignal]
  · intro x
    funext q β
    rw [cubeRootLogSignal_reference_eq_dyadic_sum]
    simp only [ArcSignal.finsetSum, cubeRootLogBoxes, Finset.sum_sigma', cubeRootLogBoxSignal]

end LeanGoldbach
