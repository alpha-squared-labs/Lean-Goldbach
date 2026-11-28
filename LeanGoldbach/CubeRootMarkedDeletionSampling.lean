/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootDeletionSampling
import LeanGoldbach.CubeRootShortProductExpansion
import LeanGoldbach.CubeRootSmoothSeparation

/-! Actual marked compensation after deleting specified atom subproducts. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff FourierTransform

namespace LeanGoldbach

variable {c : CubeRootCase}
/-- Prime-power atom evaluated with the coordinate cutoff prescribed by the mark. -/
private def markedSampledAtom (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    {k : ℕ} (I : Finset (Fin k)) (i : Fin k) (n : ℕ) : ℂ :=
  cubeRootEulerAtom (cubeRootMarkedCutoff x p z I i) n
/-- Sampled weight requiring prime marked coordinates and a sufficiently long complementary block. -/
private def markedSampledWeight (x : Scale) (p : CubeRootParameters c)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) (deletion : ∀ k : ℕ, (Fin k → ℝ) → ℝ)
    {k : ℕ} (I : Finset (Fin k)) (t : Fin k → ℕ) : ℝ := by
  classical
  let a (i : Fin k) := roughAtomScale x (t i)
  exact if ∀ i ∈ I, (t i).Prime then
    mark k I a * groupedLowerCut p.gap p.upper (roughBlockScale a (univ \ I)) * deletion k a else 0

