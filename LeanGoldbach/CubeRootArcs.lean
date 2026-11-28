/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.ExceptionalSet
import LeanGoldbach.CubeRootModel
import LeanGoldbach.GroupedLogArcs

/-! The signed comparison and its local references in (DLV-E58). -/

noncomputable section

open Finset MeasureTheory
open scoped ENNReal

namespace LeanGoldbach

namespace ArcSignal
/-- Add the values and local references of two arc signals. -/
def add (f g : ArcSignal) : ArcSignal := f.sub g.neg
/-- The value of the sum signal is the sum of its values at each circle frequency. -/
@[simp] theorem add_value (f g : ArcSignal) (x : Scale) (α : Circle) :
    (f.add g).value x α = f.value x α + g.value x α := by
  simp [add, sub, neg]
/-- The local reference of the sum signal is the sum of the two local references. -/
@[simp] theorem add_reference (f g : ArcSignal) (x : Scale) (q : ℕ) (β : ℝ) :
    (f.add g).reference x q β = f.reference x q β + g.reference x q β := by
  simp [add, sub, neg]
/-- Arc bounds are stable under addition of signals. -/
theorem HasArcBounds.add {f g : ArcSignal} (hf : f.HasArcBounds) (hg : g.HasArcBounds) :
    (f.add g).HasArcBounds := hf.sub hg.neg
/-- The sampling truncation property is stable under addition of signals. -/
theorem HasSamplingTruncation.add {f g : ArcSignal} (hf : f.HasSamplingTruncation)
    (hg : g.HasSamplingTruncation) : (f.add g).HasSamplingTruncation :=
  hf.sub hg.neg
/-- Sum a finite family of arc signals, both on the circle and at their local references. -/
def finsetSum {ι : Type*} (s : Finset ι) (f : ι → ArcSignal) : ArcSignal where
  value x α := ∑ i ∈ s, (f i).value x α
  reference x q β := ∑ i ∈ s, (f i).reference x q β
  continuous_value x := continuous_finsetSum s (fun i _ => (f i).continuous_value x)
  measurable_reference x q := Finset.measurable_sum s (fun i _ => (f i).measurable_reference x q)

end ArcSignal

/-- Both partitions and the compensation available for each mode in (DLV-E58). -/
structure CubeRootComparison (ι κ : Type*) where
  positiveModes : Finset ι
  negativeModes : Finset κ
  positive : ι → ArcSignal
  negative : κ → ArcSignal
  positiveCompensation : ι → ArcSignal
  negativeCompensation : κ → ArcSignal
  positiveBoundary : ArcSignal
  negativeBoundary : ArcSignal
  positiveDensityBound : ι → ℝ
  negativeDensityBound : κ → ℝ
  positiveCompensationDensityBound : ι → ℝ
  negativeCompensationDensityBound : κ → ℝ

namespace CubeRootComparison

variable {ι κ : Type*}

/-- The positive part includes the part carried by the boundary windows. -/
def positiveSum (m : CubeRootComparison ι κ) : ArcSignal :=
  (ArcSignal.finsetSum m.positiveModes m.positive).add m.positiveBoundary

/-- The negative part includes the part carried by the boundary windows. -/
def negativeSum (m : CubeRootComparison ι κ) : ArcSignal :=
  (ArcSignal.finsetSum m.negativeModes m.negative).add m.negativeBoundary
/-- Sum the compensation signals attached to the positive modes. -/
def positiveCompensationSum (m : CubeRootComparison ι κ) : ArcSignal :=
  ArcSignal.finsetSum m.positiveModes m.positiveCompensation
/-- Sum the compensation signals attached to the negative modes. -/
def negativeCompensationSum (m : CubeRootComparison ι κ) : ArcSignal :=
  ArcSignal.finsetSum m.negativeModes m.negativeCompensation
/-- The comparison signal is the positive signal sum minus the negative signal sum. -/
def comparisonSignal (m : CubeRootComparison ι κ) : ArcSignal :=
  m.positiveSum.sub m.negativeSum

/-- The selected compensation is the first factor in every product. -/
def crossPair (m : CubeRootComparison ι κ) (i : ι) (j : κ) : ArcSignal × ArcSignal :=
  if m.positiveCompensationDensityBound i * m.negativeDensityBound j ≤
      m.positiveDensityBound i * m.negativeCompensationDensityBound j
  then (m.positiveCompensation i, m.negative j)
  else (m.negativeCompensation j, m.positive i)
/-- Index the products of opposite-sign modes together with the two boundary cross terms. -/
def crossIndices (m : CubeRootComparison ι κ) : Finset ((ι × κ) ⊕ Bool) :=
  (m.positiveModes ×ˢ m.negativeModes).disjSum Finset.univ

/-- The last two terms cover the pairs with a boundary window. -/
def crossFactors (m : CubeRootComparison ι κ) : (ι × κ) ⊕ Bool → ArcSignal × ArcSignal
  | .inl (i, j) => m.crossPair i j
  | .inr false => (m.positiveCompensationSum, m.negativeBoundary)
  | .inr true => (m.negativeCompensationSum, m.positiveBoundary)
/-- Sum the products of the selected cross factors on the circle. -/
def crossTerm (m : CubeRootComparison ι κ) (x : Scale) (α : Circle) : ℂ :=
  ∑ k ∈ m.crossIndices, (m.crossFactors k).1.value x α * (m.crossFactors k).2.value x α
/-- Sum the products of the local references of those same cross factors. -/
def localCrossReference (m : CubeRootComparison ι κ) (x : Scale) (q : ℕ) (β : ℝ) : ℂ :=
  ∑ k ∈ m.crossIndices, (m.crossFactors k).1.reference x q β * (m.crossFactors k).2.reference x q β
