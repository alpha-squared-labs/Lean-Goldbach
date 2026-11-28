/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootModel
import LeanGoldbach.CubeRootArcs
import LeanGoldbach.CubeRootPartition
import LeanGoldbach.CubeRootDensity
import LeanGoldbach.CubeRootBilinear
import LeanGoldbach.CubeRootMarkedComparison
import LeanGoldbach.CubeRootMoments
import LeanGoldbach.CubeRootMajorReplacement
import LeanGoldbach.CubeRootTypeI
import LeanGoldbach.CubeRootActualConvolution
import LeanGoldbach.CubeRootLongRoughSampling
import LeanGoldbach.CubeRootMarkedDeletionSampling
import LeanGoldbach.CubeRootCoarseDensity
import LeanGoldbach.RoughLogExceptionalSet

/-! The common coefficient, moment and cumulative counting estimates for the signed comparison. -/

noncomputable section

open Finset MeasureTheory
open scoped ENNReal ContDiff

namespace LeanGoldbach

variable {c : CubeRootCase} {p : CubeRootParameters c}
/-- Form the dual-height sampling parameters from the effective saving δ and the bilinear margin σ. -/
def CubeRootParameters.dualSampling (p : CubeRootParameters c) : DualHeightParameters where
  delta := p.delta
  sigma := p.sigma
  delta_ge := p.delta_bounds.1
  delta_lt := p.delta_bounds.2
  sigma_pos := div_pos p.gap_pos (by norm_num)
  sigma_gap := by
    dsimp [CubeRootParameters.delta, CubeRootParameters.sigma]
    linarith [c.endpoint_bounds.2]

/-- The rank-one collision sum in (DLV-E57). -/
theorem cubeRootRankOneRowsBound (p : CubeRootParameters c) : HasCubeRootRankOneRowsBound p.dualSampling :=
  DualHeightSamples.has_rankOneRows_bound p.dualSampling
/-- Bounds the rank-one contributions together with the discarded terms at the two sampling heights. -/
theorem cubeRootRankOneAndDiscardedBounds (p : CubeRootParameters c) :
    HasCubeRootRankOneAndDiscardedBounds p.dualSampling :=
  hasCubeRootRankOneAndDiscardedBounds_of_rankOne p.dualSampling (cubeRootRankOneRowsBound p)
/-- Bounds the near-pair contribution for the sampling heights attached to these parameters. -/
theorem cubeRootNearPairBound (p : CubeRootParameters c) : HasCubeRootNearPairBound p.dualSampling :=
  hasCubeRootNearPairBound_of_rankOneAndDiscarded p.dualSampling (cubeRootRankOneAndDiscardedBounds p)
/-- Gives the bilinear sampling estimate for sums restricted to a window. -/
theorem cubeRootWindowBilinearEstimate (p : CubeRootParameters c) :
    HasCubeRootWindowBilinearEstimate p.dualSampling :=
  hasCubeRootWindowBilinearEstimate_of_nearPairs p.dualSampling (cubeRootNearPairBound p)
/-- Gives the bilinear sampling estimate for the full cube-root decomposition. -/
theorem cubeRootBilinearEstimate (p : CubeRootParameters c) : HasCubeRootBilinearEstimate p.dualSampling :=
  hasCubeRootBilinearEstimate_of_window p.dualSampling (cubeRootWindowBilinearEstimate p)
/-- The square of the comparison signal plus twice its compensation cross term. -/
def cubeRootAdjustment (m : CubeRootComparison ℕ ℕ) (x : Scale) (α : Circle) : ℂ :=
  m.comparisonSignal.value x α ^ 2 + 2 * m.crossTerm x α

/-- At sufficiently large scales, the real adjustment coefficient is at least −εX at every even N with X < N ≤ 2X. -/
def CubeRootDiscreteCoverage (m : CubeRootComparison ℕ ℕ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ),
    X₀ ≤ x.X → x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X → Even N →
    -ε * x.X ≤ (coefficient (cubeRootAdjustment m x) N).re

/-- The finite mode data needed on the central squarefree coefficients. -/
def CubeRootCentralCoverage (m : CubeRootComparison ℕ ℕ) : Prop :=
  ∃ (e : CubeRootDiscreteExpansion m) (z C Y : ℝ), 0 < z ∧ 0 ≤ C ∧ 2 ≤ Y ∧
    (∀ (x : Scale) (n : ℕ), Y ≤ x.X → (n : ℝ) ≤ 2 * x.X →
      e.positiveSum.coeff x n ≤ C * x.log ∧ e.negativeSum.coeff x n ≤ C * x.log) ∧
    (∀ (x : Scale) (n : ℕ), Y ≤ x.X → (n : ℝ) ≤ 2 * x.X →
      (0 < e.positiveSum.coeff x n ∨ 0 < e.negativeSum.coeff x n) →
        ∀ q : ℕ, q.Prime → q ∣ n → x.X ^ z < (q : ℝ)) ∧
    (∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → Squarefree n → e.CentralCover x n)

