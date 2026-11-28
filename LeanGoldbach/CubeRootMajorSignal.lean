/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkedComparison
import LeanGoldbach.CubeRootArcBounds

/-! The actual direct and marked references on the small major arcs. -/

noncomputable section

open Finset

namespace LeanGoldbach

variable {c : CubeRootCase} {ι κ : Type*}
/-- Factors the principal Gauss term out of a windowed arc reference under the local hypotheses. -/
theorem cubeRootWindowReference_eq_gaussPrincipal_mul (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    {q : ℕ} (hq : 1 ≤ q) (hqy : (q : ℝ) ≤ x.X ^ p.roughExponent) (β : ℝ) :
    cubeRootWindowReference x p part window q β =
      gaussPrincipal q * cubeRootWindowReference x p part window 1 β := by
  unfold cubeRootWindowReference
  simp_rw [Finset.mul_sum]
  exact Finset.sum_congr rfl (fun k _ => Finset.sum_congr rfl (fun j _ =>
    cubeRootWeightedTupleReference_eq_gaussPrincipal_mul x _ j _ hq (fun _ => hqy) β))
/-- Factors the principal Gauss term out of the marked arc reference under the local hypotheses. -/
theorem cubeRootMarkedReference_eq_gaussPrincipal_mul (x : Scale) (p : CubeRootParameters c)
    {z : ℝ} (hz : p.roughExponent ≤ z)
    (markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    {q : ℕ} (hq : 1 ≤ q) (hqy : (q : ℝ) ≤ x.X ^ p.roughExponent) (β : ℝ) :
    cubeRootMarkedReference x p z markWeight q β =
      gaussPrincipal q * cubeRootMarkedReference x p z markWeight 1 β := by
  unfold cubeRootMarkedReference
  simp_rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun k _ => Finset.sum_congr rfl (fun j _ => Finset.sum_congr rfl (fun I _ => ?_)))
  apply cubeRootWeightedTupleReference_eq_gaussPrincipal_mul x _ j _ hq _ β
  intro i
  refine hqy.trans (Real.rpow_le_rpow_of_exponent_le (by linarith [x.two_le]) ?_)
  split_ifs <;> first | exact le_rfl | exact hz

/-- The selected compensation and the direct factor have the same Gauss factor,
including the two products involving boundary windows. -/
theorem cubeRootMarkedComparison_crossReferences_eq_gaussPrincipal_mul (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (x : Scale)
    {q : ℕ} (hq : 1 ≤ q) (hqy : (q : ℝ) ≤ x.X ^ p.roughExponent) (β : ℝ)
    (k : (ι × κ) ⊕ Bool) :
    let m := cubeRootMarkedComparison p pos neg
    (m.crossFactors k).1.reference x q β = gaussPrincipal q * (m.crossFactors k).1.reference x 1 β ∧
    (m.crossFactors k).2.reference x q β = gaussPrincipal q * (m.crossFactors k).2.reference x 1 β := by
  let m := cubeRootMarkedComparison p pos neg
  have hPos (i : ι) := cubeRootMarkedReference_eq_gaussPrincipal_mul x p
    p.compensationRoughExponent_bounds.1.le (pos.mark i) hq hqy β
  have hNeg (j : κ) := cubeRootMarkedReference_eq_gaussPrincipal_mul x p
    p.compensationRoughExponent_bounds.1.le (neg.mark j) hq hqy β
  change (m.crossFactors k).1.reference x q β = gaussPrincipal q * (m.crossFactors k).1.reference x 1 β ∧
    (m.crossFactors k).2.reference x q β = gaussPrincipal q * (m.crossFactors k).2.reference x 1 β
  rcases k with ⟨i, j⟩ | b
  · change (m.crossPair i j).1.reference x q β = gaussPrincipal q * (m.crossPair i j).1.reference x 1 β ∧
      (m.crossPair i j).2.reference x q β = gaussPrincipal q * (m.crossPair i j).2.reference x 1 β
    unfold CubeRootComparison.crossPair
    split_ifs
    · exact ⟨hPos i, cubeRootWindowReference_eq_gaussPrincipal_mul x p .negative (neg.window j) hq hqy β⟩
    · exact ⟨hNeg j, cubeRootWindowReference_eq_gaussPrincipal_mul x p .positive (pos.window i) hq hqy β⟩
  · cases b
    · refine ⟨?_, cubeRootWindowReference_eq_gaussPrincipal_mul x p .negative neg.boundary hq hqy β⟩
      change (∑ i ∈ pos.modes, cubeRootMarkedReference x p p.compensationRoughExponent (pos.mark i) q β) =
        gaussPrincipal q * ∑ i ∈ pos.modes, cubeRootMarkedReference x p p.compensationRoughExponent (pos.mark i) 1 β
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl (fun i _ => hPos i)
    · refine ⟨?_, cubeRootWindowReference_eq_gaussPrincipal_mul x p .positive pos.boundary hq hqy β⟩
      change (∑ j ∈ neg.modes, cubeRootMarkedReference x p p.compensationRoughExponent (neg.mark j) q β) =
        gaussPrincipal q * ∑ j ∈ neg.modes, cubeRootMarkedReference x p p.compensationRoughExponent (neg.mark j) 1 β
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl (fun j _ => hNeg j)
/-- The local reference of the marked comparison carries the square of the principal Gauss factor. -/
theorem cubeRootMarkedComparison_localMajorReference_eq_gaussPrincipal_sq (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (x : Scale)
    {q : ℕ} (hq : 1 ≤ q) (hqy : (q : ℝ) ≤ x.X ^ p.roughExponent) (β : ℝ) :
    (cubeRootMarkedComparison p pos neg).localMajorReference x q β =
      gaussPrincipal q ^ 2 * (cubeRootMarkedComparison p pos neg).localMajorReference x 1 β := by
  apply CubeRootComparison.localMajorReference_eq_gaussPrincipal_sq
  · rw [cubeRootMarkedComparison_signal_eq]
    exact cubeRootLogReference_eq_gaussPrincipal_mul x p hq hqy β
  · exact fun k _ => cubeRootMarkedComparison_crossReferences_eq_gaussPrincipal_mul p pos neg x hq hqy β k

/-- The all-continuous factors use the same selection rule as the discrete comparison. -/
def cubeRootMarkedCrossContinuousReferences (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) :
    (ι × κ) ⊕ Bool → (Scale → ℝ → ℂ) × (Scale → ℝ → ℂ)
  | .inl (i, j) =>
    if pos.markDensityBound i * neg.modeDensityBound j ≤ pos.modeDensityBound i * neg.markDensityBound j then
      (fun x => cubeRootMarkedContinuousReference x p p.compensationRoughExponent (pos.mark i),
        fun x => cubeRootWindowContinuousReference x p .negative (neg.window j))
    else
      (fun x => cubeRootMarkedContinuousReference x p p.compensationRoughExponent (neg.mark j),
        fun x => cubeRootWindowContinuousReference x p .positive (pos.window i))
  | .inr false =>
    (fun x β => ∑ i ∈ pos.modes, cubeRootMarkedContinuousReference x p p.compensationRoughExponent (pos.mark i) β,
      fun x => cubeRootWindowContinuousReference x p .negative neg.boundary)
  | .inr true =>
    (fun x β => ∑ j ∈ neg.modes, cubeRootMarkedContinuousReference x p p.compensationRoughExponent (neg.mark j) β,
      fun x => cubeRootWindowContinuousReference x p .positive pos.boundary)
/-- Continuous major-arc kernel for the chosen pair of marked sign decompositions. -/
def cubeRootMarkedMajorKernel (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) : Scale → ℝ → ℂ :=
  (cubeRootMarkedComparison p pos neg).continuousMajorKernel (fun x => cubeRootLogContinuousReference x p)
    (fun k => (cubeRootMarkedCrossContinuousReferences p pos neg k).1)
    (fun k => (cubeRootMarkedCrossContinuousReferences p pos neg k).2)
/-- The continuous windowed reference is measurable in frequency. -/
private theorem measurable_cubeRootWindowContinuousReference (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) {window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ}
    (hWindow : ∀ k : ℕ, Measurable (window k (fun _ => 1))) :
    Measurable (cubeRootWindowContinuousReference x p part window) :=
  Finset.measurable_sum _ (fun k _ => measurable_cubeRootContinuousTupleReference x _
    (measurable_cubeRootWindowTupleWeight x p part (fun _ => 1) (hWindow k)))
/-- The continuous marked reference is measurable in frequency. -/
private theorem measurable_cubeRootMarkedContinuousReference (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    {mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ}
    (hMark : ∀ k I, Measurable (mark k I)) :
    Measurable (cubeRootMarkedContinuousReference x p z mark) :=
  Finset.measurable_sum _ (fun k _ => Finset.measurable_sum _ (fun I _ =>
    measurable_cubeRootContinuousTupleReference x _
      (measurable_cubeRootMarkedTupleWeight x p I (fun _ => 1) (hMark k I))))
/-- The marked major-arc kernel is measurable as a function of real frequency. -/
theorem measurable_cubeRootMarkedMajorKernel (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (x : Scale) :
    Measurable (cubeRootMarkedMajorKernel p pos neg x) := by
  have hPos (i : ι) := measurable_cubeRootMarkedContinuousReference x p p.compensationRoughExponent (pos.measurable_mark i)
  have hNeg (j : κ) := measurable_cubeRootMarkedContinuousReference x p p.compensationRoughExponent (neg.measurable_mark j)
  have hCross (k : (ι × κ) ⊕ Bool) : Measurable ((cubeRootMarkedCrossContinuousReferences p pos neg k).1 x) ∧
      Measurable ((cubeRootMarkedCrossContinuousReferences p pos neg k).2 x) := by
    rcases k with ⟨i, j⟩ | b
    · simp only [cubeRootMarkedCrossContinuousReferences]
      split_ifs
      · exact ⟨hPos i, measurable_cubeRootWindowContinuousReference x p .negative (fun k => neg.measurable_window j k _)⟩
      · exact ⟨hNeg j, measurable_cubeRootWindowContinuousReference x p .positive (fun k => pos.measurable_window i k _)⟩
    · cases b
      · exact ⟨Finset.measurable_sum _ (fun i _ => hPos i),
          measurable_cubeRootWindowContinuousReference x p .negative (fun k => neg.measurable_boundary k _)⟩
      · exact ⟨Finset.measurable_sum _ (fun j _ => hNeg j),
          measurable_cubeRootWindowContinuousReference x p .positive (fun k => pos.measurable_boundary k _)⟩
  exact (cubeRootMarkedComparison p pos neg).measurable_continuousMajorKernel x
    (measurable_cubeRootLogContinuousReference x p) (fun k _ => (hCross k).1) (fun k _ => (hCross k).2)

end LeanGoldbach
