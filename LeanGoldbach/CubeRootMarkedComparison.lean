/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkedCoverage

/-! The discrete part of the comparison assembled from direct and marked mode weights. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

/-- One sign's nonnegative measurable modes, boundary window and marked weights. Two supplied real
budget functions select the cheaper nominal compensation for each pair; their bounds are proved at use. -/
structure CubeRootMarkedSide (ι : Type*) where
  modes : Finset ι
  window : ι → ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ
  boundary : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ
  mark : ι → ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ
  window_nonneg : ∀ i k j θ, 0 ≤ window i k j θ
  boundary_nonneg : ∀ k j θ, 0 ≤ boundary k j θ
  mark_nonneg : ∀ i k I θ, 0 ≤ mark i k I θ
  partition : ∀ k j θ, (∑ i ∈ modes, window i k j θ) + boundary k j θ = 1
  measurable_window : ∀ i k j, Measurable (window i k j)
  measurable_boundary : ∀ k j, Measurable (boundary k j)
  measurable_mark : ∀ i k I, Measurable (mark i k I)
  modeDensityBound : ι → ℝ
  markDensityBound : ι → ℝ

namespace CubeRootMarkedSide

variable {ι : Type*} {c : CubeRootCase}

/-- Use all ordered short-block modes with the prescribed marked plateaus and density bounds. -/
def ofOrderedRegions (p : CubeRootParameters c)
    (mark : CubeRootOrderedRegionIndex → ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    (hMark : ∀ i k I θ, 0 ≤ mark i k I θ) (hMeasurable : ∀ i k I, Measurable (mark i k I))
    (modeBound markBound : CubeRootOrderedRegionIndex → ℝ) : CubeRootMarkedSide CubeRootOrderedRegionIndex where
  modes := cubeRootOrderedRegionIndices
  window i := cubeRootOrderedRegionWindow p i.2
  boundary := cubeRootOrderedRegionBoundaryWindow
  mark := mark
  window_nonneg i := cubeRootOrderedRegionWindow_nonneg p i.2
  boundary_nonneg k j θ := by unfold cubeRootOrderedRegionBoundaryWindow; split_ifs <;> norm_num
  mark_nonneg := hMark
  partition := cubeRootOrderedRegionWindows_sum_boundary_eq p
  measurable_window i k j := (contDiff_cubeRootOrderedRegionWindow p i.2 k j).continuous.measurable
  measurable_boundary k j := by
    change Measurable (fun _ : Fin k → ℝ => if k ∈ Finset.Icc 1 groupedMaxAtoms then (0 : ℝ) else 1)
    exact measurable_const
  measurable_mark := hMeasurable
  modeDensityBound := modeBound
  markDensityBound := markBound
/-- Reads a mode value at its natural-number code, defaulting to zero when the code does not decode. -/
private def modeOfCode [Encodable ι] (n : ℕ) (f : ι → ℝ) : ℝ :=
  (Encodable.decode n : Option ι).elim 0 f

/-- Give the actual mode list the natural-number indices used by the cumulative certificate. -/
def natIndexed [Encodable ι] (s : CubeRootMarkedSide ι) : CubeRootMarkedSide ℕ where
  modes := s.modes.map ⟨Encodable.encode, Encodable.encode_injective⟩
  window n k j θ := modeOfCode n (fun i => s.window i k j θ)
  boundary := s.boundary
  mark n k I θ := modeOfCode n (fun i => s.mark i k I θ)
  window_nonneg n k j θ := by
    cases hn : (Encodable.decode n : Option ι) with
    | none => simp [modeOfCode, hn]
    | some i => simpa [modeOfCode, hn] using s.window_nonneg i k j θ
  boundary_nonneg := s.boundary_nonneg
  mark_nonneg n k I θ := by
    cases hn : (Encodable.decode n : Option ι) with
    | none => simp [modeOfCode, hn]
    | some i => simpa [modeOfCode, hn] using s.mark_nonneg i k I θ
  partition k j θ := by
    rw [Finset.sum_map]
    simpa only [Function.Embedding.coeFn_mk, modeOfCode, Encodable.encodek, Option.elim_some]
      using s.partition k j θ
  measurable_window n k j := by
    cases hn : (Encodable.decode n : Option ι) with
    | none => simpa only [modeOfCode, hn, Option.elim_none] using
        (measurable_const : Measurable (fun _ : Fin k → ℝ => (0 : ℝ)))
    | some i => simpa only [modeOfCode, hn, Option.elim_some] using s.measurable_window i k j
  measurable_boundary := s.measurable_boundary
  measurable_mark n k I := by
    cases hn : (Encodable.decode n : Option ι) with
    | none => simpa only [modeOfCode, hn, Option.elim_none] using
        (measurable_const : Measurable (fun _ : Fin k → ℝ => (0 : ℝ)))
    | some i => simpa only [modeOfCode, hn, Option.elim_some] using s.measurable_mark i k I
  modeDensityBound n := modeOfCode n s.modeDensityBound
  markDensityBound n := modeOfCode n s.markDensityBound
/-- The natural indices are exactly the codes of the original modes. -/
theorem mem_natIndexed_modes [Encodable ι] (s : CubeRootMarkedSide ι) (n : ℕ) :
    n ∈ s.natIndexed.modes ↔ ∃ i ∈ s.modes, Encodable.encode i = n :=
  Finset.mem_map
/-- Coding a mode preserves its direct window. -/
@[simp] theorem natIndexed_window_encode [Encodable ι] (s : CubeRootMarkedSide ι) (i : ι) :
    s.natIndexed.window (Encodable.encode i) = s.window i := by
  funext k j θ
  simp [natIndexed, modeOfCode]
/-- Coding a mode preserves its compensation marking function. -/
@[simp] theorem natIndexed_mark_encode [Encodable ι] (s : CubeRootMarkedSide ι) (i : ι) :
    s.natIndexed.mark (Encodable.encode i) = s.mark i := by
  funext k I θ
  simp [natIndexed, modeOfCode]
/-- Coding a mode preserves both its direct and its marked density budgets. -/
@[simp] theorem natIndexed_densityBounds_encode [Encodable ι] (s : CubeRootMarkedSide ι) (i : ι) :
    s.natIndexed.modeDensityBound (Encodable.encode i) = s.modeDensityBound i ∧
      s.natIndexed.markDensityBound (Encodable.encode i) = s.markDensityBound i := by
  simp [natIndexed, modeOfCode]
/-- Arc signal for one sign part restricted to a single mode window. -/
def modeSignal (s : CubeRootMarkedSide ι) (p : CubeRootParameters c) (part : RoughLogPart) (i : ι) : ArcSignal :=
  cubeRootCoefficientSignal (fun x => cubeRootWindowCoefficient x p part (s.window i))
    (fun x => cubeRootWindowReference x p part (s.window i))
    (fun x => measurable_cubeRootWindowReference x p part (s.measurable_window i))
/-- Arc signal for the boundary portion of one sign part. -/
def boundarySignal (s : CubeRootMarkedSide ι) (p : CubeRootParameters c) (part : RoughLogPart) : ArcSignal :=
  cubeRootCoefficientSignal (fun x => cubeRootWindowCoefficient x p part s.boundary)
    (fun x => cubeRootWindowReference x p part s.boundary)
    (fun x => measurable_cubeRootWindowReference x p part s.measurable_boundary)
/-- Compensating arc signal attached to a single mode's marked-subset weight. -/
def markSignal (s : CubeRootMarkedSide ι) (p : CubeRootParameters c) (i : ι) : ArcSignal :=
  cubeRootCoefficientSignal (fun x => cubeRootMarkedCoefficient x p p.compensationRoughExponent (s.mark i))
    (fun x => cubeRootMarkedReference x p p.compensationRoughExponent (s.mark i))
    (fun x => measurable_cubeRootMarkedReference x p p.compensationRoughExponent (s.measurable_mark i))
/-- Finite nonnegative coefficient expansion of a mode-window signal. -/
def modeExpansion (s : CubeRootMarkedSide ι) (p : CubeRootParameters c) (part : RoughLogPart) (i : ι) :
    CubeRootFiniteExpansion (s.modeSignal p part i) :=
  cubeRootCoefficientExpansion _ (fun x => cubeRootWindowCoefficient_nonneg x p part (s.window_nonneg i)) _ _
/-- Finite nonnegative coefficient expansion of the boundary signal. -/
def boundaryExpansion (s : CubeRootMarkedSide ι) (p : CubeRootParameters c) (part : RoughLogPart) :
    CubeRootFiniteExpansion (s.boundarySignal p part) :=
  cubeRootCoefficientExpansion _ (fun x => cubeRootWindowCoefficient_nonneg x p part s.boundary_nonneg) _ _
/-- Finite nonnegative coefficient expansion of a compensation signal. -/
def markExpansion (s : CubeRootMarkedSide ι) (p : CubeRootParameters c) (i : ι) :
    CubeRootFiniteExpansion (s.markSignal p i) :=
  cubeRootCoefficientExpansion _ (fun x => cubeRootMarkedCoefficient_nonneg x p _ (s.mark_nonneg i)) _ _
/-- Combines the mode and boundary coefficient expansions for a full sign part. -/
private def totalExpansion (s : CubeRootMarkedSide ι) (p : CubeRootParameters c) (part : RoughLogPart) :
    CubeRootFiniteExpansion ((ArcSignal.finsetSum s.modes (s.modeSignal p part)).add (s.boundarySignal p part)) :=
  (CubeRootFiniteExpansion.finsetSum s.modes (s.modeExpansion p part)).add (s.boundaryExpansion p part)
/-- The combined expansion recovers the arithmetic coefficient of the full sign part. -/
private theorem totalExpansion_weight (s : CubeRootMarkedSide ι) (p : CubeRootParameters c) (part : RoughLogPart)
    (x : Scale) (n : ℕ) : (s.totalExpansion p part).weight x n = cubeRootPartCoefficient x p part n :=
  cubeRootWindowCoefficients_sum_boundary_eq x p part s.modes s.window s.boundary s.partition n
/-- The sum of mode and boundary signals equals the Fourier sum of the sign part. -/
theorem totalValue_eq (s : CubeRootMarkedSide ι) (p : CubeRootParameters c) (part : RoughLogPart) (x : Scale)
    (α : Circle) : ((ArcSignal.finsetSum s.modes (s.modeSignal p part)).add (s.boundarySignal p part)).value x α =
      cubeRootPartSum x p part α := by
  rw [(s.totalExpansion p part).value_eq]
  unfold cubeRootPartSum
  simp_rw [s.totalExpansion_weight]
/-- Tuple weight times the additive phase at the product of its coordinates. -/
private def referenceIntegrand {k : ℕ} (w : (Fin k → ℝ) → ℝ) (β : ℝ) (t : Fin k → ℝ) : ℂ :=
  (w t : ℂ) * e (β * ∏ i, t i)
/-- The windowed tuple integrand is integrable against the product of mixed coordinate measures. -/
private theorem integrable_windowReference (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {k : ℕ} (q : ℕ) (j g : Fin k → ℕ) (J : Finset (Fin k)) (β : ℝ)
    {window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ}
    (hMeas : Measurable (window k j)) (hBound : ∀ θ, window k j θ ∈ Set.Icc 0 1) :
    Integrable (referenceIntegrand (cubeRootWindowTupleWeight x p part window j) β)
      (Measure.pi (cubeRootTupleMixedCoordinate x q (fun _ => x.X ^ p.roughExponent) j g J)) := by
  let ν := cubeRootTupleMixedCoordinate x q (fun _ => x.X ^ p.roughExponent) j g J
  have hY : 1 < x.X ^ p.roughExponent :=
    Real.one_lt_rpow (by linarith [x.two_le]) p.roughExponent_pos
  let hFinite (i : Fin k) : IsFiniteMeasure (ν i) := finite_cubeRootTupleMixedCoordinate x q _ j g J i hY
  have hPhase : Continuous (fun u : ℝ => e (β * u)) := by unfold e; fun_prop
  have hProduct : Measurable (fun t : Fin k → ℝ => ∏ i, t i) :=
    Finset.measurable_fun_prod _ (fun i _ => measurable_pi_apply i)
  have hWeight := measurable_cubeRootWindowTupleWeight x p part j hMeas
  have hBoth : Measurable (referenceIntegrand (cubeRootWindowTupleWeight x p part window j) β) :=
    (Complex.measurable_ofReal.comp hWeight).mul (hPhase.measurable.comp hProduct)
  obtain ⟨B, hB, hWeightBound⟩ := cubeRootPartTupleWeight_bounded x p part k
  have hUnit (i : Fin k) : ∀ᵐ t ∂Measure.pi ν, 1 ≤ t i :=
    Measure.tendsto_eval_ae_ae.eventually (ae_one_le_cubeRootTupleMixedCoordinate x q _ j g J i)
  refine (integrable_const B).mono' hBoth.aestronglyMeasurable ?_
  filter_upwards [Filter.eventually_all.mpr hUnit] with t ht
  obtain ⟨hn₀, hnB⟩ := hWeightBound t (Finset.one_le_prod₀ fun i _ => ht i)
  have hPhaseNorm (u : ℝ) : ‖e u‖ = 1 := by
    simp [e, Complex.norm_exp, Complex.mul_re, Complex.mul_im]
  have hw := hBound (fun i => roughAtomScale x (t i))
  unfold referenceIntegrand
  rw [norm_mul, hPhaseNorm, mul_one, Complex.norm_real, Real.norm_eq_abs]
  unfold cubeRootWindowTupleWeight
  rw [abs_of_nonneg (mul_nonneg hn₀ hw.1)]
  exact (mul_le_of_le_one_right hn₀ hw.2).trans hnB
/-- Each individual mode window is bounded above by one. -/
private theorem window_le_one (s : CubeRootMarkedSide ι) {i : ι} (hi : i ∈ s.modes)
    (k : ℕ) (j : Fin k → ℕ) (θ : Fin k → ℝ) :
    s.window i k j θ ≤ 1 := by
  calc
    _ ≤ ∑ l ∈ s.modes, s.window l k j θ :=
      Finset.single_le_sum (fun l _ => s.window_nonneg l k j θ) hi
    _ ≤ 1 := by linarith only [s.partition k j θ, s.boundary_nonneg k j θ]
/-- The residual boundary window is at most one. -/
private theorem boundary_le_one (s : CubeRootMarkedSide ι) (k : ℕ) (j : Fin k → ℕ) (θ : Fin k → ℝ) :
    s.boundary k j θ ≤ 1 := by
  have h := Finset.sum_nonneg (fun i _ => s.window_nonneg i k j θ) (s := s.modes)
  linarith only [s.partition k j θ, h]
/-- Summing mode and boundary references recovers the unrestricted reference for this sign part. -/
theorem totalReference_eq (s : CubeRootMarkedSide ι) (p : CubeRootParameters c) (part : RoughLogPart)
    (x : Scale) (q : ℕ) (β : ℝ) :
    ((ArcSignal.finsetSum s.modes (s.modeSignal p part)).add (s.boundarySignal p part)).reference x q β =
      cubeRootWindowReference x p part (fun _ _ _ => 1) q β := by
  classical
  let cut (k : ℕ) (_ : Fin k) := x.X ^ p.roughExponent
  let W (k : ℕ) (j : Fin k → ℕ) (a : ι) := cubeRootWindowTupleWeight x p part (s.window a) j
  let V (k : ℕ) (j : Fin k → ℕ) := cubeRootWindowTupleWeight x p part s.boundary j
  let U (k : ℕ) (j : Fin k → ℕ) := cubeRootWindowTupleWeight x p part (fun _ _ _ => 1) j
  let K := Icc 1 groupedMaxAtoms
  have hLayer (k : ℕ) (j : Fin k → ℕ) :
      (∑ a ∈ s.modes, cubeRootWeightedTupleReference x (cut k) j (W k j a) q β) +
        cubeRootWeightedTupleReference x (cut k) j (V k j) q β =
        cubeRootWeightedTupleReference x (cut k) j (U k j) q β := by
    let I := roughGcdLayers q k
    let marks := (Finset.univ : Finset (Fin k)).powerset.erase ∅
    let A (g : Fin k → ℕ) := gaussPrincipal (q / ∏ i, g i)
    let B (J : Finset (Fin k)) := (-1 : ℂ) ^ (J.card + 1)
    let L (g : Fin k → ℕ) (J : Finset (Fin k)) (w : (Fin k → ℝ) → ℝ) :=
      ∫ t, referenceIntegrand w β t ∂Measure.pi (cubeRootTupleMixedCoordinate x q (cut k) j g J)
    have hIntegral (g : Fin k → ℕ) (J : Finset (Fin k)) :
        (∑ a ∈ s.modes, L g J (W k j a)) + L g J (V k j) = L g J (U k j) := by
      have hW a ha := integrable_windowReference x p part q j g J β (s.measurable_window a k j)
        (fun θ => ⟨s.window_nonneg a k j θ, s.window_le_one ha k j θ⟩)
      have hV := integrable_windowReference x p part q j g J β (s.measurable_boundary k j)
        (fun θ => ⟨s.boundary_nonneg k j θ, s.boundary_le_one k j θ⟩)
      dsimp only [L]
      rw [← integral_finsetSum s.modes hW, ← integral_add (integrable_finsetSum s.modes hW) hV]
      apply integral_congr_ae
      filter_upwards with t
      have heq : (∑ a ∈ s.modes, W k j a t) + V k j t = U k j t := by
        simp only [W, V, U, cubeRootWindowTupleWeight, ← Finset.mul_sum, ← mul_add, s.partition, mul_one]
      simp only [referenceIntegrand, ← Finset.sum_mul, ← add_mul, ← Complex.ofReal_sum, ← Complex.ofReal_add]
      exact congrArg (fun v : ℝ => (v : ℂ) * e (β * ∏ i, t i)) heq
    change (∑ a ∈ s.modes, ∑ g ∈ I, A g * ∑ J ∈ marks, B J * L g J (W k j a)) +
      (∑ g ∈ I, A g * ∑ J ∈ marks, B J * L g J (V k j)) =
      ∑ g ∈ I, A g * ∑ J ∈ marks, B J * L g J (U k j)
    rw [Finset.sum_comm, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun g _ => ?_
    simp only [← Finset.mul_sum, ← mul_add]
    congr 1
    rw [Finset.sum_comm, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun J _ => ?_
    rw [← Finset.mul_sum, ← mul_add, hIntegral]
  rw [ArcSignal.add_reference]
  change (∑ a ∈ s.modes, ∑ k ∈ K, ∑ j ∈ roughExponents k groupedMaxAtoms,
    cubeRootWeightedTupleReference x (cut k) j (W k j a) q β) +
      (∑ k ∈ K, ∑ j ∈ roughExponents k groupedMaxAtoms, cubeRootWeightedTupleReference x (cut k) j (V k j) q β) =
      ∑ k ∈ K, ∑ j ∈ roughExponents k groupedMaxAtoms, cubeRootWeightedTupleReference x (cut k) j (U k j) q β
  rw [Finset.sum_comm, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Finset.sum_comm, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun j _ => hLayer k j
/-- The logarithmic arc reference is the difference of the unrestricted positive and negative references. -/
theorem logReference_eq_parts (x : Scale) (p : CubeRootParameters c) (q : ℕ) (β : ℝ) :
    cubeRootLogReference x p q β =
      cubeRootWindowReference x p .positive (fun _ _ _ => 1) q β -
        cubeRootWindowReference x p .negative (fun _ _ _ => 1) q β := by
  unfold cubeRootLogReference cubeRootWindowReference cubeRootWeightedTupleReference
  simp only [← Finset.sum_sub_distrib, ← mul_sub]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ =>
    Finset.sum_congr rfl fun g _ => congrArg (fun z => gaussPrincipal (q / ∏ i, g i) * z) ?_
  refine Finset.sum_congr rfl fun J _ => congrArg (fun z => (-1 : ℂ) ^ (J.card + 1) * z) ?_
  have hOne (part : RoughLogPart) :=
    integrable_windowReference x p part q j g J β (window := fun _ _ _ => 1) measurable_const
      (fun _ => ⟨zero_le_one, le_rfl⟩)
  change _ = (∫ t, referenceIntegrand (cubeRootWindowTupleWeight x p .positive (fun _ _ _ => 1) j) β t
      ∂Measure.pi (cubeRootTupleMixedCoordinate x q (fun _ => x.X ^ p.roughExponent) j g J)) -
    (∫ t, referenceIntegrand (cubeRootWindowTupleWeight x p .negative (fun _ _ _ => 1) j) β t
      ∂Measure.pi (cubeRootTupleMixedCoordinate x q (fun _ => x.X ^ p.roughExponent) j g J))
  rw [← integral_sub (hOne .positive) (hOne .negative)]
  apply integral_congr_ae
  filter_upwards with t
  simp [referenceIntegrand, cubeRootWindowTupleWeight, cubeRootLogTupleWeight_eq_parts, Complex.ofReal_sub, sub_mul]

end CubeRootMarkedSide

variable {ι κ : Type*} {c : CubeRootCase}
/-- Signed comparison pairing the chosen positive and negative modes with their opposite-side marks. -/
def cubeRootMarkedComparison (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) : CubeRootComparison ι κ where
  positiveModes := pos.modes
  negativeModes := neg.modes
  positive := pos.modeSignal p .positive
  negative := neg.modeSignal p .negative
  positiveCompensation := pos.markSignal p
  negativeCompensation := neg.markSignal p
  positiveBoundary := pos.boundarySignal p .positive
  negativeBoundary := neg.boundarySignal p .negative
  positiveDensityBound := pos.modeDensityBound
  negativeDensityBound := neg.modeDensityBound
  positiveCompensationDensityBound := pos.markDensityBound
  negativeCompensationDensityBound := neg.markDensityBound
/-- Finite discrete expansions for all terms of the marked comparison. -/
def cubeRootMarkedComparison_expansion (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) :
    CubeRootDiscreteExpansion (cubeRootMarkedComparison p pos neg) where
  positive := pos.modeExpansion p .positive
  negative := neg.modeExpansion p .negative
  positiveCompensation := pos.markExpansion p
  negativeCompensation := neg.markExpansion p
  positiveBoundary := pos.boundaryExpansion p .positive
  negativeBoundary := neg.boundaryExpansion p .negative
/-- The actual value of the assembled comparison equals the logarithmic signal at each frequency. -/
theorem cubeRootMarkedComparison_value_eq (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (x : Scale) (α : Circle) :
    (cubeRootMarkedComparison p pos neg).comparisonSignal.value x α = (cubeRootLogSignal p).value x α := by
  let m := cubeRootMarkedComparison p pos neg
  change m.positiveSum.value x α - m.negativeSum.value x α = (cubeRootLogSignal p).value x α
  rw [cubeRootLogSignal_value_eq_parts]
  exact congrArg₂ (· - ·) (pos.totalValue_eq p .positive x α) (neg.totalValue_eq p .negative x α)
/-- Identifies the marked comparison signal, including its references, with the logarithmic signal. -/
theorem cubeRootMarkedComparison_signal_eq (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) :
    (cubeRootMarkedComparison p pos neg).comparisonSignal = cubeRootLogSignal p := by
  let F := (cubeRootMarkedComparison p pos neg).comparisonSignal
  let G := cubeRootLogSignal p
  have hValue : F.value = G.value :=
    funext fun x => funext fun α => cubeRootMarkedComparison_value_eq p pos neg x α
  have hRef : F.reference = G.reference := by
    ext x q β
    change ((ArcSignal.finsetSum pos.modes (pos.modeSignal p .positive)).add
      (pos.boundarySignal p .positive)).reference x q β -
        ((ArcSignal.finsetSum neg.modes (neg.modeSignal p .negative)).add
          (neg.boundarySignal p .negative)).reference x q β = cubeRootLogReference x p q β
    rw [pos.totalReference_eq, neg.totalReference_eq, CubeRootMarkedSide.logReference_eq_parts]
  have hExt (f g : ArcSignal) (hv : f.value = g.value) (hr : f.reference = g.reference) : f = g := by
    cases f
    cases g
    simpa using And.intro hv hr
  exact hExt F G hValue hRef
/-- Provides bounds for the separate sign-part coefficients of the marked comparison expansion. -/
theorem cubeRootMarkedComparison_partBounds (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (x : Scale) (n : ℕ) :
    let e := cubeRootMarkedComparison_expansion p pos neg
    e.positiveSum.coeff x n ≤ cubeRootPartCoefficient x p .positive n ∧
      e.negativeSum.coeff x n ≤ cubeRootPartCoefficient x p .negative n := by
  intro e
  change (pos.totalExpansion p .positive).coeff x n ≤ cubeRootPartCoefficient x p .positive n ∧
    (neg.totalExpansion p .negative).coeff x n ≤ cubeRootPartCoefficient x p .negative n
  unfold CubeRootFiniteExpansion.coeff
  rw [pos.totalExpansion_weight, neg.totalExpansion_weight]
  split_ifs
  · exact ⟨le_rfl, le_rfl⟩
  · exact ⟨cubeRootPartCoefficient_nonneg _ _ _ _, cubeRootPartCoefficient_nonneg _ _ _ _⟩
/-- Assembles the assumed mode and boundary coverage into central coverage of the whole comparison. -/
theorem cubeRootMarkedComparison_centralCover (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (x : Scale) (n : ℕ)
    (hPos : ∀ i ∈ pos.modes, cubeRootWindowCoefficient x p .positive (pos.window i) n ≤
      cubeRootMarkedCoefficient x p p.compensationRoughExponent (pos.mark i) n)
    (hNeg : ∀ j ∈ neg.modes, cubeRootWindowCoefficient x p .negative (neg.window j) n ≤
      cubeRootMarkedCoefficient x p p.compensationRoughExponent (neg.mark j) n)
    (hBoundary : cubeRootPartCoefficient x p .positive n ≤
      ∑ i ∈ pos.modes, cubeRootMarkedCoefficient x p p.compensationRoughExponent (pos.mark i) n) :
    (cubeRootMarkedComparison_expansion p pos neg).CentralCover x n := by
  let e := cubeRootMarkedComparison_expansion p pos neg
  change e.CentralCover x n
  unfold CubeRootDiscreteExpansion.CentralCover
  refine ⟨?_, ?_, ?_⟩
  · intro i hi
    change (pos.modeExpansion p .positive i).coeff x n ≤ (pos.markExpansion p i).coeff x n
    unfold CubeRootFiniteExpansion.coeff
    split_ifs
    · exact hPos i hi
    · exact le_rfl
  · intro j hj
    change (neg.modeExpansion p .negative j).coeff x n ≤ (neg.markExpansion p j).coeff x n
    unfold CubeRootFiniteExpansion.coeff
    split_ifs
    · exact hNeg j hj
    · exact le_rfl
  · by_cases hn : n ∈ Icc 1 x.H0
    · refine (cubeRootMarkedComparison_partBounds p pos neg x n).1.trans ?_
      rw [e.positiveCompensationSum_coeff]
      change cubeRootPartCoefficient x p .positive n ≤ ∑ i ∈ pos.modes, (pos.markExpansion p i).coeff x n
      simpa [CubeRootFiniteExpansion.coeff, hn, CubeRootMarkedSide.markExpansion, cubeRootCoefficientExpansion]
        using hBoundary
    · have hZero : e.positiveSum.coeff x n = 0 := by simp [CubeRootFiniteExpansion.coeff, hn]
      rw [hZero]
      exact e.positiveCompensationSum.coeff_nonneg x n
/-- Derives central coverage when the boundary coefficient vanishes and individual modes are covered. -/
theorem cubeRootMarkedComparison_centralCover_of_boundary_zero (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (x : Scale) (n : ℕ)
    (hPos : ∀ i ∈ pos.modes, cubeRootWindowCoefficient x p .positive (pos.window i) n ≤
      cubeRootMarkedCoefficient x p p.compensationRoughExponent (pos.mark i) n)
    (hNeg : ∀ j ∈ neg.modes, cubeRootWindowCoefficient x p .negative (neg.window j) n ≤
      cubeRootMarkedCoefficient x p p.compensationRoughExponent (neg.mark j) n)
    (hBoundary : cubeRootWindowCoefficient x p .positive pos.boundary n = 0) :
    (cubeRootMarkedComparison_expansion p pos neg).CentralCover x n := by
  apply cubeRootMarkedComparison_centralCover p pos neg x n hPos hNeg
  have hPartition := cubeRootWindowCoefficients_sum_boundary_eq x p .positive pos.modes pos.window
    pos.boundary pos.partition n
  rw [hBoundary, add_zero] at hPartition
  rw [← hPartition]
  exact sum_le_sum hPos

section PrefixMarkedComparison

attribute [local irreducible] cubeRootOrderedRegionIndices
/-- Constructs a smooth prefix-projection plateau for one ordered region at the 31/200 saving. -/
private theorem exists_cubeRootPrefixModePlateau31 (p : CubeRootParameters .saving31Over200)
    (i : CubeRootOrderedRegionIndex)
    (hi : i ∈ cubeRootOrderedRegionIndices ∧ (cubeRootClosedRegion p i.2).Nonempty) :
    ∃ plateau : (Fin (cubeRootPrefixMarks i.1).card → ℝ) → ℝ, ContDiff ℝ ∞ plateau ∧
      (∀ a, plateau a ∈ Set.Icc 0 1) ∧
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
        (n : ℝ) ≤ 2 * x.X → Squarefree n → ∀ part : RoughLogPart,
        cubeRootWindowCoefficient x p part (cubeRootOrderedRegionWindow p i.2) n ≤
          cubeRootMarkedCoefficient x p p.compensationRoughExponent
            (cubeRootProjectedMarkWeight (fun a => part.multiplier (cubeRootPatternMultiplier i.2 : ℝ) * plateau a)) n := by
  let I := cubeRootPrefixMarks i.1
  obtain ⟨θ, hθ⟩ := hi.2
  obtain ⟨hI, _, hLong⟩ := cubeRootClosedRegion31_prefixMark p hθ
  have hProper : I ≠ Finset.univ := by
    intro hEq
    change p.upper ≤ roughBlockScale θ (Finset.univ \ I) at hLong
    rw [hEq, Finset.sdiff_self, roughBlockScale, Finset.sum_empty] at hLong
    norm_num [CubeRootParameters.upper, CubeRootCase.endpoint] at hLong
  obtain ⟨w, hSmooth, hRange, _, Y, hY, hCover⟩ := eventually_cubeRootOrderedRegionCompensation_covers p
    (mem_cubeRootOrderedRegionIndices.mp hi.1).2 I hI hProper (fun _ ht => (cubeRootClosedRegion31_prefixMark p ht).2.2)
    Set.univ isOpen_univ (fun _ _ => Set.mem_univ _)
  exact ⟨w, hSmooth, hRange, Y, hY, hCover⟩

/-- On active nonempty regions, use the two-coordinate quartic weight on the negative four-atom layer
and a projected prefix weight on the other layers. Ineligible mode indices receive zero. -/
def cubeRootPrefixModeMark31 (p : CubeRootParameters .saving31Over200) (part : RoughLogPart)
    (i : CubeRootOrderedRegionIndex) : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ := by
  classical
  exact if hi : i ∈ cubeRootOrderedRegionIndices ∧ (cubeRootClosedRegion p i.2).Nonempty then
    if i.1 = 4 ∧ part = .negative then cubeRootQuarticMarkWeight p else
      cubeRootProjectedMarkWeight (fun a => part.multiplier (cubeRootPatternMultiplier i.2 : ℝ) *
        (exists_cubeRootPrefixModePlateau31 p i hi).choose a)
  else fun _ _ _ => 0
/-- Each ordered-mode prefix marking weight is nonnegative. -/
theorem cubeRootPrefixModeMark31_nonneg (p : CubeRootParameters .saving31Over200) (part : RoughLogPart)
    (i : CubeRootOrderedRegionIndex) (k : ℕ) (I : Finset (Fin k)) (θ : Fin k → ℝ) :
    0 ≤ cubeRootPrefixModeMark31 p part i k I θ := by
  classical
  unfold cubeRootPrefixModeMark31
  split_ifs with hi hFour
  · exact cubeRootQuarticMarkWeight_nonneg p k I θ
  · exact cubeRootProjectedMarkWeight_nonneg (fun a => mul_nonneg (part.multiplier_nonneg _)
      ((exists_cubeRootPrefixModePlateau31 p i hi).choose_spec.2.1 a).1) k I θ
  · exact le_rfl
/-- The prefix marking weight for an ordered mode is smooth. -/
theorem contDiff_cubeRootPrefixModeMark31 (p : CubeRootParameters .saving31Over200) (part : RoughLogPart)
    (i : CubeRootOrderedRegionIndex) (k : ℕ) (I : Finset (Fin k)) :
    ContDiff ℝ ∞ (cubeRootPrefixModeMark31 p part i k I) := by
  classical
  unfold cubeRootPrefixModeMark31
  split_ifs with hi hFour
  · exact contDiff_cubeRootQuarticMarkWeight p k I
  · exact contDiff_cubeRootProjectedMarkWeight
      (contDiff_const.mul (exists_cubeRootPrefixModePlateau31 p i hi).choose_spec.1) k I
  · exact contDiff_const

/-- The ordinary modes use a bounded smooth marker on the designated prime coordinates. -/
theorem cubeRootPrefixModeMark31_exists_smooth_projected (p : CubeRootParameters .saving31Over200)
    (part : RoughLogPart) (i : CubeRootOrderedRegionIndex)
    (hi : i ∈ cubeRootOrderedRegionIndices ∧ (cubeRootClosedRegion p i.2).Nonempty)
    (hOrd : ¬ (i.1 = 4 ∧ part = .negative)) :
    ∃ w : (Fin (cubeRootPrefixMarks i.1).card → ℝ) → ℝ, ContDiff ℝ ∞ w ∧
      (∀ a, |w a| ≤ part.multiplier (cubeRootPatternMultiplier i.2 : ℝ)) ∧
      cubeRootPrefixModeMark31 p part i = cubeRootProjectedMarkWeight w := by
  let h := exists_cubeRootPrefixModePlateau31 p i hi
  let C := part.multiplier (cubeRootPatternMultiplier i.2 : ℝ)
  have hC : 0 ≤ C := part.multiplier_nonneg _
  refine ⟨fun a => C * h.choose a, contDiff_const.mul h.choose_spec.1, fun a => ?_, ?_⟩
  · obtain ⟨hl, hu⟩ := h.choose_spec.2.1 a
    rw [abs_of_nonneg (mul_nonneg hC hl)]
    exact mul_le_of_le_one_right hC hu
  · simp only [cubeRootPrefixModeMark31, dite_eq_left hi, ite_eq_right hOrd, C]
/-- For large central squarefree integers the prefix marks cover their corresponding ordered-mode coefficients. -/
private theorem eventually_cubeRootPrefixModeMark31_covers (p : CubeRootParameters .saving31Over200)
    (part : RoughLogPart) (i : CubeRootOrderedRegionIndex) (hi : i ∈ cubeRootOrderedRegionIndices) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → Squarefree n →
      cubeRootWindowCoefficient x p part (cubeRootOrderedRegionWindow p i.2) n ≤
        cubeRootMarkedCoefficient x p p.compensationRoughExponent (cubeRootPrefixModeMark31 p part i) n := by
  classical
  by_cases hRegion : (cubeRootClosedRegion p i.2).Nonempty
  · rw [cubeRootPrefixModeMark31, dite_eq_left ⟨hi, hRegion⟩]
    by_cases hFour : i.1 = 4 ∧ part = .negative
    · rw [ite_eq_left hFour]
      rcases i with ⟨m, short⟩
      rcases hFour with ⟨hm, rfl⟩
      change m = 4 at hm
      subst m
      exact eventually_cubeRootOrderedQuarticCompensation_covers p (mem_cubeRootOrderedRegionIndices.mp hi).2
    · rw [ite_eq_right hFour]
      obtain ⟨Y, hY, hCover⟩ := (exists_cubeRootPrefixModePlateau31 p i ⟨hi, hRegion⟩).choose_spec.2.2
      exact ⟨Y, hY, fun x n hx hlo hhi hSq => hCover x n hx hlo hhi hSq part⟩
  · rw [cubeRootPrefixModeMark31, dite_eq_right (fun h => hRegion h.2)]
    obtain ⟨Y, hY, hZero⟩ := eventually_cubeRootOrderedRegionCoefficient_eq_zero_of_empty p hRegion
    refine ⟨Y, hY, fun x n hx hlo hhi _ => ?_⟩
    rw [hZero x n hx hlo hhi part]
    exact cubeRootMarkedCoefficient_nonneg x p _ (fun _ _ _ => le_rfl) n

/-- The direct windows and discrete marked weights of each sign at 31/200.
The density bounds are supplied for these same windows and marks. -/
def cubeRootPrefixMarkedSide31 (p : CubeRootParameters .saving31Over200) (part : RoughLogPart)
    (b d : CubeRootOrderedRegionIndex → ℝ) : CubeRootMarkedSide CubeRootOrderedRegionIndex :=
  CubeRootMarkedSide.ofOrderedRegions p (cubeRootPrefixModeMark31 p part) (cubeRootPrefixModeMark31_nonneg p part)
    (fun i k I => (contDiff_cubeRootPrefixModeMark31 p part i k I).continuous.measurable) b d
/-- Chooses one large-scale threshold simultaneously for both signs and every ordered prefix mode. -/
private theorem exists_cubeRootPrefixModeMarks31_start (p : CubeRootParameters .saving31Over200) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ part : RoughLogPart, ∀ i ∈ cubeRootOrderedRegionIndices,
      ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) → (n : ℝ) ≤ 2 * x.X → Squarefree n →
      cubeRootWindowCoefficient x p part (cubeRootOrderedRegionWindow p i.2) n ≤
        cubeRootMarkedCoefficient x p p.compensationRoughExponent (cubeRootPrefixModeMark31 p part i) n := by
  have hEach (part : RoughLogPart) : ∀ᶠ Y : ℝ in Filter.atTop, ∀ i ∈ cubeRootOrderedRegionIndices,
      ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) → (n : ℝ) ≤ 2 * x.X → Squarefree n →
      cubeRootWindowCoefficient x p part (cubeRootOrderedRegionWindow p i.2) n ≤
        cubeRootMarkedCoefficient x p p.compensationRoughExponent (cubeRootPrefixModeMark31 p part i) n := by
    apply (Filter.eventually_all_finset _).mpr
    intro i hi
    obtain ⟨Y, _, hCover⟩ := eventually_cubeRootPrefixModeMark31_covers p part i hi
    filter_upwards [Filter.eventually_ge_atTop Y] with X hX x n hx hlo hhi hSq
    exact hCover x n (hX.trans hx) hlo hhi hSq
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp
    ((Filter.eventually_ge_atTop (2 : ℝ)).and ((hEach .positive).and (hEach .negative)))
  obtain ⟨hY₂, hPos, hNeg⟩ := hY Y le_rfl
  refine ⟨Y, hY₂, fun part => ?_⟩
  cases part
  · exact hPos
  · exact hNeg

/-- The positive and negative modes use one common starting scale for the central cover. -/
theorem eventually_cubeRootPrefixMarkedComparison31_centralCover (p : CubeRootParameters .saving31Over200)
    (bPos dPos bNeg dNeg : CubeRootOrderedRegionIndex → ℝ) :
    let pos := cubeRootPrefixMarkedSide31 p .positive bPos dPos
    let neg := cubeRootPrefixMarkedSide31 p .negative bNeg dNeg
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → Squarefree n → (cubeRootMarkedComparison_expansion p pos neg).CentralCover x n := by
  intro pos neg
  obtain ⟨Y, hY, hCover⟩ := exists_cubeRootPrefixModeMarks31_start p
  refine ⟨Y, hY, fun x n hx hlo hhi hSq => ?_⟩
  refine cubeRootMarkedComparison_centralCover_of_boundary_zero p pos neg x n
    (fun i hi => hCover .positive i hi x n hx hlo hhi hSq) (fun i hi => hCover .negative i hi x n hx hlo hhi hSq) ?_
  exact cubeRootOrderedRegionBoundaryCoefficient_eq_zero x p .positive n

end PrefixMarkedComparison
/-- Reindexing both sides of a comparison by natural numbers preserves central coverage. -/
theorem cubeRootMarkedComparison_natIndexed_centralCover [Encodable ι] [Encodable κ]
    (p : CubeRootParameters c) (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (x : Scale) (n : ℕ)
    (hPos : ∀ i ∈ pos.modes, cubeRootWindowCoefficient x p .positive (pos.window i) n ≤
      cubeRootMarkedCoefficient x p p.compensationRoughExponent (pos.mark i) n)
    (hNeg : ∀ j ∈ neg.modes, cubeRootWindowCoefficient x p .negative (neg.window j) n ≤
      cubeRootMarkedCoefficient x p p.compensationRoughExponent (neg.mark j) n)
    (hBoundary : cubeRootWindowCoefficient x p .positive pos.boundary n = 0) :
    (cubeRootMarkedComparison_expansion p pos.natIndexed neg.natIndexed).CentralCover x n := by
  refine cubeRootMarkedComparison_centralCover_of_boundary_zero p pos.natIndexed neg.natIndexed x n ?_ ?_ hBoundary
  · intro a ha
    obtain ⟨i, hi, rfl⟩ := (pos.mem_natIndexed_modes a).mp ha
    simpa only [CubeRootMarkedSide.natIndexed_window_encode, CubeRootMarkedSide.natIndexed_mark_encode] using hPos i hi
  · intro a ha
    obtain ⟨i, hi, rfl⟩ := (neg.mem_natIndexed_modes a).mp ha
    simpa only [CubeRootMarkedSide.natIndexed_window_encode, CubeRootMarkedSide.natIndexed_mark_encode] using hNeg i hi

section PrefixNatComparison

attribute [local irreducible] cubeRootOrderedRegionIndices

/-- The same 31/200 discrete comparison in the indexing of the cumulative certificate. -/
theorem eventually_cubeRootPrefixMarkedComparison31_natIndexed_centralCover (p : CubeRootParameters .saving31Over200)
    (bPos dPos bNeg dNeg : CubeRootOrderedRegionIndex → ℝ) :
    let pos := cubeRootPrefixMarkedSide31 p .positive bPos dPos
    let neg := cubeRootPrefixMarkedSide31 p .negative bNeg dNeg
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → Squarefree n →
      (cubeRootMarkedComparison_expansion p pos.natIndexed neg.natIndexed).CentralCover x n := by
  intro pos neg
  obtain ⟨Y, hY, hCover⟩ := exists_cubeRootPrefixModeMarks31_start p
  refine ⟨Y, hY, fun x n hx hlo hhi hSq => ?_⟩
  refine cubeRootMarkedComparison_natIndexed_centralCover p pos neg x n
    (fun i hi => hCover .positive i hi x n hx hlo hhi hSq) (fun i hi => hCover .negative i hi x n hx hlo hhi hSq) ?_
  exact cubeRootOrderedRegionBoundaryCoefficient_eq_zero x p .positive n

end PrefixNatComparison

end LeanGoldbach