/-- Reduction of the central coverage to the true signed weights and mode domination. -/
theorem CubeRootCentralCoverage.of_partBounds {m : CubeRootComparison ℕ ℕ}
    (e : CubeRootDiscreteExpansion m) (p : CubeRootParameters c) {Y : ℝ} (hY : 2 ≤ Y)
    (hParts : ∀ (x : Scale) (n : ℕ), Y ≤ x.X → (n : ℝ) ≤ 2 * x.X →
      e.positiveSum.coeff x n ≤ cubeRootPartCoefficient x p .positive n ∧
      e.negativeSum.coeff x n ≤ cubeRootPartCoefficient x p .negative n)
    (hCover : ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → Squarefree n → e.CentralCover x n) : CubeRootCentralCoverage m := by
  obtain ⟨C, hC, hBound, hPrime⟩ := e.centralBounds_of_partBounds p hParts
  exact ⟨e, p.roughExponent, C, Y, p.roughExponent_pos, hC, hY, hBound, hPrime, hCover⟩
/-- Extends central squarefree coverage to a lower bound for each even dyadic adjustment coefficient. -/
theorem CubeRootCentralCoverage.adjustment {m : CubeRootComparison ℕ ℕ}
    (h : CubeRootCentralCoverage m) : CubeRootDiscreteCoverage m := by
  obtain ⟨e, z, C, Y, hz, hC, hY, hBound, hPrime, hCover⟩ := h
  exact e.eventually_adjustment_coefficient_lower hz hC hY hBound hPrime hCover
/-- The finite sum of the local major-arc reference integrals at frequency N. -/
def cubeRootMajorArcCoefficientSum (m : CubeRootComparison ℕ ℕ) (x : Scale) (N : ℕ) : ℂ :=
  majorArcFiniteSum x (m.localMajorReference x) N