/-- Subtract the comparison square and twice its marked cross correction from the smoothed Mangoldt square. -/
def signedSquare (m : CubeRootComparison ι κ) (x : Scale) (α : Circle) : ℂ :=
  smoothedMangoldt x α ^ 2 - (m.comparisonSignal.value x α ^ 2 + 2 * m.crossTerm x α)
/-- Construct the corresponding local major-arc expression from the Mangoldt and comparison references. -/
def localMajorReference (m : CubeRootComparison ι κ) (x : Scale) (q : ℕ) (β : ℝ) : ℂ :=
  mangoldtReference x q β ^ 2 - (m.comparisonSignal.reference x q β ^ 2 + 2 * m.localCrossReference x q β)
/-- Assemble the local square references into a piecewise reference on the major arcs. -/
def majorReference (m : CubeRootComparison ι κ) (x : Scale) : Circle → ℂ :=
  piecewiseReference x.Q0 x.majorRadius (m.localMajorReference x)
/-- Error on the circle after subtracting the piecewise major-arc reference from the signed square. -/
def squareError (m : CubeRootComparison ι κ) (x : Scale) (α : Circle) : ℂ :=
  m.signedSquare x α - m.majorReference x α
/-- Expand the signed square into the Mangoldt square, comparison square and selected cross products. -/
theorem signedSquare_eq (m : CubeRootComparison ι κ) (x : Scale) (α : Circle) :
    m.signedSquare x α =
      smoothedMangoldt x α ^ 2 - (m.comparisonSignal.value x α ^ 2 + 2 * m.crossTerm x α) := rfl
/-- Identify the error function pointwise as the signed square minus the major-arc reference. -/
theorem squareError_eq_sub (m : CubeRootComparison ι κ) (x : Scale) :
    m.squareError x = fun α => m.signedSquare x α - m.majorReference x α := rfl
/-- The finite sum of selected cross products is continuous in circle frequency. -/
theorem continuous_crossTerm (m : CubeRootComparison ι κ) (x : Scale) :
    Continuous (m.crossTerm x) :=
  continuous_finsetSum m.crossIndices
    (fun k _ => ((m.crossFactors k).1.continuous_value x).mul ((m.crossFactors k).2.continuous_value x))
/-- The signed square of the comparison is continuous in circle frequency. -/
theorem continuous_signedSquare (m : CubeRootComparison ι κ) (x : Scale) :
    Continuous (m.signedSquare x) :=
  ((continuous_smoothedMangoldt x).pow 2).sub
    (((m.comparisonSignal.continuous_value x).pow 2).add (continuous_const.mul (m.continuous_crossTerm x)))
/-- The cross reference at a fixed modulus is measurable in the additive offset. -/
theorem measurable_localCrossReference (m : CubeRootComparison ι κ) (x : Scale) (q : ℕ) :
    Measurable (m.localCrossReference x q) :=
  Finset.measurable_sum m.crossIndices (fun k _ =>
    ((m.crossFactors k).1.measurable_reference x q).mul ((m.crossFactors k).2.measurable_reference x q))
/-- The local major reference to the signed square is measurable in its offset. -/
theorem measurable_localMajorReference (m : CubeRootComparison ι κ) (x : Scale) (q : ℕ) :
    Measurable (m.localMajorReference x q) :=
  ((continuous_mangoldtReference x q).measurable.pow_const 2).sub
    (((m.comparisonSignal.measurable_reference x q).pow_const 2).add
      (measurable_const.mul (m.measurable_localCrossReference x q)))
/-- Separate the products of paired modes from the two boundary compensation terms. -/
theorem crossTerm_eq_sum (m : CubeRootComparison ι κ) (x : Scale) (α : Circle) :
    m.crossTerm x α =
      (∑ i ∈ m.positiveModes, ∑ j ∈ m.negativeModes,
        (m.crossPair i j).1.value x α * (m.crossPair i j).2.value x α) +
      m.positiveCompensationSum.value x α * m.negativeBoundary.value x α +
      m.positiveBoundary.value x α * m.negativeCompensationSum.value x α := by
  unfold crossTerm crossIndices
  rw [Finset.sum_disjSum, Finset.sum_product, Fintype.sum_bool]
  simp only [crossFactors]
  ring
/-- Expand the signed square into the two sign squares and the discrepancy between raw and compensated cross terms. -/
theorem signedSquare_factorization (m : CubeRootComparison ι κ) (x : Scale) (α : Circle) :
    m.signedSquare x α = smoothedMangoldt x α ^ 2 -
      m.positiveSum.value x α ^ 2 - m.negativeSum.value x α ^ 2 +
      2 * (m.positiveSum.value x α * m.negativeSum.value x α - m.crossTerm x α) := by
  dsimp only [signedSquare, comparisonSignal, ArcSignal.sub]
  ring