set_option maxHeartbeats 950000 in
/-- Rearrange the actual marked coefficient into bounded atom tuples while
retaining the deletion, the individual prime cutoffs and the marked labels. -/
theorem cubeRootMarkedSumOfDeletion_eq_sampledAtomWindowSums (x : Scale) (p : CubeRootParameters c) {z : ℝ}
    (hz : p.roughExponent ≤ z) (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    (deletion : ∀ k : ℕ, (Fin k → ℝ) → ℝ)
    (hCut : (x.H0 : ℝ) < (x.X ^ p.roughExponent) ^ (groupedMaxAtoms + 1)) (θ : Circle) :
    cubeRootMarkedSumOfDeletion x p z mark deletion θ =
      ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ I ∈ groupedMarkSets k .compensation,
        (k.factorial : ℂ)⁻¹ * sampledAtomWindowSum x (markedSampledAtom x p z I)
          (fun t => markedSampledWeight x p mark deletion I t) θ := by
  classical
  let W (k n : ℕ) (I : Finset (Fin k)) (t : Fin k → ℕ) :=
    (Real.log n * x.damping n * roughProductWindow x n * markedSampledWeight x p mark deletion I t) /
      (k.factorial : ℝ)
  let B (k : ℕ) (j a : Fin k → ℕ) (I : Finset (Fin k)) :=
    let t (i : Fin k) : ℝ := (a i ^ j i : ℕ)
    let e (i : Fin k) := roughAtomScale x (t i)
    let m := ∏ i, t i
    Real.log m * x.damping m * roughProductWindow x m * deletion k e / (k.factorial : ℝ) *
      cubeRootMarkedMultiplier p mark I j e *
        ∏ i, cubeRootEulerPrimePowerWeight (cubeRootMarkedCutoff x p z I i) (a i) (j i)
  let L (k n : ℕ) (I : Finset (Fin k)) := ∑ t ∈ orderedDivisorTuples k n,
    W k n I t * ∏ i, cubeRootEulerAtom (cubeRootMarkedCutoff x p z I i) (t i)
  let F (k : ℕ) (I : Finset (Fin k)) (t : Fin k → ℕ) :=
    let n := ∏ i, t i
    ((W k n I t * ∏ i, cubeRootEulerAtom (cubeRootMarkedCutoff x p z I i) (t i) : ℝ) : ℂ) * frequency n θ
  have hX₁ : 1 ≤ x.X := one_le_two.trans x.two_le
  have hy : 1 ≤ x.X ^ p.roughExponent := Real.one_le_rpow hX₁ p.roughExponent_pos.le
  have hCoeff (n : ℕ) (hn : n ≤ x.H0) : cubeRootMarkedCoefficientOfDeletion x p z mark deletion n =
      ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ I ∈ groupedMarkSets k .compensation, L k n I := by
    change (∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
      ∑ a ∈ roughAtomTuples x j n, ∑ I ∈ groupedMarkSets k .compensation, B k j a I) = _
    calc
      _ = ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
          ∑ I ∈ groupedMarkSets k .compensation, ∑ a ∈ roughAtomTuples x j n, B k j a I :=
        Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => Finset.sum_comm
      _ = ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ I ∈ groupedMarkSets k .compensation,
          ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ roughAtomTuples x j n, B k j a I :=
        Finset.sum_congr rfl fun _ _ => Finset.sum_comm
      _ = _ := by
        refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun I _ => ?_
        have hY (i : Fin k) : x.X ^ p.roughExponent ≤ cubeRootMarkedCutoff x p z I i := by
          unfold cubeRootMarkedCutoff
          split_ifs
          · exact le_rfl
          · exact Real.rpow_le_rpow_of_exponent_le hX₁ hz
        unfold L
        rw [sum_orderedDivisorTuples_eq_roughAtomTuples x hy groupedMaxAtoms k n hn
          ((Nat.cast_le.mpr hn).trans_lt hCut) (cubeRootMarkedCutoff x p z I) hY (W k n I)]
        refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun a ha => ?_
        have hPrime (i : Fin k) : (a i).Prime :=
          (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i)).2
        have hAll : (∀ i ∈ I, (a i ^ j i).Prime) ↔ ∀ i ∈ I, j i = 1 := by
          refine ⟨fun h i hi => (h i hi).eq_one_of_pow, fun h i hi => ?_⟩
          rw [h i hi, pow_one]
          exact hPrime i
        simp only [B, W, markedSampledWeight, cubeRootMarkedMultiplier, ← Nat.cast_prod, (mem_filter.mp ha).2, hAll]
        split_ifs <;> ring
  unfold cubeRootMarkedSumOfDeletion
  have hStart : (∑ n ∈ Icc 1 x.H0, (cubeRootMarkedCoefficientOfDeletion x p z mark deletion n : ℂ) * frequency n θ) =
      ∑ n ∈ Icc 1 x.H0, ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ I ∈ groupedMarkSets k .compensation,
        (L k n I : ℂ) * frequency n θ := by
    refine Finset.sum_congr rfl fun n hn => ?_
    rw [hCoeff n (mem_Icc.mp hn).2]
    simp only [Complex.ofReal_sum, Finset.sum_mul]
  rw [hStart, Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun I _ => ?_
  calc
    _ = ∑ n ∈ Icc 1 x.H0, ∑ t ∈ orderedDivisorTuples k n, F k I t := by
      refine Finset.sum_congr rfl fun n _ => ?_
      dsimp only [L]
      rw [Complex.ofReal_sum, Finset.sum_mul]
      exact Finset.sum_congr rfl fun t ht => by simp only [F, (mem_orderedDivisorTuples.mp ht).2]
    _ = ∑ t ∈ sampledAtomTuples k x.H0, F k I t := sum_orderedDivisorTuples_eq_sampledAtomTuples k x.H0 (F k I)
    _ = _ := by
      unfold sampledAtomWindowSum
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun t _ => ?_
      simp only [F, W, markedSampledAtom, div_eq_mul_inv, Complex.ofReal_mul, Complex.ofReal_inv,
        Complex.ofReal_natCast, Complex.ofReal_prod]
      ring
/-- Smooth factors times the indicated product of deletion windows have the bilinear dual-height saving. -/
private theorem hasDualHeightMeanSaving_deletionMonomial_smooth {k : ℕ} {ι : Type} (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) (J : Finset (Finset (Fin k))) (hJ : J.Nonempty)
    (I : Finset ι) (block : ι → Finset (Fin k)) (a : Scale → Fin k → ℕ → ℂ) (W : Scale → ι → ℕ → ℝ)
    (hA : ∀ x i n, ‖a x i n‖ ≤ 1)
    (hMono : ∀ x i, i ∈ I → Monotone (W x i) ∨ Antitone (W x i))
    (hW : ∀ x i, i ∈ I → ∀ n, W x i n ∈ Set.Icc 0 1)
    (mark : (Fin k → ℝ) → ℝ) (hSmooth : ContDiff ℝ ∞ mark) :
    HasDualHeightMeanSaving s (fun x θ => sampledAtomWindowSum x (a x) (fun t =>
      (∏ S ∈ J, (groupedInterval p.gap p.lower p.upper
        (roughBlockScale (fun i => roughAtomScale x (t i)) S) : ℂ)) *
      (∏ j ∈ I, (W x j (∏ i ∈ block j, t i) : ℂ)) *
      (mark (fun i => roughAtomScale x (t i)) : ℂ)) θ) := by
  let g := logWindowSchwartz mark hSmooth
  let extra (x : Scale) (t : Fin k → ℕ) : ℂ := g (WithLp.toLp 2 (fun i => roughAtomScale x (t i)))
  let A := (∫ t : EuclideanSpace ℝ (Fin k), ‖(𝓕 g) t‖) + 2
  have hSep (S : Finset (Fin k)) (x : Scale) : ∃ E : FiniteBilinearWeight (oneSideAtomTuples x.H0 S)
      (oneSideAtomTuples x.H0 (univ \ S)) (fun l r => extra x (fun i => l i * r i)), E.amplitudeSum ≤ A := by
    let u (t : Fin k → ℕ) (i : Fin k) : ℝ := t i
    have hPos {T : Finset (Fin k)} (t : Fin k → ℕ) (ht : t ∈ oneSideAtomTuples x.H0 T) (i : Fin k) : 0 < u t i :=
      Nat.cast_pos.mpr ((oneSideAtomTuples_data ht).1 i)
    obtain ⟨E, hE⟩ := exists_finiteBilinearWeight_logWindowSchwartz x g _ _ u u hPos hPos
    refine ⟨E.congr (fun l _ r _ => ?_), hE⟩
    simp only [extra, u, Nat.cast_mul]
  have hMean := hasDualHeightMeanSaving_deletionMonomial_of_separated s p hδ hσ hBilinear J hJ I block
    a W hA hMono hW extra (fun S _ => hSep S)
  refine hMean.congr fun x θ => Finset.sum_congr rfl fun t ht => ?_
  have hBound (i : Fin k) : (t i : ℝ) ∈ Set.Icc 1 (x.X * x.log ^ 2) := by
    obtain ⟨hLow, hHigh⟩ := mem_Icc.mp (Fintype.mem_piFinset.mp (mem_filter.mp ht).1 i)
    have hX : 0 ≤ x.X := by linarith [x.two_le]
    exact ⟨by exact_mod_cast hLow, (Nat.cast_le.mpr hHigh).trans (Nat.floor_le (by positivity))⟩
  have hEq : extra x t = (mark (fun i => roughAtomScale x (t i)) : ℂ) :=
    logWindowSchwartz_eq_of_frequency_support x mark hSmooth _ hBound
  simp only [hEq]
/-- Coordinate atom set to zero when a marked entry fails to be prime. -/
private def primeMarkedSampledAtom (x : Scale) (p : CubeRootParameters c) (z : ℝ) {k : ℕ}
    (I : Finset (Fin k)) (i : Fin k) (n : ℕ) : ℂ :=
  if i ∈ I ∧ ¬ n.Prime then 0 else markedSampledAtom x p z I i n
/-- A prime-restricted marked atom has norm at most one. -/
private theorem norm_primeMarkedSampledAtom_le_one (x : Scale) (p : CubeRootParameters c) (z : ℝ) {k : ℕ}
    (I : Finset (Fin k)) (i : Fin k) (n : ℕ) : ‖primeMarkedSampledAtom x p z I i n‖ ≤ 1 := by
  unfold primeMarkedSampledAtom
  split_ifs
  · simp only [norm_zero, zero_le_one]
  · exact norm_cubeRootEulerAtom_le_one _ _
/-- The product of prime-restricted atoms inserts precisely the primality tests on the selected coordinates. -/
private theorem primeMarkedSampledAtom_prod (x : Scale) (p : CubeRootParameters c) (z : ℝ) {k : ℕ}
    (I : Finset (Fin k)) (t : Fin k → ℕ) :
    (∏ i, primeMarkedSampledAtom x p z I i (t i)) =
      if ∀ i ∈ I, (t i).Prime then ∏ i, markedSampledAtom x p z I i (t i) else 0 := by
  classical
  by_cases h : ∀ i ∈ I, (t i).Prime
  · rw [ite_eq_left h]
    exact Finset.prod_congr rfl fun i _ => ite_eq_right (fun hi => hi.2 (h i hi.1))
  · rw [ite_eq_right h]
    push Not at h
    obtain ⟨i, hI, hi⟩ := h
    exact Finset.prod_eq_zero (mem_univ i) (ite_eq_left ⟨hI, hi⟩)

set_option maxHeartbeats 650000 in
/-- The deletion correction on any smooth marked compensation obeys the
bilinear sample estimate, with the original marked primality and cofactor window. -/
theorem hasDualHeightMeanSaving_cubeRootSmoothMarkedDeletion (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) {z : ℝ} (hz : p.roughExponent ≤ z)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    (hSmooth : ∀ k I, ContDiff ℝ ∞ (mark k I)) :
    HasDualHeightMeanSaving s (fun x θ => cubeRootMarkedSumOfDeletion x p z mark
      (fun _ t => cubeRootDeletionOmissionWeight p t) θ) := by
  classical
  let C {k : ℕ} (J : Finset (Finset (Fin k))) : ℂ := (-((-1 : ℝ) ^ J.card) : ℝ)
  let a (x : Scale) {k : ℕ} (I : Finset (Fin k)) := primeMarkedSampledAtom x p z I
  let W (x : Scale) (_ : Unit) (n : ℕ) := groupedLowerCut p.gap p.upper (roughAtomScale x n)
  let U (x : Scale) {k : ℕ} (I : Finset (Fin k)) (J : Finset (Finset (Fin k))) (t : Fin k → ℕ) : ℂ :=
    let b (i : Fin k) := roughAtomScale x (t i)
    (∏ S ∈ J, (groupedInterval p.gap p.lower p.upper (roughBlockScale b S) : ℂ)) *
      (W x () (∏ i ∈ univ \ I, t i) : ℂ) * (mark k I b : ℂ)
  have hShell (k : ℕ) (I : Finset (Fin k)) : HasDualHeightMeanSaving s (fun x θ =>
      sampledAtomWindowSum x (markedSampledAtom x p z I) (fun t =>
        markedSampledWeight x p mark (fun _ t => cubeRootDeletionOmissionWeight p t) I t) θ) := by
    have hMonomial (J : Finset (Finset (Fin k))) (hJ : J ∈ cubeRootDeletionCollections k) :
        HasDualHeightMeanSaving s (fun x θ => sampledAtomWindowSum x (a x I) (U x I J) θ) := by
      have hMean := hasDualHeightMeanSaving_deletionMonomial_smooth s p hδ hσ hBilinear J
        (nonempty_iff_ne_empty.mpr (mem_erase.mp hJ).1) ({()} : Finset Unit) (fun _ => univ \ I)
        (fun x => a x I) W (fun x i n => norm_primeMarkedSampledAtom_le_one x p z I i n)
        (fun x _ _ => Or.inl ((monotone_groupedLowerCut p _).comp (monotone_roughAtomScale_nat x)))
        (fun _ _ _ _ => ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩)
        _ (hSmooth k I)
      simpa only [Finset.prod_singleton, U] using hMean
    have hSum := HasDualHeightMeanSaving.finsetSum (cubeRootDeletionCollections k)
      (fun J x θ => C J * sampledAtomWindowSum x (a x I) (U x I J) θ)
      (fun J hJ => (hMonomial J hJ).const_mul (C J))
    refine hSum.congr fun x θ => ?_
    simp_rw [← sampledAtomWindowSum_const_mul, ← sampledAtomWindowSum_sum]
    refine Finset.sum_congr rfl fun t ht => ?_
    let b (i : Fin k) := roughAtomScale x (t i)
    have hPos (i : Fin k) : 0 < t i := (mem_Icc.mp (Fintype.mem_piFinset.mp (mem_filter.mp ht).1 i)).1
    have hCofactor : roughAtomScale x ((∏ i ∈ univ \ I, t i : ℕ) : ℝ) = roughBlockScale b (univ \ I) :=
      (roughBlockScale_eq_natProduct x t _ hPos).symm
    have hValue : (∑ J ∈ cubeRootDeletionCollections k, C J * U x I J t) =
        (cubeRootDeletionOmissionWeight p b : ℂ) *
          (groupedLowerCut p.gap p.upper (roughBlockScale b (univ \ I)) : ℂ) * (mark k I b : ℂ) := by
      rw [cubeRootDeletionOmissionWeight_eq_finiteProducts, Complex.ofReal_sum, Finset.sum_mul, Finset.sum_mul]
      refine Finset.sum_congr rfl fun J _ => ?_
      simp only [C, U, W, b, hCofactor, Complex.ofReal_mul, Complex.ofReal_prod]
      ring
    dsimp only [a]
    rw [hValue, primeMarkedSampledAtom_prod, markedSampledWeight]
    split_ifs
    · simp only [b, Complex.ofReal_mul]
      ring
    · simp only [Complex.ofReal_zero, mul_zero, zero_mul]
  have hSums := HasDualHeightMeanSaving.finsetSum (Icc 1 groupedMaxAtoms)
    (fun k x θ => ∑ I ∈ groupedMarkSets k .compensation, (k.factorial : ℂ)⁻¹ *
      sampledAtomWindowSum x (markedSampledAtom x p z I) (fun t =>
        markedSampledWeight x p mark (fun _ t => cubeRootDeletionOmissionWeight p t) I t) θ)
    (fun k _ => HasDualHeightMeanSaving.finsetSum (groupedMarkSets k .compensation) _
      (fun I _ => (hShell k I).const_mul _))
  obtain ⟨Y, _, hCut⟩ := p.eventually_H0_lt_roughPower le_rfl
  exact hSums.congr_eventually ⟨Y, fun x hx θ =>
    (cubeRootMarkedSumOfDeletion_eq_sampledAtomWindowSums x p hz _ _ (hCut x hx) θ).symm⟩

/-- A bounded smooth projected marker obeys the full sample mean estimate. -/
theorem hasDualHeightMeanSaving_cubeRootProjectedMarked (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) {z : ℝ} (hzLo : p.roughExponent ≤ z)
    (hzHi : z ≤ p.compensationRoughExponent) {r : ℕ} (hr : 0 < r)
    (mark : (Fin r → ℝ) → ℝ) (hSmooth : ContDiff ℝ ∞ mark) {C : ℝ} (hC : 0 ≤ C)
    (hMark : ∀ t, |mark t| ≤ C) :
    HasDualHeightMeanSaving s (fun x θ => ∑ n ∈ Icc 1 x.H0,
      (cubeRootMarkedCoefficient x p z (cubeRootProjectedMarkWeight mark) n : ℂ) * frequency n θ) :=
  cubeRootMarked_hasDualHeightMeanSaving_of_raw_and_omissions s p z (cubeRootProjectedMarkWeight mark)
    (hasDualHeightMeanSaving_cubeRootProjectedMarkedRaw s p hδ hσ hBilinear hzLo hzHi hr mark hC hMark)
    (hasDualHeightMeanSaving_cubeRootSmoothMarkedDeletion s p hδ hσ hBilinear hzLo _
      (contDiff_cubeRootProjectedMarkWeight hSmooth))
/-- Quartic atom imposing primality and the smooth upper bound on each marked coordinate. -/
private def quarticMarkedAtom (x : Scale) (p : CubeRootParameters c) (z : ℝ) {k : ℕ}
    (I : Finset (Fin k)) (i : Fin k) (n : ℕ) : ℂ :=
  if i ∈ I then if n.Prime then markedSampledAtom x p z I i n *
    (groupedLowerCut p.gap (-p.lower) (-roughAtomScale x n) : ℂ) else 0 else markedSampledAtom x p z I i n
/-- The quartic atom has norm at most one. -/
private theorem norm_quarticMarkedAtom_le_one (x : Scale) (p : CubeRootParameters c) (z : ℝ) {k : ℕ}
    (I : Finset (Fin k)) (i : Fin k) (n : ℕ) : ‖quarticMarkedAtom x p z I i n‖ ≤ 1 := by
  unfold quarticMarkedAtom
  have hA : ‖markedSampledAtom x p z I i n‖ ≤ 1 := norm_cubeRootEulerAtom_le_one _ _
  split_ifs
  · have hNonneg : 0 ≤ groupedLowerCut p.gap (-p.lower) (-roughAtomScale x n) := Real.smoothTransition.nonneg _
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hNonneg]
    exact (mul_le_of_le_one_right (norm_nonneg _) (Real.smoothTransition.le_one _)).trans hA
  · simp only [norm_zero, zero_le_one]
  · exact hA