/-- Require integrability of each retained local reference and a lower bound, up to εX, for the real major-arc sum at every even dyadic center. -/
def CubeRootMajorBound (m : CubeRootComparison ℕ ℕ) (retained : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ X₀ : ℝ, 16 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
    (∀ q ∈ Icc 1 x.Q0, IntegrableOn (m.localMajorReference x q)
      (Set.Icc (-x.majorRadius q) (x.majorRadius q))) ∧
    ∀ N : ℕ, x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X → Even N →
      retained * ((N : ℝ) * x.damping N * singularSeries N) - ε * x.X ≤
        (cubeRootMajorArcCoefficientSum m x N).re

/-- Transfer the lower bound of a shared continuous coefficient through its main-arc approximation. -/
theorem CubeRootMajorBound.of_continuous_replacement {m : CubeRootComparison ℕ ℕ} {retained : ℝ}
    (K : Scale → ℝ → ℂ)
    (hApprox : ∀ ε : ℝ, 0 < ε → ∃ X₀ : ℝ, 16 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      (∀ q ∈ Icc 1 x.Q0, IntegrableOn (m.localMajorReference x q)
        (Set.Icc (-x.majorRadius q) (x.majorRadius q))) ∧
      ∀ N : ℕ, x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X → Even N →
        ‖cubeRootMajorArcCoefficientSum m x N - (singularSeries N : ℂ) *
          majorArcContinuousCoefficient (K x) N‖ ≤ ε * x.X)
    (hRetained : ∃ Y : ℝ, ∀ x : Scale, Y ≤ x.X → ∀ N : ℕ, x.X < (N : ℝ) →
      (N : ℝ) ≤ 2 * x.X → Even N →
      retained * ((N : ℝ) * x.damping N) ≤ (majorArcContinuousCoefficient (K x) N).re) :
    CubeRootMajorBound m retained := by
  intro ε hε
  obtain ⟨X₀, hX₀, hArcs⟩ := hApprox ε hε
  obtain ⟨Y, hRetain⟩ := hRetained
  obtain ⟨b, hb, hSeries⟩ := binarySingularSeries_evenLowerBound
  refine ⟨max X₀ Y, hX₀.trans (le_max_left _ _), fun x hx => ?_⟩
  obtain ⟨hInt, hNear⟩ := hArcs x ((le_max_left _ _).trans hx)
  refine ⟨hInt, fun N hN₁ hN₂ hEven => ?_⟩
  have hX := (hX₀.trans (le_max_left X₀ Y)).trans hx
  have hN : 4 ≤ N := by exact_mod_cast (show (4 : ℝ) ≤ N by linarith only [hX, hN₁])
  exact majorArcFiniteSum_re_lower_of_approx (hb.le.trans (hSeries N hN hEven))
    (hNear N hN₁ hN₂ hEven) (hRetain x ((le_max_right _ _).trans hx) N hN₁ hN₂ hEven)

/-- Use a full continuous kernel to replace the mixed reference on small moduli. -/
theorem CubeRootMajorBound.of_reference_approximation {m : CubeRootComparison ℕ ℕ} {retained κ ρ : ℝ}
    (hκ : 0 < κ) (hκ₁ : κ < 1 / 3) (hρ : 0 < ρ) (K : Scale → ℝ → ℂ)
    (hF : mangoldtSignal.HasArcBounds) (hT : m.comparisonSignal.HasArcBounds)
    (hCross : ∀ k ∈ m.crossIndices, (m.crossFactors k).1.HasArcBounds ∧ (m.crossFactors k).2.HasArcBounds)
    (hK : ∀ x, Measurable (K x))
    (hDecay : ∀ η : ℝ, 0 < η → ∃ C Y : ℝ, 0 < C ∧ ∀ x : Scale, Y ≤ x.X → ∀ β : ℝ,
      ‖K x β‖ ≤ C * x.X ^ (2 + η) / (1 + x.X * |β|) ^ 2)
    (hSmall : ∃ C Y : ℝ, 0 < C ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ q ∈ Icc 1 ⌊x.X ^ κ⌋₊, ∀ β ∈ Set.Icc (-x.majorRadius q) (x.majorRadius q),
        ‖m.localMajorReference x q β - gaussPrincipal q ^ 2 * K x β‖ ≤
          C * x.X ^ (2 - ρ) / ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2))
    (hRetained : ∃ Y : ℝ, ∀ x : Scale, Y ≤ x.X → ∀ N : ℕ, x.X < (N : ℝ) →
      (N : ℝ) ≤ 2 * x.X → Even N →
      retained * ((N : ℝ) * x.damping N) ≤ (majorArcContinuousCoefficient (K x) N).re) :
    CubeRootMajorBound m retained := by
  refine CubeRootMajorBound.of_continuous_replacement K ?_ hRetained
  intro ε hε
  obtain ⟨Y, hY, hApprox⟩ :=
    m.majorArcFiniteSum_approx_of_decay hκ hκ₁ hρ K hF hT hCross hK hDecay hSmall ε hε
  refine ⟨Y, hY, fun x hx => ?_⟩
  obtain ⟨hInt, hCoeff⟩ := hApprox x hx
  exact ⟨hInt, fun N hN₁ hN₂ _ => hCoeff N hN₁ hN₂⟩

/-- When the small moduli share the modulus-one reference, only its real-axis
decay and continuous coefficient remain to be bounded. -/
theorem CubeRootMajorBound.of_gaussScaled_reference {m : CubeRootComparison ℕ ℕ} {retained κ : ℝ}
    (hκ : 0 < κ) (hκ₁ : κ < 1 / 3)
    (hF : mangoldtSignal.HasArcBounds) (hT : m.comparisonSignal.HasArcBounds)
    (hCross : ∀ k ∈ m.crossIndices, (m.crossFactors k).1.HasArcBounds ∧ (m.crossFactors k).2.HasArcBounds)
    (hScaled : ∃ Y : ℝ, ∀ x : Scale, Y ≤ x.X → ∀ q ∈ Icc 1 ⌊x.X ^ κ⌋₊, ∀ β : ℝ,
      m.localMajorReference x q β = gaussPrincipal q ^ 2 * m.localMajorReference x 1 β)
    (hDecay : ∀ η : ℝ, 0 < η → ∃ C Y : ℝ, 0 < C ∧ ∀ x : Scale, Y ≤ x.X → ∀ β : ℝ,
      ‖m.localMajorReference x 1 β‖ ≤ C * x.X ^ (2 + η) / (1 + x.X * |β|) ^ 2)
    (hRetained : ∃ Y : ℝ, ∀ x : Scale, Y ≤ x.X → ∀ N : ℕ, x.X < (N : ℝ) →
      (N : ℝ) ≤ 2 * x.X → Even N →
      retained * ((N : ℝ) * x.damping N) ≤ (majorArcContinuousCoefficient (m.localMajorReference x 1) N).re) :
    CubeRootMajorBound m retained := by
  have hSmall : ∃ C Y : ℝ, 0 < C ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ q ∈ Icc 1 ⌊x.X ^ κ⌋₊, ∀ β ∈ Set.Icc (-x.majorRadius q) (x.majorRadius q),
        ‖m.localMajorReference x q β - gaussPrincipal q ^ 2 * m.localMajorReference x 1 β‖ ≤
          C * x.X ^ (2 - (1 : ℝ)) / ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2) := by
    obtain ⟨Y, hEq⟩ := hScaled
    refine ⟨1, Y, zero_lt_one, fun x hx q hq β _ => ?_⟩
    rw [hEq x hx q hq β, sub_self, norm_zero]
    have hX : 0 ≤ x.X := by linarith [x.two_le]
    positivity
  exact CubeRootMajorBound.of_reference_approximation hκ hκ₁ zero_lt_one
    (fun x => m.localMajorReference x 1) hF hT hCross
    (fun x => m.measurable_localMajorReference x 1) hDecay hSmall hRetained