/-- Bound the real Fourier coefficient of the signed square using the Mangoldt square and the uncompensated cross discrepancy. -/
theorem signedSquare_coefficient_le (m : CubeRootComparison ι κ) (x : Scale) (N : ℕ)
    (hU : 0 ≤ (coefficient (fun α => m.positiveSum.value x α ^ 2) N).re)
    (hS : 0 ≤ (coefficient (fun α => m.negativeSum.value x α ^ 2) N).re) :
    (coefficient (m.signedSquare x) N).re ≤
      (coefficient (fun α => smoothedMangoldt x α ^ 2) N).re +
        2 * ((coefficient (fun α => m.positiveSum.value x α * m.negativeSum.value x α) N).re -
          (coefficient (m.crossTerm x) N).re) := by
  let F (α : Circle) := smoothedMangoldt x α ^ 2
  let U (α : Circle) := m.positiveSum.value x α ^ 2
  let S (α : Circle) := m.negativeSum.value x α ^ 2
  let P (α : Circle) := m.positiveSum.value x α * m.negativeSum.value x α
  let C := m.crossTerm x
  have hInt {f : Circle → ℂ} (hf : Continuous f) : Integrable f circleMeasure :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hF : Integrable F circleMeasure := hInt ((continuous_smoothedMangoldt x).pow 2)
  have hU' : Integrable U circleMeasure := hInt ((m.positiveSum.continuous_value x).pow 2)
  have hS' : Integrable S circleMeasure := hInt ((m.negativeSum.continuous_value x).pow 2)
  have hP : Integrable P circleMeasure :=
    hInt ((m.positiveSum.continuous_value x).mul (m.negativeSum.continuous_value x))
  have hC : Integrable C circleMeasure := hInt (m.continuous_crossTerm x)
  have hFU : Integrable (fun α => F α - U α) circleMeasure := hF.sub hU'
  have hFUS : Integrable (fun α => F α - U α - S α) circleMeasure := hFU.sub hS'
  have hPC : Integrable (fun α => (2 : ℂ) * (P α - C α)) circleMeasure := (hP.sub hC).const_mul 2
  change (coefficient (m.signedSquare x) N).re ≤
    (coefficient F N).re + 2 * ((coefficient P N).re - (coefficient C N).re)
  have hEq : m.signedSquare x = fun α => (F α - U α - S α) + 2 * (P α - C α) :=
    funext (m.signedSquare_factorization x)
  rw [hEq, coefficient_add_of_integrable hFUS hPC,
    coefficient_sub_of_integrable hFU hS', coefficient_sub_of_integrable hF hU',
    coefficient_const_mul, coefficient_sub_of_integrable hP hC]
  simp only [Complex.add_re, Complex.sub_re, Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat,
    zero_mul, sub_zero]
  change 0 ≤ (coefficient U N).re at hU
  change 0 ≤ (coefficient S N).re at hS
  linarith only [hU, hS]
/-- Add the two factors in a selected cross term for the difference-of-squares identity. -/
def crossPlus (m : CubeRootComparison ι κ) (k : (ι × κ) ⊕ Bool) : ArcSignal :=
  (m.crossFactors k).1.add (m.crossFactors k).2
/-- Take the second cross factor minus the first for the difference-of-squares identity. -/
def crossMinus (m : CubeRootComparison ι κ) (k : (ι × κ) ⊕ Bool) : ArcSignal :=
  (m.crossFactors k).2.sub (m.crossFactors k).1
/-- Subtracting the difference signal from the sum signal gives twice the first cross factor. -/
theorem crossPlus_sub_crossMinus_value (m : CubeRootComparison ι κ) (k : (ι × κ) ⊕ Bool)
    (x : Scale) (α : Circle) :
    (m.crossPlus k).value x α - (m.crossMinus k).value x α =
      2 * (m.crossFactors k).1.value x α := by
  simp only [crossPlus, crossMinus, ArcSignal.add_value, ArcSignal.sub]
  ring
/-- The piecewise major-arc reference is a measurable circle function. -/
theorem measurable_majorReference (m : CubeRootComparison ι κ) (x : Scale) (hX : 16 ≤ x.X) :
    Measurable (m.majorReference x) :=
  measurable_piecewiseReference x.Q0 x.majorRadius (m.localMajorReference x)
    (fun _q hq => x.majorRadius_lt_half hX (Finset.mem_Icc.mp hq).1)
    (m.measurable_localMajorReference x)
/-- Polarize each cross product to express the signed square as a sum of square differences. -/
theorem signedSquare_eq_arcSquareDifferences (m : CubeRootComparison ι κ) (x : Scale) (α : Circle) :
    m.signedSquare x α = arcSquareDifference x mangoldtSignal m.comparisonSignal α -
      (1 / 2 : ℂ) * ∑ k ∈ m.crossIndices, arcSquareDifference x (m.crossPlus k) (m.crossMinus k) α := by
  have hCross (k : (ι × κ) ⊕ Bool) :
      arcSquareDifference x (m.crossPlus k) (m.crossMinus k) α =
        4 * ((m.crossFactors k).1.value x α * (m.crossFactors k).2.value x α) := by
    simp only [arcSquareDifference, crossPlus, crossMinus, ArcSignal.add_value, ArcSignal.sub]
    ring
  simp_rw [hCross]
  rw [← Finset.mul_sum]
  unfold signedSquare arcSquareDifference mangoldtSignal crossTerm
  ring
/-- Apply the same polarization to the major-arc reference squares. -/
theorem majorReference_eq_arcMajorSquares (m : CubeRootComparison ι κ)
    (x : Scale) (hX : 16 ≤ x.X) (α : Circle) :
    m.majorReference x α = arcMajorSquare x mangoldtSignal α - arcMajorSquare x m.comparisonSignal α -
      (1 / 2 : ℂ) * ∑ k ∈ m.crossIndices,
        (arcMajorSquare x (m.crossPlus k) α - arcMajorSquare x (m.crossMinus k) α) := by
  by_cases h : α ∈ x.majorArcs
  · obtain ⟨q, hq, a, ha, β, hβ, rfl⟩ := h
    have hRef (ref : ℕ → ℝ → ℂ) :
        piecewiseReference x.Q0 x.majorRadius ref (rationalPoint q a + (β : Circle)) = ref q β :=
      piecewiseReference_eq_of_arcPoint x hX ref hq ha hβ
    have hCross (k : (ι × κ) ⊕ Bool) :
        (m.crossPlus k).reference x q β ^ 2 - (m.crossMinus k).reference x q β ^ 2 =
          4 * ((m.crossFactors k).1.reference x q β * (m.crossFactors k).2.reference x q β) := by
      simp only [crossPlus, crossMinus, ArcSignal.add_reference, ArcSignal.sub]
      ring
    simp only [majorReference, arcMajorSquare, hRef, localMajorReference, mangoldtSignal, hCross]
    rw [← Finset.mul_sum, localCrossReference]
    ring
  · change α ∈ x.minorArcs at h
    simp [majorReference, arcMajorSquare, piecewiseReference_eq_zero_of_mem_minorArcs x _ h]