/-- Extracts the marked-coordinate cutoff product and primality indicator from the quartic atoms. -/
private theorem quarticMarkedAtom_prod (x : Scale) (p : CubeRootParameters c) (z : ℝ) {k : ℕ}
    (I : Finset (Fin k)) (t : Fin k → ℕ) :
    (∏ i, quarticMarkedAtom x p z I i (t i)) =
      if ∀ i ∈ I, (t i).Prime then
        (∏ i, markedSampledAtom x p z I i (t i)) *
        ∏ i ∈ I, (groupedLowerCut p.gap (-p.lower) (-roughAtomScale x (t i)) : ℂ) else 0 := by
  classical
  by_cases h : ∀ i ∈ I, (t i).Prime
  · rw [ite_eq_left h]
    calc
      _ = ∏ i, markedSampledAtom x p z I i (t i) * (if i ∈ I then
          (groupedLowerCut p.gap (-p.lower) (-roughAtomScale x (t i)) : ℂ) else 1) := by
        refine Finset.prod_congr rfl fun i _ => ?_
        by_cases hi : i ∈ I
        · simp only [quarticMarkedAtom, ite_eq_left hi, ite_eq_left (h i hi)]
        · simp only [quarticMarkedAtom, ite_eq_right hi, mul_one]
      _ = _ := by rw [Finset.prod_mul_distrib, Finset.prod_ite_mem]; simp
  · rw [ite_eq_right h]
    push Not at h
    obtain ⟨i, hI, hN⟩ := h
    exact Finset.prod_eq_zero (mem_univ i) (by simp only [quarticMarkedAtom, ite_eq_left hI, ite_eq_right hN])