/-- Transfers the retained singular-series lower bound to the Fourier coefficient of the global major-arc reference. -/
theorem CubeRootMajorBound.coefficient_lower {m : CubeRootComparison ℕ ℕ} {retained : ℝ}
    (h : CubeRootMajorBound m retained) (ε : ℝ) (hε : 0 < ε) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ),
      X₀ ≤ x.X → x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X → Even N →
      retained * ((N : ℝ) * x.damping N * singularSeries N) - ε * x.X ≤
        (coefficient (m.majorReference x) N).re := by
  obtain ⟨X₀, hX₀, hLocal⟩ := h ε hε
  refine ⟨X₀, (by norm_num : (2 : ℝ) ≤ 16).trans hX₀, ?_⟩
  intro x N hx hlo hhi hEven
  obtain ⟨hInt, hApprox⟩ := hLocal x hx
  rw [CubeRootComparison.majorReference, coefficient_piecewiseReference_eq_majorArcFiniteSum x (hX₀.trans hx)
    (m.localMajorReference x) (m.measurable_localMajorReference x) hInt N]
  exact hApprox N hlo hhi hEven

/-- The double-height bound yields this energy estimate for the same comparison and references. -/
def CubeRootMomentBound (p : CubeRootParameters c) (m : CubeRootComparison ℕ ℕ) : Prop :=
  ∀ η : ℝ, 0 < η → ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
    MemLp (m.squareError x) 2 circleMeasure ∧
      squareIntegral (m.squareError x) Set.univ ≤ C * x.X ^ (5 / 2 - p.delta + η)

/-- Assemble the whole-circle estimate from the simultaneous large-value exclusions
of the comparison difference and the selected compensation factors. -/
theorem CubeRootMomentBound.of_dualHeight {m : CubeRootComparison ℕ ℕ}
    (hF : mangoldtSignal.HasArcBounds) (hT : m.comparisonSignal.HasArcBounds)
    (hTrunc : m.comparisonSignal.HasSamplingTruncation)
    (hCrossArc : ∀ k ∈ m.crossIndices,
      (m.crossFactors k).1.HasArcBounds ∧ (m.crossFactors k).2.HasArcBounds)
    (hCrossTrunc : ∀ k ∈ m.crossIndices,
      (m.crossFactors k).1.HasSamplingTruncation ∧ (m.crossFactors k).2.HasSamplingTruncation)
    (hMainExclude : HasDualHeightExclusion p.dualSampling (mangoldtSignal.sub m.comparisonSignal)
      (mangoldtSignal.add m.comparisonSignal))
    (hCrossExclude : ∀ k ∈ m.crossIndices,
      HasDualHeightExclusion p.dualSampling (m.crossFactors k).1 (m.crossFactors k).2) :
    CubeRootMomentBound p m := by
  let F := mangoldtSignal
  let T := m.comparisonSignal
  have hM := mangoldtSignal_hasSamplingTruncation
  have hMainSamples := hasDualHeightSampleBounds_of_samplingTruncation p.dualSampling
    (F.sub T) (F.add T) (hF.sub hT) (hF.add hT) (hM.sub hTrunc) (hM.add hTrunc)
  have hCrossSamples k hk := hasDualHeightSampleBounds_of_samplingTruncation p.dualSampling
    (m.crossFactors k).1 (m.crossFactors k).2 (hCrossArc k hk).1 (hCrossArc k hk).2
    (hCrossTrunc k hk).1 (hCrossTrunc k hk).2
  exact m.wholeCircleSquare_of_dualHeight p.dualSampling hF hT hCrossArc hMainSamples
    hMainExclude hCrossSamples hCrossExclude