/-- Polarization expresses the signed-square error as the main square error minus half the sum of the selected cross-pair square errors. -/
theorem squareError_eq_arcSquareErrors (m : CubeRootComparison ι κ)
    (x : Scale) (hX : 16 ≤ x.X) (α : Circle) :
    m.squareError x α = arcSquareError x mangoldtSignal m.comparisonSignal α -
      (1 / 2 : ℂ) * ∑ k ∈ m.crossIndices, arcSquareError x (m.crossPlus k) (m.crossMinus k) α := by
  rw [squareError, m.signedSquare_eq_arcSquareDifferences, m.majorReference_eq_arcMajorSquares x hX]
  simp only [arcSquareError, Finset.sum_sub_distrib]
  ring

end CubeRootComparison

variable {c : CubeRootCase}

/-- The smooth signed weight shared by the discrete sum and its mixed reference. -/
def cubeRootLogTupleWeight (x : Scale) (p : CubeRootParameters c) {k : ℕ} (t : Fin k → ℝ) : ℝ :=
  let n := ∏ i, t i
  let θ := fun i => roughAtomScale x (t i)
  Real.log n * x.damping n * roughProductWindow x n *
    (cubeRootDeletionProduct p θ * roughPartitionMultiplier θ (cubeRootBlockWindow p)) /
    (k.factorial : ℝ)
/-- Expand the logarithmic arithmetic coefficient as a weighted sum over prime-power tuples with the specified product. -/
theorem cubeRootLogCoefficient_eq_tupleSum (x : Scale) (p : CubeRootParameters c) (n : ℕ) :
    cubeRootLogCoefficient x p n =
      ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
        ∑ a ∈ roughAtomTuples x j n,
          cubeRootLogTupleWeight x p (fun i => (a i ^ j i : ℕ)) *
            ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i) := by
  unfold cubeRootLogCoefficient
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro a ha
  have hn : (∏ i, a i ^ j i) = n := (Finset.mem_filter.mp ha).2
  simp only [cubeRootLogTupleWeight, ← Nat.cast_prod, hn]
/-- The weight of a logarithmic tuple is measurable in the real coordinates. -/
theorem measurable_cubeRootLogTupleWeight (x : Scale) (p : CubeRootParameters c) (k : ℕ) :
    Measurable (cubeRootLogTupleWeight x p (k := k)) := by
  have hn : Measurable (fun t : Fin k → ℝ => ∏ i, t i) :=
    Finset.measurable_fun_prod _ (fun i _ => measurable_pi_apply i)
  have hScale (i : Fin k) : Measurable (fun t : Fin k → ℝ => roughAtomScale x (t i)) :=
    (Real.measurable_log.comp (measurable_pi_apply i)).div_const _
  have hBlock (S : Finset (Fin k)) :
      Measurable (fun t : Fin k → ℝ => roughBlockScale (fun i => roughAtomScale x (t i)) S) :=
    Finset.measurable_sum _ (fun i _ => hScale i)
  have hg : Continuous (cubeRootBlockWindow p) := by unfold cubeRootBlockWindow; fun_prop
  have hψ : Continuous (groupedInterval p.gap p.lower p.upper) := by
    unfold groupedInterval groupedLowerCut
    fun_prop
  have hd : Continuous x.damping := by unfold Scale.damping; fun_prop
  have hw : Continuous (roughProductWindow x) := by unfold roughProductWindow; fun_prop
  have hC : Measurable (fun t : Fin k → ℝ =>
      roughPartitionMultiplier (fun i => roughAtomScale x (t i)) (cubeRootBlockWindow p)) := by
    unfold roughPartitionMultiplier
    exact Finset.measurable_sum _ (fun π _ => (Finset.measurable_fun_prod _
      (fun S _ => hg.measurable.comp (hBlock S))).const_mul _)
  have hP : Measurable (fun t : Fin k → ℝ => cubeRootDeletionProduct p (fun i => roughAtomScale x (t i))) := by
    unfold cubeRootDeletionProduct
    exact Finset.measurable_fun_prod _ (fun S _ => measurable_const.sub (hψ.measurable.comp (hBlock S)))
  exact ((((Real.measurable_log.comp hn).mul (hd.measurable.comp hn)).mul
    (hw.measurable.comp hn)).mul (hP.mul hC)).div_const _
/-- Atomic measure on prime powers with prescribed gcd, weighted by their rough Euler coefficients. -/
def cubeRootDiscreteCoordinate (x : Scale) (y : ℝ) (q j g : ℕ) : Measure ℝ :=
  ∑ a ∈ (roughPrimeIndices x).filter (fun a => (a ^ j).gcd q = g),
    ENNReal.ofReal (cubeRootEulerPrimePowerWeight y a j) • Measure.dirac ((a ^ j : ℕ) : ℝ)