/-- Product of deletion factors and the marked block and cofactor windows for the quartic sampled sum. -/
private def quarticMarkedDeletionWeight (x : Scale) (p : CubeRootParameters c) {k : ℕ}
    (I : Finset (Fin k)) (J : Finset (Finset (Fin k))) (t : Fin k → ℕ) : ℂ :=
  (∏ S ∈ J, (groupedInterval p.gap p.lower p.upper (roughBlockScale (fun i => roughAtomScale x (t i)) S) : ℂ)) *
    (groupedLowerCut p.gap p.upper (roughAtomScale x ((∏ i ∈ univ \ I, t i : ℕ) : ℝ)) : ℂ) *
    (groupedLowerCut p.gap (1 / 2) (roughAtomScale x ((∏ i ∈ I, t i : ℕ) : ℝ)) : ℂ)
/-- The quartic marked deletion sum has the dual-height saving under the bilinear sampling hypotheses. -/
private theorem hasDualHeightMeanSaving_quarticMarkedDeletionWeight (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) (z : ℝ) {k : ℕ} (I : Finset (Fin k))
    (J : Finset (Finset (Fin k))) (hJ : J.Nonempty) :
    HasDualHeightMeanSaving s (fun x θ => sampledAtomWindowSum x (quarticMarkedAtom x p z I)
      (quarticMarkedDeletionWeight x p I J) θ) := by
  let B (b : Bool) := if b then I else univ \ I
  let W (x : Scale) (b : Bool) (n : ℕ) := groupedLowerCut p.gap (if b then 1 / 2 else p.upper) (roughAtomScale x n)
  have hMean := hasDualHeightMeanSaving_deletionMonomial s p hδ hσ hBilinear J hJ univ B
    (fun x => quarticMarkedAtom x p z I) W (fun x i n => norm_quarticMarkedAtom_le_one x p z I i n)
    (fun x b _ => Or.inl ((monotone_groupedLowerCut p _).comp (monotone_roughAtomScale_nat x)))
    (fun _ _ _ _ => ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩)
  exact hMean.congr fun x θ => by
    unfold sampledAtomWindowSum
    refine Finset.sum_congr rfl fun t _ => ?_
    simp only [quarticMarkedDeletionWeight, Fintype.prod_bool, B, W, Bool.false_eq_true, ite_false, ite_true]
    ring