/-- Derives the square-error moment bound from the discrete expansion, arc bounds and large-value exclusions. -/
theorem CubeRootMomentBound.of_discreteExpansion {m : CubeRootComparison ℕ ℕ}
    (e : CubeRootDiscreteExpansion m) (hF : mangoldtSignal.HasArcBounds)
    (hT : m.comparisonSignal.HasArcBounds)
    (hCrossArc : ∀ k ∈ m.crossIndices,
      (m.crossFactors k).1.HasArcBounds ∧ (m.crossFactors k).2.HasArcBounds)
    (hMainExclude : HasDualHeightExclusion p.dualSampling (mangoldtSignal.sub m.comparisonSignal)
      (mangoldtSignal.add m.comparisonSignal))
    (hCrossExclude : ∀ k ∈ m.crossIndices,
      HasDualHeightExclusion p.dualSampling (m.crossFactors k).1 (m.crossFactors k).2) :
    CubeRootMomentBound p m :=
  CubeRootMomentBound.of_dualHeight hF hT e.comparison_hasSamplingTruncation hCrossArc
    (fun k _ => e.cross_hasSamplingTruncation k) hMainExclude hCrossExclude
/-- The fraction retained by the direct and compensation density bounds with the specified quartic lower bound. -/
def CubeRootComparison.retention (m : CubeRootComparison ℕ ℕ) (negativeFourLower : ℝ) : ℝ :=
  cubeRootRetention m.positiveModes m.negativeModes m.positiveDensityBound m.positiveCompensationDensityBound
    m.negativeDensityBound m.negativeCompensationDensityBound negativeFourLower
/-- The central coverage, retained major-arc bound and square-error moment bound for a comparison with the cube-root logarithmic signal. -/
structure CubeRootCertificate (p : CubeRootParameters c) (m : CubeRootComparison ℕ ℕ) : Prop where
  comparison_eq : m.comparisonSignal = cubeRootLogSignal p
  central : CubeRootCentralCoverage m
  major : ∃ negativeFourLower loss : ℝ, 0 ≤ negativeFourLower ∧ 0 ≤ loss ∧
    c.retention ≤ m.retention negativeFourLower - loss ∧
    CubeRootMajorBound m (m.retention negativeFourLower - loss)
  moment : CubeRootMomentBound p m
/-- Assembles a certificate for the marked comparison from its central coverage, major-arc bound and moment estimate. -/
theorem CubeRootCertificate.of_markedComparison (p : CubeRootParameters c)
    (pos neg : CubeRootMarkedSide ℕ) {Y : ℝ} (hY : 2 ≤ Y)
    (hCover : ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → Squarefree n → (cubeRootMarkedComparison_expansion p pos neg).CentralCover x n)
    (hMajor : ∃ negativeFourLower loss : ℝ, 0 ≤ negativeFourLower ∧ 0 ≤ loss ∧
      c.retention ≤ (cubeRootMarkedComparison p pos neg).retention negativeFourLower - loss ∧
      CubeRootMajorBound (cubeRootMarkedComparison p pos neg)
        ((cubeRootMarkedComparison p pos neg).retention negativeFourLower - loss))
    (hMoment : CubeRootMomentBound p (cubeRootMarkedComparison p pos neg)) :
    CubeRootCertificate p (cubeRootMarkedComparison p pos neg) where
  comparison_eq := cubeRootMarkedComparison_signal_eq p pos neg
  central := CubeRootCentralCoverage.of_partBounds (cubeRootMarkedComparison_expansion p pos neg) p hY
    (fun x n _ _ => cubeRootMarkedComparison_partBounds p pos neg x n) hCover
  major := hMajor
  moment := hMoment
/-- Extracts the lower bound on the discrete adjustment coefficients from a cube-root certificate. -/
theorem CubeRootCertificate.discrete {m : CubeRootComparison ℕ ℕ}
    (h : CubeRootCertificate p m) : CubeRootDiscreteCoverage m := h.central.adjustment