/-- Use the continuous measure on a selected coordinate of exponent and gcd one, and zero on every other selected coordinate. An unselected coordinate keeps its discrete measure at the remaining modulus. -/
def cubeRootTupleMixedCoordinate (x : Scale) (q : ℕ) {k : ℕ} (cutoff : Fin k → ℝ)
    (j g : Fin k → ℕ) (J : Finset (Fin k)) (i : Fin k) : Measure ℝ :=
  if i ∈ J then
    if j i = 1 ∧ g i = 1 then groupedContinuousCoordinate x (cutoff i) else 0
  else cubeRootDiscreteCoordinate x (cutoff i) (q / roughGcdPrefix g i) (j i) (g i)
/-- Each coordinate measure in a mixed tuple is σ-finite. -/
theorem sigmaFinite_cubeRootTupleMixedCoordinate (x : Scale) (q : ℕ) {k : ℕ} (cutoff : Fin k → ℝ)
    (j g : Fin k → ℕ) (J : Finset (Fin k)) (i : Fin k) :
    SigmaFinite (cubeRootTupleMixedCoordinate x q cutoff j g J i) := by
  unfold cubeRootTupleMixedCoordinate
  split_ifs
  · unfold groupedContinuousCoordinate
    infer_instance
  · infer_instance
  · unfold cubeRootDiscreteCoordinate
    let hFinite (a : ℕ) :
        IsFiniteMeasure (ENNReal.ofReal (cubeRootEulerPrimePowerWeight (cutoff i) a (j i)) •
          Measure.dirac ((a ^ j i : ℕ) : ℝ)) :=
      (Measure.dirac _).smul_finite ENNReal.ofReal_ne_top
    infer_instance
/-- The mixed coordinate measure has finite mass when its own cutoff exceeds one. -/
theorem finite_cubeRootTupleMixedCoordinate (x : Scale) (q : ℕ) {k : ℕ} (cutoff : Fin k → ℝ)
    (j g : Fin k → ℕ) (J : Finset (Fin k)) (i : Fin k) (hy : 1 < cutoff i) :
    IsFiniteMeasure (cubeRootTupleMixedCoordinate x q cutoff j g J i) := by
  unfold cubeRootTupleMixedCoordinate
  split_ifs
  · exact finite_groupedContinuousCoordinate x _ hy
  · infer_instance
  · unfold cubeRootDiscreteCoordinate
    let hFinite (a : ℕ) :
        IsFiniteMeasure (ENNReal.ofReal (cubeRootEulerPrimePowerWeight (cutoff i) a (j i)) •
          Measure.dirac ((a ^ j i : ℕ) : ℝ)) :=
      (Measure.dirac _).smul_finite ENNReal.ofReal_ne_top
    infer_instance
/-- A mixed tuple coordinate is at least one almost everywhere. -/
theorem ae_one_le_cubeRootTupleMixedCoordinate (x : Scale) (q : ℕ) {k : ℕ}
    (cutoff : Fin k → ℝ) (j g : Fin k → ℕ) (J : Finset (Fin k)) (i : Fin k) :
    ∀ᵐ t ∂cubeRootTupleMixedCoordinate x q cutoff j g J i, 1 ≤ t := by
  unfold cubeRootTupleMixedCoordinate
  split_ifs
  · unfold groupedContinuousCoordinate
    exact ((ae_restrict_mem measurableSet_Icc).mono fun _ ht => ht.1).filter_mono
      (withDensity_absolutelyContinuous _ _).ae_le
  · simp
  · rw [ae_iff]
    change cubeRootDiscreteCoordinate x (cutoff i) (q / roughGcdPrefix g i) (j i) (g i)
      {t | ¬ 1 ≤ t} = 0
    rw [show {t : ℝ | ¬ 1 ≤ t} = Set.Iio 1 by ext t; simp, cubeRootDiscreteCoordinate,
      Measure.finsetSum_apply]
    apply Finset.sum_eq_zero
    intro a ha
    have hPrime := (Finset.mem_filter.mp (Finset.mem_filter.mp ha).1).2
    have hOne : (1 : ℝ) ≤ ((a ^ j i : ℕ) : ℝ) := by
      exact_mod_cast (show (1 : ℕ) ≤ a ^ j i from one_le_pow₀ hPrime.one_lt.le)
    rw [Measure.smul_apply, Measure.dirac_apply' _ measurableSet_Iio,
      Set.indicator_of_notMem (show ((a ^ j i : ℕ) : ℝ) ∉ Set.Iio 1 from not_lt.mpr hOne)]
    simp
/-- Mixed coordinate measure specialized to the common rough cutoff of the logarithmic comparison. -/
private def cubeRootMixedCoordinate (x : Scale) (p : CubeRootParameters c)
    (q : ℕ) {k : ℕ} (j g : Fin k → ℕ) (J : Finset (Fin k)) (i : Fin k) : Measure ℝ :=
  cubeRootTupleMixedCoordinate x q (fun _ => x.X ^ p.roughExponent) j g J i
/-- The mixed measure at the common rough cutoff is σ-finite. -/
private theorem sigmaFinite_cubeRootMixedCoordinate (x : Scale) (p : CubeRootParameters c)
    (q : ℕ) {k : ℕ} (j g : Fin k → ℕ) (J : Finset (Fin k)) (i : Fin k) :
    SigmaFinite (cubeRootMixedCoordinate x p q j g J i) :=
  sigmaFinite_cubeRootTupleMixedCoordinate x q (fun _ => x.X ^ p.roughExponent) j g J i