set_option maxHeartbeats 650000 in
/-- The negative four-factor marker's actual deletion correction has a
small sample mean with the same double-height geometry. -/
theorem hasDualHeightMeanSaving_cubeRootQuarticMarkedDeletion (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) {z : ℝ} (hz : p.roughExponent ≤ z) :
    HasDualHeightMeanSaving s (fun x θ => cubeRootMarkedSumOfDeletion x p z (cubeRootQuarticMarkWeight p)
      (fun _ t => cubeRootDeletionOmissionWeight p t) θ) := by
  classical
  let C {k : ℕ} (J : Finset (Finset (Fin k))) : ℂ := (2 * (-((-1 : ℝ) ^ J.card)) : ℝ)
  have hShell (k : ℕ) (I : Finset (Fin k)) : HasDualHeightMeanSaving s (fun x θ =>
      sampledAtomWindowSum x (markedSampledAtom x p z I) (fun t =>
        markedSampledWeight x p (cubeRootQuarticMarkWeight p) (fun _ t => cubeRootDeletionOmissionWeight p t) I t) θ) := by
    by_cases hI : I.card = 2
    · have hSum := HasDualHeightMeanSaving.finsetSum (cubeRootDeletionCollections k) (fun J x θ =>
        C J * sampledAtomWindowSum x (quarticMarkedAtom x p z I) (quarticMarkedDeletionWeight x p I J) θ)
        (fun J hJ => (hasDualHeightMeanSaving_quarticMarkedDeletionWeight s p hδ hσ hBilinear z I J
          (nonempty_iff_ne_empty.mpr (mem_erase.mp hJ).1)).const_mul (C J))
      refine hSum.congr fun x θ => ?_
      simp_rw [← sampledAtomWindowSum_const_mul, ← sampledAtomWindowSum_sum]
      refine Finset.sum_congr rfl fun t ht => ?_
      let a (i : Fin k) := roughAtomScale x (t i : ℝ)
      have hPos (i : Fin k) : 0 < t i := (mem_Icc.mp (Fintype.mem_piFinset.mp (mem_filter.mp ht).1 i)).1
      let B : ℂ := groupedLowerCut p.gap p.upper (roughBlockScale a (univ \ I))
      let A : ℂ := groupedLowerCut p.gap (1 / 2) (roughBlockScale a I)
      have hEq : (∑ J ∈ cubeRootDeletionCollections k, C J * quarticMarkedDeletionWeight x p I J t) =
          2 * (cubeRootDeletionOmissionWeight p a : ℂ) * B * A := by
        rw [cubeRootDeletionOmissionWeight_eq_finiteProducts, Complex.ofReal_sum, Finset.mul_sum, Finset.sum_mul,
          Finset.sum_mul]
        refine Finset.sum_congr rfl fun J _ => ?_
        have hA : roughAtomScale x ((∏ i ∈ I, t i : ℕ) : ℝ) = roughBlockScale a I :=
          (roughBlockScale_eq_natProduct x t I hPos).symm
        have hB : roughAtomScale x ((∏ i ∈ univ \ I, t i : ℕ) : ℝ) = roughBlockScale a (univ \ I) :=
          (roughBlockScale_eq_natProduct x t _ hPos).symm
        simp only [C, quarticMarkedDeletionWeight, Complex.ofReal_mul, Complex.ofReal_prod, hB, hA, A, B, a,
          Complex.ofReal_ofNat]
        ring
      dsimp only
      rw [hEq, quarticMarkedAtom_prod, markedSampledWeight]
      split_ifs with hPrime
      · rw [cubeRootQuarticMarkWeight, ite_eq_left hI]
        simp only [A, B, a, Complex.ofReal_mul, Complex.ofReal_prod, Complex.ofReal_ofNat]
        ring
      · simp only [Complex.ofReal_zero, mul_zero, zero_mul]
    · refine (HasDualHeightMeanSaving.zero s).congr fun x θ => ?_
      symm
      unfold sampledAtomWindowSum
      refine Finset.sum_eq_zero fun t _ => ?_
      simp only [markedSampledWeight, cubeRootQuarticMarkWeight, ite_eq_right hI, zero_mul, ite_self,
        Complex.ofReal_zero, mul_zero]
  have hSums := HasDualHeightMeanSaving.finsetSum (Icc 1 groupedMaxAtoms)
    (fun k x θ => ∑ I ∈ groupedMarkSets k .compensation, (k.factorial : ℂ)⁻¹ *
      sampledAtomWindowSum x (markedSampledAtom x p z I) (fun t =>
        markedSampledWeight x p (cubeRootQuarticMarkWeight p) (fun _ t => cubeRootDeletionOmissionWeight p t) I t) θ)
    (fun k _ => HasDualHeightMeanSaving.finsetSum (groupedMarkSets k .compensation) _
      (fun I _ => (hShell k I).const_mul _))
  obtain ⟨Y, _, hCut⟩ := p.eventually_H0_lt_roughPower le_rfl
  exact hSums.congr_eventually ⟨Y, fun x hx θ =>
    (cubeRootMarkedSumOfDeletion_eq_sampledAtomWindowSums x p hz _ _ (hCut x hx) θ).symm⟩