/-- The GRH arc bounds and the unconditional bilinear estimate pay for the
main difference. Only the sampled means of the compensations are needed from the modes. -/
theorem CubeRootMomentBound.of_markedMeans (hGRH : DirichletLZerosOnLine) (p : CubeRootParameters c)
    (pos neg : CubeRootMarkedSide ℕ) (hPos : pos.SmoothWeights) (hNeg : neg.SmoothWeights)
    (hBilinear : HasCubeRootBilinearEstimate p.dualSampling)
    (posMean : ∀ i ∈ pos.modes, HasDualHeightMeanSaving p.dualSampling (pos.markSignal p i).value)
    (negMean : ∀ j ∈ neg.modes, HasDualHeightMeanSaving p.dualSampling (neg.markSignal p j).value) :
    CubeRootMomentBound p (cubeRootMarkedComparison p pos neg) := by
  exact CubeRootMomentBound.of_discreteExpansion (cubeRootMarkedComparison_expansion p pos neg)
    (mangoldt_arcBounds hGRH) (cubeRootMarkedComparison_hasArcBounds hGRH p pos neg)
    (cubeRootMarkedComparison_cross_hasArcBounds hGRH p pos neg hPos.1 hNeg.1 hPos.2 hNeg.2)
    (cubeRootMarkedComparison_mainExclusion p.dualSampling p rfl rfl hBilinear pos neg)
    ((cubeRootMarkedComparison p pos neg).crossExclusion_of_compensation p.dualSampling posMean negMean)

/-- Each direct window is smooth. Each compensation has the form of an
ordinary projected mark or the special negative quartic mark, or vanishes. -/
structure CubeRootMarkedSide.HasSamplingWeights (p : CubeRootParameters c) (s : CubeRootMarkedSide ℕ) : Prop where
  window : ∀ i ∈ s.modes, ∀ k j, ContDiff ℝ ∞ (s.window i k j)
  boundary : ∀ k j, ContDiff ℝ ∞ (s.boundary k j)
  mark : ∀ i ∈ s.modes, CubeRootSamplingMark p (s.mark i)
/-- Sampling weights give smooth mode windows, smooth marks and a smooth residual boundary. -/
theorem CubeRootMarkedSide.HasSamplingWeights.smooth {s : CubeRootMarkedSide ℕ} (h : s.HasSamplingWeights p) :
    s.SmoothWeights :=
  ⟨fun i hi => ⟨h.window i hi, (h.mark i hi).contDiff⟩, h.boundary⟩

/-- Remaining geometric estimates for a single pair of marked sides. -/
structure CubeRootMarkedEstimates (p : CubeRootParameters c) (pos neg : CubeRootMarkedSide ℕ) : Prop where
  positive_weights : pos.HasSamplingWeights p
  negative_weights : neg.HasSamplingWeights p
  cover : ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
    (n : ℝ) ≤ 2 * x.X → Squarefree n → (cubeRootMarkedComparison_expansion p pos neg).CentralCover x n
  density_bounds : ∃ lower loss coarse : ℝ, 0 ≤ lower ∧ 0 < loss ∧ 0 ≤ coarse ∧
    c.retention ≤ (cubeRootMarkedComparison p pos neg).retention lower - 2 * loss ∧
    ∃ Y : ℝ, ∀ x : Scale, Y ≤ x.X → ∀ N : ℕ, x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X → Even N →
      CubeRootMarkedDensityBounds x p pos neg N ((cubeRootMarkedComparison p pos neg).retention lower - loss) coarse
/-- Combines GRH, the bilinear sampling bound and the marked geometric estimates into a certificate. -/
theorem CubeRootMarkedEstimates.certificate (hGRH : DirichletLZerosOnLine)
    {p : CubeRootParameters c} {pos neg : CubeRootMarkedSide ℕ} (h : CubeRootMarkedEstimates p pos neg)
    (hBilinear : HasCubeRootBilinearEstimate p.dualSampling) : CubeRootCertificate p (cubeRootMarkedComparison p pos neg) := by
  obtain ⟨Y, hY, hCover⟩ := h.cover
  obtain ⟨lower, loss, coarse, hLower, hLoss, hCoarse, hMargin, Z₀, hDensity⟩ := h.density_bounds
  obtain ⟨Z₁, hEnds⟩ := eventually_cubeRootMarkedEndpoints_le coarse hLoss
  apply CubeRootCertificate.of_markedComparison p pos neg hY hCover
  · refine ⟨lower, 2 * loss, hLower, by positivity, hMargin,
      CubeRootMajorBound.of_continuous_replacement (cubeRootMarkedMajorKernel p pos neg) ?_ ⟨max Z₀ Z₁, ?_⟩⟩
    · intro ε hε
      obtain ⟨Z, hZ, hApprox⟩ := cubeRootMarkedComparison_majorArcFiniteSum_approx hGRH p pos neg
        h.positive_weights.smooth h.negative_weights.smooth ε hε
      exact ⟨Z, hZ, fun x hx => ⟨(hApprox x hx).1, fun N hN₁ hN₂ _ => (hApprox x hx).2 N hN₁ hN₂⟩⟩
    · intro x hx N hN₁ hN₂ hEven
      rw [cubeRootMarkedMajorKernel_coefficient_eq_convolution x p pos neg h.positive_weights.smooth h.negative_weights.smooth]
      obtain ⟨hx₀, hx₁⟩ := max_le_iff.mp hx
      have hConv := (hDensity x hx₀ N hN₁ hN₂ hEven).convolution_lower
        h.positive_weights.smooth h.negative_weights.smooth (Nat.cast_nonneg _) hCoarse
      have hEnd := hEnds x hx₁ N hN₁.le hN₂
      linarith only [hConv, hEnd]
  · exact CubeRootMomentBound.of_markedMeans hGRH p pos neg h.positive_weights.smooth h.negative_weights.smooth hBilinear
      (fun i hi => (h.positive_weights.mark i hi).hasDualHeightMeanSaving_markSignal p.dualSampling rfl rfl hBilinear)
      (fun j hj => (h.negative_weights.mark j hj).hasDualHeightMeanSaving_markSignal p.dualSampling rfl rfl hBilinear)