/-- The local reference for one tuple shape and one set of cutoffs. -/
def cubeRootWeightedTupleReference (x : Scale) {k : ℕ} (cutoff : Fin k → ℝ) (j : Fin k → ℕ)
    (weight : (Fin k → ℝ) → ℝ) (q : ℕ) (β : ℝ) : ℂ :=
  ∑ g ∈ roughGcdLayers q k, gaussPrincipal (q / ∏ i, g i) *
    ∑ J ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅,
      (-1 : ℂ) ^ (J.card + 1) *
        ∫ t : Fin k → ℝ, (weight t : ℂ) * e (β * ∏ i, t i)
          ∂(Measure.pi (cubeRootTupleMixedCoordinate x q cutoff j g J))
/-- A weighted product integral against the additive phase is measurable in its frequency. -/
private theorem measurable_cubeRootWeightedProductIntegral {k : ℕ} (ν : Measure (Fin k → ℝ)) [SigmaFinite ν]
    {weight : (Fin k → ℝ) → ℝ} (hWeight : Measurable weight) :
    Measurable (fun β : ℝ => ∫ t : Fin k → ℝ, (weight t : ℂ) * e (β * ∏ i, t i) ∂ν) := by
  let n (z : ℝ × (Fin k → ℝ)) := ∏ i, z.2 i
  have hn : Measurable n :=
    Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).comp measurable_snd)
  have he : Continuous e := by unfold e; fun_prop
  have hw : Measurable (fun z : ℝ × (Fin k → ℝ) => (weight z.2 : ℂ)) :=
    Complex.measurable_ofReal.comp (hWeight.comp measurable_snd)
  exact (hw.mul (he.measurable.comp (measurable_fst.mul hn))).stronglyMeasurable.integral_prod_right'
    (ν := ν) |>.measurable
/-- At a fixed modulus the reference for a weighted tuple is measurable in the additive frequency. -/
theorem measurable_cubeRootWeightedTupleReference (x : Scale) {k : ℕ} (cutoff : Fin k → ℝ) (j : Fin k → ℕ)
    {weight : (Fin k → ℝ) → ℝ} (hWeight : Measurable weight) (q : ℕ) :
    Measurable (cubeRootWeightedTupleReference x cutoff j weight q) := by
  unfold cubeRootWeightedTupleReference
  apply Finset.measurable_sum
  intro g _
  apply Measurable.const_mul
  apply Finset.measurable_sum
  intro J _
  apply Measurable.const_mul
  let hSigma (i : Fin k) := sigmaFinite_cubeRootTupleMixedCoordinate x q cutoff j g J i
  exact measurable_cubeRootWeightedProductIntegral _ hWeight

/-- Integrate the weighted product phase against the continuous prime measure at each coordinate’s specified cutoff. -/
def cubeRootContinuousTupleReference (x : Scale) {k : ℕ} (cutoff : Fin k → ℝ)
    (weight : (Fin k → ℝ) → ℝ) (β : ℝ) : ℂ :=
  ∫ t : Fin k → ℝ, (weight t : ℂ) * e (β * ∏ i, t i)
    ∂(Measure.pi (fun i => groupedContinuousCoordinate x (cutoff i)))
/-- The continuous reference integral for a weighted tuple is measurable in frequency. -/
theorem measurable_cubeRootContinuousTupleReference (x : Scale) {k : ℕ} (cutoff : Fin k → ℝ)
    {weight : (Fin k → ℝ) → ℝ} (hWeight : Measurable weight) :
    Measurable (cubeRootContinuousTupleReference x cutoff weight) := by
  let hSigma (i : Fin k) : SigmaFinite (groupedContinuousCoordinate x (cutoff i)) := by
    unfold groupedContinuousCoordinate
    infer_instance
  exact measurable_cubeRootWeightedProductIntegral _ hWeight

/-- Form the logarithmic reference by summing over tuple shapes and gcd layers, using the principal Gauss factor and inclusion–exclusion over nonempty sets of continuous coordinates. -/
def cubeRootLogReference (x : Scale) (p : CubeRootParameters c) (q : ℕ) (β : ℝ) : ℂ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
    ∑ g ∈ roughGcdLayers q k, gaussPrincipal (q / ∏ i, g i) *
      ∑ J ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅,
        (-1 : ℂ) ^ (J.card + 1) *
          ∫ t : Fin k → ℝ, (cubeRootLogTupleWeight x p t : ℂ) * e (β * ∏ i, t i)
            ∂(Measure.pi (cubeRootMixedCoordinate x p q j g J))
/-- The local reference of the full logarithmic signal is measurable in the offset. -/
theorem measurable_cubeRootLogReference (x : Scale) (p : CubeRootParameters c) (q : ℕ) :
    Measurable (cubeRootLogReference x p q) := by
  unfold cubeRootLogReference
  apply Finset.measurable_sum
  intro k _
  apply Finset.measurable_sum
  intro j _
  apply Finset.measurable_sum
  intro g _
  apply Measurable.const_mul
  apply Finset.measurable_sum
  intro J _
  apply Measurable.const_mul
  let hSigma (i : Fin k) := sigmaFinite_cubeRootMixedCoordinate x p q j g J i
  let n (z : ℝ × (Fin k → ℝ)) := ∏ i, z.2 i
  have hn : Measurable n :=
    Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).comp measurable_snd)
  have he : Continuous e := by unfold e; fun_prop
  have hw : Measurable (fun z : ℝ × (Fin k → ℝ) => (cubeRootLogTupleWeight x p z.2 : ℂ)) :=
    Complex.measurable_ofReal.comp ((measurable_cubeRootLogTupleWeight x p k).comp measurable_snd)
  exact (hw.mul (he.measurable.comp (measurable_fst.mul hn))).stronglyMeasurable.integral_prod_right'
    (ν := Measure.pi (cubeRootMixedCoordinate x p q j g J)) |>.measurable