/-- The negative-side quartic marking signal satisfies simultaneous large-value exclusion. -/
theorem cubeRootPrefixMarkedSide31_quartic_exclusion
    (s : DualHeightParameters) (p : CubeRootParameters .saving31Over200)
    (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma) (hBilinear : HasCubeRootBilinearEstimate s)
    (b d : CubeRootOrderedRegionIndex → ℝ) (i : CubeRootOrderedRegionIndex)
    (hi : i ∈ cubeRootOrderedRegionIndices ∧ (cubeRootClosedRegion p i.2).Nonempty) (hFour : i.1 = 4)
    (g : ArcSignal) :
    HasDualHeightExclusion s ((cubeRootPrefixMarkedSide31 p .negative b d).markSignal p i) g :=
  cubeRootPrefixMarkedSide31_quartic_exclusion_of_omissions s p hδ hσ hBilinear b d i hi hFour g
    (hasDualHeightMeanSaving_cubeRootQuarticMarkedDeletion s p hδ hσ hBilinear p.compensationRoughExponent_bounds.1.le)

/-- Markers whose actual compensation satisfies the double-height sample estimate. -/
inductive CubeRootSamplingMark (p : CubeRootParameters c) :
    (∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) → Prop where
  | zero : CubeRootSamplingMark p (fun _ _ _ => 0)
  | projected {r : ℕ} (w : (Fin r → ℝ) → ℝ) (hr : 0 < r) (hSmooth : ContDiff ℝ ∞ w)
      {C : ℝ} (hC : 0 ≤ C) (hBound : ∀ a, |w a| ≤ C) :
      CubeRootSamplingMark p (cubeRootProjectedMarkWeight w)
  | quartic : CubeRootSamplingMark p (cubeRootQuarticMarkWeight p)