set_option maxHeartbeats 450000 in
/-- At dyadic even centres with few representations the real square-error coefficient is at most a negative constant times the scale. -/ theorem CubeRootCertificate.errorCoefficient {m : CubeRootComparison ℕ ℕ}
    (h : CubeRootCertificate p m) :
    ∃ a X₀ : ℝ, 0 < a ∧ 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X →
      N ∈ dyadicLowRepresentationEvenNumbersAt c.threshold x.X →
      (coefficient (m.squareError x) N).re ≤ -a * x.X := by
  classical
  obtain ⟨b, hb, hSeries⟩ := binarySingularSeries_evenLowerBound
  let d := (c.retention - c.threshold) / 2
  have hd : 0 < d := half_pos (sub_pos.mpr c.threshold_lt_retention)
  let a := d * (Real.exp (-2) * b)
  have ha : 0 < a := mul_pos hd (mul_pos (Real.exp_pos _) hb)
  have hThird : 0 < a / 3 := div_pos ha (by norm_num)
  obtain ⟨Y₁, hY₁, hD⟩ := h.discrete (a / 3) hThird
  obtain ⟨_, _, _, _, hRetained, hMajor⟩ := h.major
  obtain ⟨Y₂, _, hMajorBound⟩ := hMajor.coefficient_lower (a / 3) hThird
  obtain ⟨Y₃, _, hPrime⟩ := eventually_mangoldtSquare_coefficient_le (a / 3) hThird
  obtain ⟨_, Y₄, _, _, hLp⟩ := h.moment 1 zero_lt_one
  refine ⟨a, max Y₁ (max Y₂ (max Y₃ Y₄)), ha, hY₁.trans (le_max_left _ _), ?_⟩
  intro x N hx hN
  simp only [max_le_iff] at hx
  obtain ⟨hx₁, hx₂, hx₃, hx₄⟩ := hx
  obtain ⟨hIn, hOut⟩ := Finset.mem_sdiff.mp hN
  obtain ⟨hInterval, hEven, hLow⟩ := Finset.mem_filter.mp hIn
  obtain ⟨hN₄, hFloor⟩ := Finset.mem_Icc.mp hInterval
  have hX : 0 < x.X := by linarith [x.two_le]
  have hNhi : (N : ℝ) ≤ 2 * x.X := (Nat.le_floor_iff (by positivity)).mp hFloor
  have hNlo : x.X < (N : ℝ) := by
    by_contra! hle
    exact hOut (Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨hN₄, Nat.le_floor hle⟩, hEven, hLow⟩)
  have hFI : Integrable (fun α => smoothedMangoldt x α ^ 2) circleMeasure :=
    ((continuous_smoothedMangoldt x).pow 2).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hJI : Integrable (m.signedSquare x) circleMeasure :=
    (m.continuous_signedSquare x).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hEI : Integrable (m.squareError x) circleMeasure :=
    MemLp.integrable (by norm_num : (1 : ℝ≥0∞) ≤ 2) (hLp x hx₄).1
  have hAdjC : Continuous (cubeRootAdjustment m x) :=
    ((m.comparisonSignal.continuous_value x).pow 2).add (continuous_const.mul (m.continuous_crossTerm x))
  have hAdjI : Integrable (cubeRootAdjustment m x) circleMeasure :=
    hAdjC.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hRefI : Integrable (m.majorReference x) circleMeasure := by
    convert hJI.sub hEI using 1
    funext α
    change m.majorReference x α = m.signedSquare x α - (m.signedSquare x α - m.majorReference x α)
    ring
  have hSigned : coefficient (m.signedSquare x) N = coefficient (fun α => smoothedMangoldt x α ^ 2) N -
      coefficient (cubeRootAdjustment m x) N := coefficient_sub_of_integrable hFI hAdjI N
  have hError : coefficient (m.squareError x) N = coefficient (m.signedSquare x) N -
      coefficient (m.majorReference x) N := coefficient_sub_of_integrable hJI hRefI N
  let M : ℝ := (N : ℝ) * x.damping N * singularSeries N
  have hSeriesN := hSeries N hN₄ hEven
  have hDamp₀ : 0 ≤ x.damping N := Real.exp_nonneg _
  have hM₀ : 0 ≤ M := mul_nonneg (mul_nonneg (Nat.cast_nonneg _) hDamp₀) (hb.le.trans hSeriesN)
  have hDamp : Real.exp (-2) ≤ x.damping N := by
    apply Real.exp_le_exp.mpr
    rw [le_div_iff₀ hX]
    linarith only [hNhi]
  have hMain : x.X * (Real.exp (-2) * b) ≤ M := by
    rw [← mul_assoc]
    exact mul_le_mul (mul_le_mul hNlo.le hDamp (Real.exp_nonneg _) (Nat.cast_nonneg _))
      hSeriesN hb.le (mul_nonneg (Nat.cast_nonneg _) (Real.exp_nonneg _))
  have hGold : x.damping N * goldbachWeight N ≤ c.threshold * M := by
    change LowRepresentationAt c.threshold N at hLow
    calc
      _ ≤ x.damping N * (c.threshold * N * singularSeries N) := mul_le_mul_of_nonneg_left hLow.le hDamp₀
      _ = _ := by dsimp only [M]; ring
  have hMargin : a * x.X ≤ d * M := by
    calc
      _ = d * (x.X * (Real.exp (-2) * b)) := by dsimp only [a]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hMain hd.le
  have hDom := hD x N hx₁ hNlo hNhi hEven
  have hRef : c.retention * M - a / 3 * x.X ≤ (coefficient (m.majorReference x) N).re :=
    (sub_le_sub_right (mul_le_mul_of_nonneg_right hRetained hM₀) _).trans
      (hMajorBound x N hx₂ hNlo hNhi hEven)
  have hF : (coefficient (fun α => smoothedMangoldt x α ^ 2) N).re ≤ c.threshold * M + a / 3 * x.X :=
    (hPrime x N hx₃ hNhi).trans (add_le_add hGold le_rfl)
  rw [hError, hSigned, Complex.sub_re, Complex.sub_re]
  calc
    _ ≤ c.threshold * M + a / 3 * x.X - (-(a / 3) * x.X) -
        (c.retention * M - a / 3 * x.X) := sub_le_sub (sub_le_sub hF hDom) hRef
    _ = -(2 * d) * M + a * x.X := by dsimp only [d]; ring
    _ ≤ _ := by linarith only [hMargin]