/-- Bundle the logarithmic exponential sum and its local reference into a single arc signal. -/
def cubeRootLogSignal (p : CubeRootParameters c) : ArcSignal where
  value x := cubeRootLogSum x p
  reference x := cubeRootLogReference x p
  continuous_value x := continuous_cubeRootLogSum x p
  measurable_reference x q := measurable_cubeRootLogReference x p q
/-- The logarithmic signal admits the frequency truncation required for sampling. -/
theorem cubeRootLogSignal_hasSamplingTruncation (p : CubeRootParameters c) :
    (cubeRootLogSignal p).HasSamplingTruncation :=
  (cubeRootLogSignal p).hasSamplingTruncation_of_positiveSum
    (fun x => ⟨fun n => (cubeRootLogCoefficient x p n : ℂ), fun _ => rfl⟩)
/-- The principal Gauss factor at modulus one is one. -/
private theorem gaussPrincipal_one : gaussPrincipal 1 = 1 := by
  simp [gaussPrincipal]
/-- For a positive modulus at most the rough cutoff, the discrete measure agrees with its modulus-one counterpart on the unit gcd layer and vanishes on all other gcd layers. -/
private theorem cubeRootDiscreteCoordinate_eq_of_le_cutoff (x : Scale) {y : ℝ}
    (hy : 0 < y) {q : ℕ} (hq : 1 ≤ q) (hqy : (q : ℝ) ≤ y) (j g : ℕ) :
    cubeRootDiscreteCoordinate x y q j g =
      if g = 1 then cubeRootDiscreteCoordinate x y 1 j 1 else 0 := by
  classical
  unfold cubeRootDiscreteCoordinate
  simp only [Finset.sum_filter, Nat.gcd_one_right, ite_true]
  calc
    _ = ∑ a ∈ roughPrimeIndices x, if g = 1 then
          ENNReal.ofReal (cubeRootEulerPrimePowerWeight y a j) • Measure.dirac ((a ^ j : ℕ) : ℝ) else 0 := by
      refine Finset.sum_congr rfl fun a ha => ?_
      by_cases hay : (a : ℝ) ≤ y
      · simp [cubeRootEulerPrimePowerWeight_eq_zero_of_le hy hay j]
      · have hp := (Finset.mem_filter.mp ha).2
        have hqa : q < a := by exact_mod_cast hqy.trans_lt (lt_of_not_ge hay)
        have hcop : a.Coprime q := hp.coprime_iff_not_dvd.mpr
          (fun hd => hqa.not_ge (Nat.le_of_dvd hq hd))
        simp only [(hcop.pow_left j).gcd_eq_one, eq_comm (a := 1) (b := g)]
    _ = _ := by split_ifs <;> simp
/-- For a positive modulus at most every cutoff, a mixed coordinate in an admissible layer agrees with its modulus-one counterpart if its gcd is one, and vanishes otherwise. -/
private theorem cubeRootTupleMixedCoordinate_eq_of_le_cutoff (x : Scale) {q k : ℕ}
    (cutoff : Fin k → ℝ) (hq : 1 ≤ q) (hqy : ∀ i, (q : ℝ) ≤ cutoff i)
    (j : Fin k → ℕ) {g : Fin k → ℕ} (hg : g ∈ roughGcdLayers q k)
    (J : Finset (Fin k)) (i : Fin k) :
    cubeRootTupleMixedCoordinate x q cutoff j g J i =
      if g i = 1 then cubeRootTupleMixedCoordinate x 1 cutoff j (fun _ => 1) J i else 0 := by
  have hPrefix : roughGcdPrefix g i ∣ q :=
    (Finset.prod_dvd_prod_of_subset _ _ g (Finset.filter_subset _ _)).trans (Finset.mem_filter.mp hg).2
  have hPrefixPos := Nat.pos_of_dvd_of_pos hPrefix hq
  have hq' : 1 ≤ q / roughGcdPrefix g i := Nat.div_pos (Nat.le_of_dvd hq hPrefix) hPrefixPos
  have hqy' : ((q / roughGcdPrefix g i : ℕ) : ℝ) ≤ cutoff i :=
    (Nat.cast_le.mpr (Nat.div_le_self q (roughGcdPrefix g i))).trans (hqy i)
  have hy : 0 < cutoff i := (Nat.cast_pos.mpr (show 0 < q from hq)).trans_le (hqy i)
  unfold cubeRootTupleMixedCoordinate
  by_cases hi : i ∈ J
  · by_cases hgi : g i = 1 <;> simp [hi, hgi]
  · simp only [ite_eq_right hi, roughGcdPrefix, Finset.prod_const_one, Nat.div_one]
    exact cubeRootDiscreteCoordinate_eq_of_le_cutoff x hy hq' hqy' (j i) (g i)