/-- Every admissible sampling mark is smooth in its coordinate variables. -/
theorem CubeRootSamplingMark.contDiff {p : CubeRootParameters c}
    {mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ} (hMark : CubeRootSamplingMark p mark)
    (k : ℕ) (I : Finset (Fin k)) : ContDiff ℝ ∞ (mark k I) := by
  cases hMark with
  | zero => exact contDiff_const
  | projected w _ hSmooth _ _ => exact contDiff_cubeRootProjectedMarkWeight hSmooth k I
  | quartic => exact contDiff_cubeRootQuarticMarkWeight p k I
/-- The arithmetic Fourier sum of an admissible sampling mark has dual-height mean saving. -/
theorem CubeRootSamplingMark.hasDualHeightMeanSaving {p : CubeRootParameters c}
    {mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ} (hMark : CubeRootSamplingMark p mark)
    (s : DualHeightParameters) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) {z : ℝ} (hzLo : p.roughExponent ≤ z)
    (hzHi : z ≤ p.compensationRoughExponent) :
    HasDualHeightMeanSaving s (fun x θ => ∑ n ∈ Icc 1 x.H0,
      (cubeRootMarkedCoefficient x p z mark n : ℂ) * frequency n θ) := by
  cases hMark with
  | zero =>
    refine (HasDualHeightMeanSaving.zero s).congr fun x θ => ?_
    symm
    simp only [cubeRootMarkedCoefficient, cubeRootMarkedTupleWeight, cubeRootMarkedMultiplier, zero_mul,
      ite_self, mul_zero, Finset.sum_const_zero, Complex.ofReal_zero]
  | projected w hr hSmooth hC hBound =>
    exact hasDualHeightMeanSaving_cubeRootProjectedMarked s p hδ hσ hBilinear hzLo hzHi hr w hSmooth hC hBound
  | quartic =>
    apply cubeRootMarked_hasDualHeightMeanSaving_of_raw_and_omissions s p z
    · rw [cubeRootQuarticMarkWeight_eq_projected]
      exact hasDualHeightMeanSaving_cubeRootProjectedMarkedRaw s p hδ hσ hBilinear hzLo hzHi
        (by decide) (cubeRootQuarticProjectedMark p) zero_le_one (abs_cubeRootQuarticProjectedMark_le_one p)
    · exact hasDualHeightMeanSaving_cubeRootQuarticMarkedDeletion s p hδ hσ hBilinear hzLo
/-- A mode with an admissible sampling mark has the dual-height saving for its compensation signal. -/
theorem CubeRootSamplingMark.hasDualHeightMeanSaving_markSignal {ι : Type*} {p : CubeRootParameters c}
    {side : CubeRootMarkedSide ι} {i : ι} (hMark : CubeRootSamplingMark p (side.mark i))
    (s : DualHeightParameters) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) :
    HasDualHeightMeanSaving s (side.markSignal p i).value := by
  simpa only [CubeRootMarkedSide.markSignal, cubeRootCoefficientSignal] using
    hMark.hasDualHeightMeanSaving s hδ hσ hBilinear p.compensationRoughExponent_bounds.1.le le_rfl
