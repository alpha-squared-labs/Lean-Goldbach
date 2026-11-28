/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcSummation
import LeanGoldbach.CubeRootArcWeights
import LeanGoldbach.CubeRootMarkedComparison

/-! The dyadic partitions for the direct modes and marked compensations. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

variable {c : CubeRootCase} {ι : Type*}

attribute [local irreducible] groupedMaxAtoms
/-- Damped prime-power exponential sum on a dyadic box, with the supplied tuple amplitude. -/
def cubeRootWeightedBoxValue (x : Scale) {k : ℕ} (cutoff : Fin k → ℝ)
    (w : (Fin k → ℝ) → ℝ) (j r : Fin k → ℕ) (α : Circle) : ℂ :=
  ∑ a ∈ cubeRootPrimeRect x k, ((w (cubeRootAtomCoords j a) *
    (∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (a i) (j i)) *
    cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℝ) : ℂ) * frequency (∏ i, a i ^ j i : ℕ) α

/-- The partition of the discrete tuple sum works for arbitrary coordinate cutoffs
and any weight that vanishes beyond the product cutoff. -/
theorem cubeRootWeightedFrequencySum_eq_dyadic (x : Scale) {k : ℕ}
    (cutoff : Fin k → ℝ) (w : (Fin k → ℝ) → ℝ) (j : Fin k → ℕ) (α : Circle)
    (hZero : ∀ t, x.X * x.log ^ 2 < ∏ i, t i → w t = 0) :
    (∑ n ∈ Icc 1 x.H0, ∑ a ∈ roughAtomTuples x j n, ((w (cubeRootAtomCoords j a) *
      ∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (a i) (j i) : ℝ) : ℂ) * frequency n α) =
      ∑ r ∈ cubeRootDyadicBoxes x k, cubeRootWeightedBoxValue x cutoff w j r α := by
  classical
  let P := cubeRootPrimeRect x k
  let n (a : Fin k → ℕ) : ℕ := ∏ i, a i ^ j i
  let b (a : Fin k → ℕ) : ℝ := w (cubeRootAtomCoords j a) *
    ∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (a i) (j i)
  let v (a : Fin k → ℕ) : ℂ := (b a : ℂ) * frequency (n a) α
  have hCap : 0 ≤ x.X * x.log ^ 2 := mul_nonneg (by linarith [x.two_le]) (sq_nonneg _)
  have hCast (a : Fin k → ℕ) : (n a : ℝ) = ∏ i, cubeRootAtomCoords j a i := Nat.cast_prod _ _
  have hPrime (a : Fin k → ℕ) (ha : a ∈ P) (i : Fin k) : (a i).Prime :=
    (Finset.mem_filter.mp (Fintype.mem_piFinset.mp ha i)).2
  have hPos (a : Fin k → ℕ) (ha : a ∈ P) : 0 < n a :=
    Finset.prod_pos (fun i _ => pow_pos (hPrime a ha i).pos _)
  have hTail (a : Fin k → ℕ) (ha : x.X * x.log ^ 2 < (n a : ℝ)) : b a = 0 := by
    rw [hCast] at ha
    simp only [b, hZero _ ha, zero_mul]
  calc
    _ = ∑ a ∈ P, v a := by
      change (∑ m ∈ Icc 1 x.H0, ∑ a ∈ P.filter (fun a => n a = m),
        (b a : ℂ) * frequency m α) = _
      simp only [Finset.sum_filter]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro a ha
      by_cases hmem : n a ∈ Icc 1 x.H0
      · rw [Finset.sum_eq_single_of_mem _ hmem]
        · simp [v]
        · intro _ _ hn
          simp [hn.symm]
      · have hnHi : x.H0 < n a := lt_of_not_ge fun h => hmem (mem_Icc.mpr ⟨hPos a ha, h⟩)
        simp [b, v, hZero _ ((hCast a) ▸ ((Nat.floor_lt hCap).mp hnHi))]
    _ = _ := by
      unfold cubeRootWeightedBoxValue
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro a ha
      by_cases hN : (n a : ℝ) ≤ x.X * x.log ^ 2
      · have hCoords (i : Fin k) : 1 ≤ cubeRootAtomCoords j a i ∧
            cubeRootAtomCoords j a i ≤ x.X * x.log ^ 2 := by
          have h₁ : 1 ≤ a i ^ j i := one_le_pow₀ (hPrime a ha i).one_lt.le
          have h₂ : a i ^ j i ≤ n a := Nat.le_of_dvd (hPos a ha) (Finset.dvd_prod_of_mem _ (mem_univ i))
          change 1 ≤ ((a i ^ j i : ℕ) : ℝ) ∧ ((a i ^ j i : ℕ) : ℝ) ≤ _
          exact ⟨by exact_mod_cast h₁, (Nat.cast_le.mpr h₂).trans hN⟩
        have hFactor (r : Fin k → ℕ) :
            ((b a * cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℝ) : ℂ) * frequency (n a) α =
              v a * (cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℂ) := by
          simp only [v, Complex.ofReal_mul]
          ring
        change v a = ∑ r ∈ cubeRootDyadicBoxes x k,
          ((b a * cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℝ) : ℂ) * frequency (n a) α
        simp_rw [hFactor, ← Finset.mul_sum, ← Complex.ofReal_sum, cubeRootDyadicWeight_partition x _ hCoords]
        simp
      · have hz := hTail a (lt_of_not_ge hN)
        change v a = ∑ r ∈ cubeRootDyadicBoxes x k,
          ((b a * cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℝ) : ℂ) * frequency (n a) α
        simp [v, hz]