/-- For a positive modulus at most every coordinate cutoff, only the all-unit gcd layer contributes to the weighted tuple reference. -/
theorem cubeRootWeightedTupleReference_at_small_modulus (x : Scale) {q k : ℕ}
    (cutoff : Fin k → ℝ) (j : Fin k → ℕ) (weight : (Fin k → ℝ) → ℝ)
    (hq : 1 ≤ q) (hqy : ∀ i, (q : ℝ) ≤ cutoff i) (β : ℝ) :
    cubeRootWeightedTupleReference x cutoff j weight q β =
      gaussPrincipal q * ∑ J ∈ (univ : Finset (Fin k)).powerset.erase ∅,
        (-1 : ℂ) ^ (J.card + 1) * ∫ t : Fin k → ℝ, (weight t : ℂ) * e (β * ∏ i, t i)
          ∂(Measure.pi (cubeRootTupleMixedCoordinate x 1 cutoff j (fun _ => 1) J)) := by
  unfold cubeRootWeightedTupleReference
  let u : Fin k → ℕ := fun _ => 1
  have hu : u ∈ roughGcdLayers q k := by
    refine Finset.mem_filter.mpr ⟨Fintype.mem_piFinset.mpr fun _ => ?_, by simp [u]⟩
    exact Nat.mem_divisors.mpr ⟨one_dvd q, (show 0 < q from hq).ne'⟩
  rw [Finset.sum_eq_single_of_mem u hu]
  · simp only [u, Finset.prod_const_one, Nat.div_one]
    congr 1
    refine Finset.sum_congr rfl fun J _ => ?_
    have huEq : cubeRootTupleMixedCoordinate x q cutoff j u J =
        cubeRootTupleMixedCoordinate x 1 cutoff j u J := by
      funext i
      simpa only [u, ite_true] using
        cubeRootTupleMixedCoordinate_eq_of_le_cutoff x cutoff hq hqy j hu J i
    rw [huEq]
  · intro g hg hgu
    obtain ⟨i, hi⟩ : ∃ i, g i ≠ 1 := by
      by_contra! h
      exact hgu (funext h)
    have hZero (J : Finset (Fin k)) : Measure.pi (cubeRootTupleMixedCoordinate x q cutoff j g J) = 0 := by
      let hSigma (l : Fin k) := sigmaFinite_cubeRootTupleMixedCoordinate x q cutoff j g J l
      have hiZero : cubeRootTupleMixedCoordinate x q cutoff j g J i = 0 := by
        simpa only [ite_eq_right hi] using
          cubeRootTupleMixedCoordinate_eq_of_le_cutoff x cutoff hq hqy j hg J i
      apply Measure.measure_univ_eq_zero.mp
      rw [Measure.pi_univ]
      exact Finset.prod_eq_zero (mem_univ i) (by rw [hiZero]; simp)
    simp [hZero]

/-- The common Gauss factor allows each tuple shape to keep its own coordinate cutoffs. -/
theorem cubeRootWeightedTupleReference_eq_gaussPrincipal_mul (x : Scale) {q k : ℕ}
    (cutoff : Fin k → ℝ) (j : Fin k → ℕ) (weight : (Fin k → ℝ) → ℝ)
    (hq : 1 ≤ q) (hqy : ∀ i, (q : ℝ) ≤ cutoff i) (β : ℝ) :
    cubeRootWeightedTupleReference x cutoff j weight q β =
      gaussPrincipal q * cubeRootWeightedTupleReference x cutoff j weight 1 β := by
  have hy (i : Fin k) : ((1 : ℕ) : ℝ) ≤ cutoff i := (Nat.cast_le.mpr hq).trans (hqy i)
  rw [cubeRootWeightedTupleReference_at_small_modulus x cutoff j weight hq hqy β,
    cubeRootWeightedTupleReference_at_small_modulus x cutoff j weight le_rfl hy β,
    gaussPrincipal_one, one_mul]

/-- Every bottom prime carrying weight is a unit at each modulus up to the
roughness cutoff, so the mixed reference has a common principal Gauss factor. -/
theorem cubeRootLogReference_eq_gaussPrincipal_mul (x : Scale) (p : CubeRootParameters c)
    {q : ℕ} (hq : 1 ≤ q) (hqy : (q : ℝ) ≤ x.X ^ p.roughExponent) (β : ℝ) :
    cubeRootLogReference x p q β = gaussPrincipal q * cubeRootLogReference x p 1 β := by
  change (∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
      cubeRootWeightedTupleReference x (fun _ => x.X ^ p.roughExponent) j (cubeRootLogTupleWeight x p) q β) =
    gaussPrincipal q * ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
      cubeRootWeightedTupleReference x (fun _ => x.X ^ p.roughExponent) j (cubeRootLogTupleWeight x p) 1 β
  simp_rw [cubeRootWeightedTupleReference_eq_gaussPrincipal_mul x _ _ _ hq (fun _ => hqy) β]
  simp_rw [Finset.mul_sum]

/-- A common principal Gauss factor in every local factor produces its square
in the same signed major-arc comparison. -/
theorem CubeRootComparison.localMajorReference_eq_gaussPrincipal_sq {ι κ : Type*}
    (m : CubeRootComparison ι κ) (x : Scale) (q : ℕ) (β : ℝ)
    (hT : m.comparisonSignal.reference x q β = gaussPrincipal q * m.comparisonSignal.reference x 1 β)
    (hCross : ∀ k ∈ m.crossIndices,
      (m.crossFactors k).1.reference x q β = gaussPrincipal q * (m.crossFactors k).1.reference x 1 β ∧
      (m.crossFactors k).2.reference x q β = gaussPrincipal q * (m.crossFactors k).2.reference x 1 β) :
    m.localMajorReference x q β = gaussPrincipal q ^ 2 * m.localMajorReference x 1 β := by
  have hF : mangoldtReference x q β = gaussPrincipal q * mangoldtReference x 1 β := by
    simp only [mangoldtReference, gaussPrincipal_one, div_eq_mul_inv, one_mul]
  have hC : m.localCrossReference x q β = gaussPrincipal q ^ 2 * m.localCrossReference x 1 β := by
    unfold localCrossReference
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun k hk => ?_
    rw [(hCross k hk).1, (hCross k hk).2]
    ring
  simp only [localMajorReference, hF, hT, hC]
  ring

end LeanGoldbach