/-- Bounds the cumulative number of low-representation even centres by the case exponent plus an arbitrarily prescribed positive loss when the gap is sufficiently small. -/
theorem CubeRootCertificate.lowRepresentationCount_bound {m : CubeRootComparison ℕ ℕ}
    (h : CubeRootCertificate p m) (ε : ℝ) (hε : 0 < ε) (hGap : p.gap ≤ ε / 2) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt c.threshold X : ℝ) ≤ C * X ^ (c.exponent + ε) := by
  have hη := half_pos hε
  have hγ : 0 < 1 / 2 - p.delta + ε / 2 := by linarith [p.delta_bounds.2]
  have hExp : 1 / 2 - p.delta + ε / 2 ≤ c.exponent + ε := by
    dsimp only [CubeRootParameters.delta, CubeRootCase.exponent]
    linarith only [hGap]
  obtain ⟨C, hC, hb⟩ := dyadicLowRepresentationAt_summation c.threshold _ hγ
    (dyadicLowRepresentationCount_of_squareError c.threshold p.delta (ε / 2) m.squareError
      h.errorCoefficient (h.moment (ε / 2) hη))
  refine ⟨C, hC, fun X hX => (hb X hX).trans ?_⟩
  exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le (by linarith : 1 ≤ X) hExp) hC.le

end LeanGoldbach