/-- Arc signal of a weighted dyadic prime-power box with its mixed coordinate reference. -/
def cubeRootWeightedBoxSignal {k : ℕ} (cutoff : Scale → Fin k → ℝ)
    (w : Scale → (Fin k → ℝ) → ℝ) (hMeasurable : ∀ x, Measurable (w x)) (j r : Fin k → ℕ) : ArcSignal where
  value x := cubeRootWeightedBoxValue x (cutoff x) (w x) j r
  reference x := cubeRootWeightedTupleReference x (cutoff x) j (fun t => w x t * cubeRootDyadicWeight r t)
  continuous_value _ := continuous_finsetSum _ (fun _ _ => continuous_const.mul (fourier _).continuous)
  measurable_reference x q := measurable_cubeRootWeightedTupleReference x _ j
    ((hMeasurable x).mul (continuous_cubeRootDyadicWeight r).measurable) q
/-- Dyadic signal for a single windowed sign-part mode. -/
def cubeRootWindowBoxSignal (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (hWindow : ∀ k j, Measurable (window k j)) (b : CubeRootLogBoxIndex) : ArcSignal :=
  cubeRootWeightedBoxSignal (fun x _ => x.X ^ p.roughExponent)
    (fun x => cubeRootWindowTupleWeight x p part window b.2.1)
    (fun x => measurable_cubeRootWindowTupleWeight x p part b.2.1 (hWindow b.1 b.2.1)) b.2.1 b.2.2
/-- Dyadic compensation signal summed over the admissible marked subsets. -/
def cubeRootMarkedBoxSignal (s : CubeRootMarkedSide ι) (p : CubeRootParameters c)
    (i : ι) (b : CubeRootLogBoxIndex) : ArcSignal :=
  ArcSignal.finsetSum (groupedMarkSets b.1 .compensation) (fun I =>
    cubeRootWeightedBoxSignal (fun x => cubeRootMarkedCutoff x p p.compensationRoughExponent I)
      (fun x => cubeRootMarkedTupleWeight x p (s.mark i) I b.2.1)
      (fun x => measurable_cubeRootMarkedTupleWeight x p I b.2.1 (s.measurable_mark i b.1 I)) b.2.1 b.2.2)
/-- The smooth product cutoff vanishes beyond its support threshold. -/
theorem roughProductWindow_zero_of_ge (x : Scale) {u : ℝ} (hu : x.X * x.log ^ 2 ≤ u) :
    roughProductWindow x u = 0 := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hLog : 0 < x.log := Real.log_pos (by linarith [x.two_le])
  have hDiv : 1 ≤ u / (x.X * x.log ^ 2) := (le_div_iff₀ (by positivity)).mpr (by simpa using hu)
  unfold roughProductWindow
  apply Real.smoothTransition.zero_of_nonpos
  rw [mul_div_assoc]
  linarith only [hDiv]
/-- The radial exponent weight is continuous on the indicated product domain. -/
private theorem continuousOn_radialExponentWeight (x : Scale) {k : ℕ}
    {W : (Fin k → ℝ) → ℝ} (hW : Continuous W) :
    ContinuousOn (fun t : Fin k → ℝ =>
      let n := ∏ i, t i
      (Real.log n * x.damping n * roughProductWindow x n) * W (fun i => roughAtomScale x (t i)))
      (Set.univ.pi fun _ : Fin k => Set.Icc 1 (x.X * x.log ^ 2)) := by
  have hProduct : Continuous (fun t : Fin k → ℝ => ∏ i, t i) := continuous_finsetProd _ (fun i _ => continuous_apply i)
  have hDamp : Continuous x.damping := by unfold Scale.damping; fun_prop
  have hTrunc : Continuous (roughProductWindow x) := by unfold roughProductWindow; fun_prop
  intro t ht
  have ht₀ (i : Fin k) : 0 < t i := zero_lt_one.trans_le (ht i (Set.mem_univ i)).1
  have hLog := (Real.continuousAt_log (Finset.prod_pos (fun i _ => ht₀ i)).ne').comp hProduct.continuousAt
  have hTheta : ContinuousAt (fun y : Fin k → ℝ => fun i => roughAtomScale x (y i)) t := by
    refine continuousAt_pi.mpr fun i => ?_
    let g (y : Fin k → ℝ) := y i
    have hg : ContinuousAt g t := (continuous_apply i).continuousAt
    exact ((Real.continuousAt_log (x := g t) (ht₀ i).ne').comp hg).div_const _
  exact (((hLog.mul (hDamp.continuousAt.comp hProduct.continuousAt)).mul
    (hTrunc.continuousAt.comp hProduct.continuousAt)).mul (hW.continuousAt.comp hTheta)).continuousWithinAt
/-- The windowed tuple weight is continuous on the truncated positive coordinate box. -/
theorem continuousOn_cubeRootWindowTupleWeight (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) {k : ℕ} (j : Fin k → ℕ)
    (window : ∀ l : ℕ, (Fin l → ℕ) → (Fin l → ℝ) → ℝ)
    (hWindow : ContDiff ℝ ∞ (window k j)) :
    ContinuousOn (cubeRootWindowTupleWeight x p part window j)
      (Set.univ.pi fun _ : Fin k => Set.Icc 1 (x.X * x.log ^ 2)) := by
  refine (continuousOn_radialExponentWeight x (contDiff_cubeRootPartLogWindow p part _ hWindow).continuous).congr ?_
  intro t _
  dsimp only [cubeRootWindowTupleWeight, cubeRootPartTupleWeight, cubeRootPartLogWindow]
  rw [cubeRootPartition_weight_eq_smooth p]
  ring
/-- The marked tuple weight is continuous on the truncated positive coordinate box. -/
theorem continuousOn_cubeRootMarkedTupleWeight (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} (j : Fin k → ℕ) (I : Finset (Fin k))
    (mark : ∀ l : ℕ, Finset (Fin l) → (Fin l → ℝ) → ℝ) (hMark : ContDiff ℝ ∞ (mark k I)) :
    ContinuousOn (cubeRootMarkedTupleWeight x p mark I j)
      (Set.univ.pi fun _ : Fin k => Set.Icc 1 (x.X * x.log ^ 2)) := by
  have hD : Continuous (cubeRootDeletionProduct p (k := k)) := by
    unfold cubeRootDeletionProduct
    apply continuous_finsetProd
    intro S _
    have hInterval : Continuous (groupedInterval p.gap p.lower p.upper) := by
      unfold groupedInterval groupedLowerCut
      fun_prop
    exact continuous_const.sub (hInterval.comp (continuous_finsetSum _ (fun i _ => continuous_apply i)))
  let W (θ : Fin k → ℝ) := cubeRootDeletionProduct p θ * cubeRootMarkedMultiplier p mark I j θ / (k.factorial : ℝ)
  have hW : Continuous W := (hD.mul (contDiff_cubeRootMarkedMultiplier p mark I j hMark).continuous).div_const _
  refine (continuousOn_radialExponentWeight x hW).congr ?_
  intro t _
  dsimp only [W, cubeRootMarkedTupleWeight, cubeRootTupleBaseWeight]
  ring
/-- The windowed signal and its reference decompose into their dyadic box components. -/
private theorem cubeRootWindowSignal_eq_sum_dyadic (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (hWindow : ∀ k j, ContDiff ℝ ∞ (window k j)) (x : Scale) :
    let hMeas := fun k j => (hWindow k j).continuous.measurable
    let F := cubeRootCoefficientSignal (fun x => cubeRootWindowCoefficient x p part window)
      (fun x => cubeRootWindowReference x p part window) (fun x => measurable_cubeRootWindowReference x p part hMeas)
    let f := cubeRootWindowBoxSignal p part window hMeas
    F.value x = (ArcSignal.finsetSum (cubeRootLogBoxes x) f).value x ∧
      F.reference x = (ArcSignal.finsetSum (cubeRootLogBoxes x) f).reference x := by
  dsimp only
  constructor
  · funext α
    simp only [cubeRootCoefficientSignal, cubeRootWindowCoefficient_eq_weightedTupleSum, Complex.ofReal_sum,
      Finset.sum_mul, ArcSignal.finsetSum, cubeRootLogBoxes, Finset.sum_sigma,
      cubeRootWindowBoxSignal, cubeRootWeightedBoxSignal]
    rw [Finset.sum_comm]
    refine sum_congr rfl (fun k _ => ?_)
    rw [Finset.sum_comm]
    refine sum_congr rfl (fun j _ => ?_)
    exact cubeRootWeightedFrequencySum_eq_dyadic x _ _ j α (fun t h => by
      simp [cubeRootWindowTupleWeight, cubeRootPartTupleWeight, roughProductWindow_zero_of_ge x h.le])
  · funext q β
    simp only [cubeRootCoefficientSignal, ArcSignal.finsetSum, cubeRootLogBoxes, Finset.sum_sigma,
      cubeRootWindowReference, cubeRootWindowBoxSignal, cubeRootWeightedBoxSignal]
    have hCutoff := Real.one_lt_rpow (by linarith [x.two_le]) p.roughExponent_pos
    refine sum_congr rfl (fun k _ => sum_congr rfl (fun j _ => ?_))
    exact cubeRootWeightedTupleReference_eq_sum_dyadic x _ j q _ β (fun _ => hCutoff)
      (measurable_cubeRootWindowTupleWeight x p part j ((hWindow k j).continuous.measurable))
      (continuousOn_cubeRootWindowTupleWeight x p part j window (hWindow k j)) (fun t h => by
        simp [cubeRootWindowTupleWeight, cubeRootPartTupleWeight, roughProductWindow_zero_of_ge x h.le])
/-- Uniform dyadic box estimates give arc bounds for the windowed signal. -/
theorem cubeRootWindowSignal_hasArcBounds_of_dyadic (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ) (hWindow : ∀ k j, ContDiff ℝ ∞ (window k j)) :
    let hMeas := fun k j => (hWindow k j).continuous.measurable
    let f := cubeRootWindowBoxSignal p part window hMeas
    (∀ η : ℝ, 0 < η → ∃ C Y : ℝ, 0 < C ∧ 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ b ∈ cubeRootLogBoxes x, ArcBounds x ((f b).value x) ((f b).reference x) η C) →
      (cubeRootCoefficientSignal (fun x => cubeRootWindowCoefficient x p part window)
        (fun x => cubeRootWindowReference x p part window)
        (fun x => measurable_cubeRootWindowReference x p part hMeas)).HasArcBounds := by
  intro hMeas f h
  exact ArcSignal.HasArcBounds.of_cubeRootLogBoxes _ f
    (fun x => (cubeRootWindowSignal_eq_sum_dyadic p part window hWindow x).1)
    (fun x => (cubeRootWindowSignal_eq_sum_dyadic p part window hWindow x).2) h
/-- The marked signal and its reference decompose into their dyadic box components. -/
private theorem cubeRootMarkedSignal_eq_sum_dyadic (s : CubeRootMarkedSide ι) (p : CubeRootParameters c)
    (i : ι) (hMark : ∀ k I, ContDiff ℝ ∞ (s.mark i k I)) (x : Scale) :
    (s.markSignal p i).value x = (ArcSignal.finsetSum (cubeRootLogBoxes x) (cubeRootMarkedBoxSignal s p i)).value x ∧
    (s.markSignal p i).reference x = (ArcSignal.finsetSum (cubeRootLogBoxes x) (cubeRootMarkedBoxSignal s p i)).reference x := by
  constructor
  · funext α
    simp only [CubeRootMarkedSide.markSignal, cubeRootCoefficientSignal, cubeRootMarkedCoefficient, Complex.ofReal_sum,
      Finset.sum_mul, ArcSignal.finsetSum, cubeRootLogBoxes, Finset.sum_sigma,
      cubeRootMarkedBoxSignal, cubeRootWeightedBoxSignal]
    rw [Finset.sum_comm]
    refine sum_congr rfl (fun k _ => ?_)
    rw [Finset.sum_comm]
    refine sum_congr rfl (fun j _ => ?_)
    simp_rw [Finset.sum_comm (s := roughAtomTuples x j _)]
    rw [Finset.sum_comm (s := Icc 1 x.H0), Finset.sum_comm (s := cubeRootDyadicBoxes x k)]
    refine sum_congr rfl (fun I _ => ?_)
    exact cubeRootWeightedFrequencySum_eq_dyadic x _ _ j α (fun t h => by
      simp [cubeRootMarkedTupleWeight, cubeRootTupleBaseWeight, roughProductWindow_zero_of_ge x h.le])
  · funext q β
    simp only [CubeRootMarkedSide.markSignal, cubeRootCoefficientSignal, ArcSignal.finsetSum, cubeRootLogBoxes,
      Finset.sum_sigma, cubeRootMarkedReference, cubeRootMarkedBoxSignal, cubeRootWeightedBoxSignal]
    have hX : 1 < x.X := by linarith [x.two_le]
    refine sum_congr rfl (fun k _ => sum_congr rfl (fun j _ => ?_))
    rw [Finset.sum_comm (s := cubeRootDyadicBoxes x k)]
    refine sum_congr rfl (fun I _ => ?_)
    have hCutoff (l : Fin k) : 1 < cubeRootMarkedCutoff x p p.compensationRoughExponent I l := by
      unfold cubeRootMarkedCutoff
      apply Real.one_lt_rpow hX
      split_ifs
      · exact p.roughExponent_pos
      · exact p.roughExponent_pos.trans p.compensationRoughExponent_bounds.1
    exact cubeRootWeightedTupleReference_eq_sum_dyadic x _ j q _ β hCutoff
      (measurable_cubeRootMarkedTupleWeight x p I j (s.measurable_mark i k I))
      (continuousOn_cubeRootMarkedTupleWeight x p j I (s.mark i) (hMark k I)) (fun t h => by
        simp [cubeRootMarkedTupleWeight, cubeRootTupleBaseWeight, roughProductWindow_zero_of_ge x h.le])
/-- Uniform dyadic box estimates give arc bounds for the marked signal. -/
theorem cubeRootMarkedSignal_hasArcBounds_of_dyadic (s : CubeRootMarkedSide ι) (p : CubeRootParameters c)
    (i : ι) (hMark : ∀ k I, ContDiff ℝ ∞ (s.mark i k I))
    (hBox : ∀ η : ℝ, 0 < η → ∃ C Y : ℝ, 0 < C ∧ 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ b ∈ cubeRootLogBoxes x, ArcBounds x ((cubeRootMarkedBoxSignal s p i b).value x)
        ((cubeRootMarkedBoxSignal s p i b).reference x) η C) : (s.markSignal p i).HasArcBounds :=
  ArcSignal.HasArcBounds.of_cubeRootLogBoxes _ (cubeRootMarkedBoxSignal s p i)
    (fun x => (cubeRootMarkedSignal_eq_sum_dyadic s p i hMark x).1)
    (fun x => (cubeRootMarkedSignal_eq_sum_dyadic s p i hMark x).2) hBox

end LeanGoldbach