/-- Reindexing the modes by natural numbers preserves admissibility of the sampling marks. -/
theorem CubeRootMarkedSide.natIndexed_samplingMark {ι : Type*} [Encodable ι] {p : CubeRootParameters c}
    (side : CubeRootMarkedSide ι) (hMark : ∀ i ∈ side.modes, CubeRootSamplingMark p (side.mark i))
    (n : ℕ) (hn : n ∈ side.natIndexed.modes) : CubeRootSamplingMark p (side.natIndexed.mark n) := by
  obtain ⟨i, hi, rfl⟩ := (side.mem_natIndexed_modes n).mp hn
  simpa only [side.natIndexed_mark_encode] using hMark i hi
/-- The constructed prefix-mode marking function satisfies the sampling-mark conditions. -/
theorem cubeRootPrefixModeMark31_samplingMark (p : CubeRootParameters .saving31Over200)
    (part : RoughLogPart) (i : CubeRootOrderedRegionIndex) :
    CubeRootSamplingMark p (cubeRootPrefixModeMark31 p part i) := by
  classical
  by_cases hi : i ∈ cubeRootOrderedRegionIndices ∧ (cubeRootClosedRegion p i.2).Nonempty
  · by_cases hFour : i.1 = 4 ∧ part = .negative
    · simpa only [cubeRootPrefixModeMark31, dite_eq_left hi, ite_eq_left hFour] using
        (CubeRootSamplingMark.quartic (p := p))
    · obtain ⟨w, hSmooth, hBound, hMark⟩ := cubeRootPrefixModeMark31_exists_smooth_projected p part i hi hFour
      obtain ⟨θ, hθ⟩ := hi.2
      rw [hMark]
      exact .projected w (Finset.card_pos.mpr (cubeRootClosedRegion31_prefixMark p hθ).1)
        hSmooth (part.multiplier_nonneg _) hBound
  · simpa only [cubeRootPrefixModeMark31, dite_eq_right hi] using (CubeRootSamplingMark.zero (p := p))

/-- The mean saving for each actual compensation, including the negative
four-factor branch and modes with empty support. -/
theorem cubeRootPrefixMarkedSide31_mean (s : DualHeightParameters) (p : CubeRootParameters .saving31Over200)
    (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma) (hBilinear : HasCubeRootBilinearEstimate s)
    (part : RoughLogPart) (b d : CubeRootOrderedRegionIndex → ℝ) (i : CubeRootOrderedRegionIndex) :
    HasDualHeightMeanSaving s ((cubeRootPrefixMarkedSide31 p part b d).markSignal p i).value := by
  have hMark : CubeRootSamplingMark p ((cubeRootPrefixMarkedSide31 p part b d).mark i) := by
    simpa only [cubeRootPrefixMarkedSide31, CubeRootMarkedSide.ofOrderedRegions] using
      cubeRootPrefixModeMark31_samplingMark p part i
  exact hMark.hasDualHeightMeanSaving_markSignal s hδ hσ hBilinear

set_option maxRecDepth 2048 in
/-- Each naturally indexed prefix marking signal satisfies the dual-height mean estimate. -/ theorem cubeRootPrefixMarkedSide31_natIndexed_mean (s : DualHeightParameters)
    (p : CubeRootParameters .saving31Over200) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) (part : RoughLogPart) (b d : CubeRootOrderedRegionIndex → ℝ)
    (n : ℕ) (hn : n ∈ (cubeRootPrefixMarkedSide31 p part b d).natIndexed.modes) :
    HasDualHeightMeanSaving s ((cubeRootPrefixMarkedSide31 p part b d).natIndexed.markSignal p n).value := by
  have hMark := (cubeRootPrefixMarkedSide31 p part b d).natIndexed_samplingMark
    (fun i _ => cubeRootPrefixModeMark31_samplingMark p part i) n hn
  exact hMark.hasDualHeightMeanSaving_markSignal s hδ hσ hBilinear

/-- Both signs of the actual comparison satisfy all cross-product exclusions,
including the two products involving boundary windows. -/
theorem cubeRootPrefixMarkedComparison31_crossExclusion (s : DualHeightParameters)
    (p : CubeRootParameters .saving31Over200) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) (bPos dPos bNeg dNeg : CubeRootOrderedRegionIndex → ℝ) :
    let pos := (cubeRootPrefixMarkedSide31 p .positive bPos dPos).natIndexed
    let neg := (cubeRootPrefixMarkedSide31 p .negative bNeg dNeg).natIndexed
    let m := cubeRootMarkedComparison p pos neg
    ∀ k ∈ m.crossIndices, HasDualHeightExclusion s (m.crossFactors k).1 (m.crossFactors k).2 :=
  (cubeRootMarkedComparison p _ _).crossExclusion_of_compensation s
    (cubeRootPrefixMarkedSide31_natIndexed_mean s p hδ hσ hBilinear .positive bPos dPos)
    (cubeRootPrefixMarkedSide31_natIndexed_mean s p hδ hσ hBilinear .negative bNeg dNeg)

end LeanGoldbach
