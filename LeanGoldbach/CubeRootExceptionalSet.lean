/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootReduction
import LeanGoldbach.CubeRootRowCentral
import LeanGoldbach.CubeRootNegativeLower
import LeanGoldbach.CubeRootRemainingCompensation
import LeanGoldbach.CubeRootQuarticCertificate
import LeanGoldbach.CubeRootNineRegions
import LeanGoldbach.CubeRootGroupedRegions
import LeanGoldbach.CubeRootRegion25

/-! The closed-region estimates and cumulative bounds at the 49/100 threshold. -/

noncomputable section

open Finset MeasureTheory
open scoped ENNReal ContDiff

namespace LeanGoldbach
/-- The prefix marks on the positive and negative sides provide central discrete coverage at saving 31/200. -/
theorem cubeRootPrefixMarkedComparison31_centralCoverage (p : CubeRootParameters .saving31Over200)
    (bPos dPos bNeg dNeg : CubeRootOrderedRegionIndex → ℝ) :
    CubeRootCentralCoverage (cubeRootMarkedComparison p
      (cubeRootPrefixMarkedSide31 p .positive bPos dPos).natIndexed
      (cubeRootPrefixMarkedSide31 p .negative bNeg dNeg).natIndexed) := by
  obtain ⟨Y, hY, hCover⟩ := eventually_cubeRootPrefixMarkedComparison31_natIndexed_centralCover p bPos dPos bNeg dNeg
  apply CubeRootCentralCoverage.of_partBounds _ p hY _ hCover
  exact fun x n _ _ => cubeRootMarkedComparison_partBounds p _ _ x n

/-- At large scales require the positive marked coefficients to cover the full positive coefficient at every squarefree integer between X/log(2X)^8 and 2X. -/
def CubeRoot31TotalPositive {p : CubeRootParameters .saving31Over200} {η : ℝ} {hη : 0 < η}
    (P : CubeRoot31RowMarks p hη .positive) : Prop :=
  ∃ Y : ℝ, ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log^8 ≤ (n : ℝ) →
    (n : ℝ) ≤ 2*x.X → Squarefree n → cubeRootPartCoefficient x p .positive n ≤
      ∑ i ∈ P.side.modes, cubeRootMarkedCoefficient x p p.compensationRoughExponent (P.side.mark i) n

/-- In the same squarefree range require total positive coverage when the boundary coefficient is
positive and the positive tuple plateau condition for arities seven through twenty-five fails. -/
def CubeRoot31BoundaryPositive {p : CubeRootParameters .saving31Over200} {η : ℝ} {hη : 0 < η}
    (P : CubeRoot31RowMarks p hη .positive) : Prop :=
  ∃ Y : ℝ, ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log^8 ≤ (n : ℝ) →
    (n : ℝ) ≤ 2*x.X → Squarefree n → 0 < cubeRootWindowCoefficient x p .positive P.side.boundary n →
      ¬ CubeRoot31TuplePlateausOn p hη .positive (Icc 7 25) x n →
      cubeRootPartCoefficient x p .positive n ≤
        ∑ i ∈ P.side.modes, cubeRootMarkedCoefficient x p p.compensationRoughExponent (P.side.mark i) n
/-- Positive boundary coverage together with the direct row coverage yields total positive coverage. -/
theorem CubeRoot31BoundaryPositive.total {p : CubeRootParameters .saving31Over200} {η : ℝ} {hη : 0 < η}
    {P : CubeRoot31RowMarks p hη .positive} (h : CubeRoot31BoundaryPositive P) : CubeRoot31TotalPositive P := by
  obtain ⟨Y, hB⟩ := h
  obtain ⟨Z, _, hRows⟩ := P.side_covers
  obtain ⟨U, _, hMid⟩ := eventually_cubeRoot31_positiveTuplePlateaus_of_middle p hη
  refine ⟨max Y (max Z U), fun x n hx hlo hhi hSq => ?_⟩
  simp only [max_le_iff] at hx
  by_cases hPos : 0 < cubeRootWindowCoefficient x p .positive P.side.boundary n
  · apply hB x n hx.1 hlo hhi hSq hPos
    intro hPlateau
    have hZero := P.boundaryCoefficient_eq_zero_of_tuple_plateaus x n (hMid x n hx.2.2 hlo hhi hPlateau)
    exact (ne_of_gt hPos) hZero
  · have hZero := le_antisymm (le_of_not_gt hPos)
      (cubeRootWindowCoefficient_nonneg x p .positive P.side.boundary_nonneg n)
    exact P.total_positive_of_boundary_zero x n hZero (hRows x n hx.2.1 hlo hhi hSq)

/-- The discrete and continuous outputs of the regional estimates for the same pair of sides. -/
structure CubeRoot31RowEstimates {p : CubeRootParameters .saving31Over200} {η : ℝ} {hη : 0 < η}
    (P : CubeRoot31RowMarks p hη .positive) (Q : CubeRoot31RowMarks p hη .negative) : Prop where
  total_positive : CubeRoot31TotalPositive P
  central_density : ∃ Y : ℝ, ∀ (x : Scale) (N : ℕ), Y ≤ x.X → x.X < (N : ℝ) → (N : ℝ) ≤ 2*x.X →
    Even N → ∀ᵐ u : ℝ, u ∈ Set.Icc (x.X / x.log^8) ((N : ℝ) - x.X / x.log^8) →
      cubeRootMarkedAdjustmentDensity x p P.side Q.side u (N-u) ≤
        (1 - ((cubeRootMarkedComparison p P.side Q.side).retention
          ((cubeRoot31RationalBudget.negativeLower : ℝ) - 1/10000) - 1/2000)) *
          (dampedPositiveDensity x u * dampedPositiveDensity x (N-u))
/-- Turn rowwise coverage, a coarse global bound and a retention margin into estimates for the actual pair of marked sides. -/
theorem CubeRoot31RowEstimates.marked {p : CubeRootParameters .saving31Over200} {η : ℝ} {hη : 0 < η}
    {P : CubeRoot31RowMarks p hη .positive} {Q : CubeRoot31RowMarks p hη .negative}
    (h : CubeRoot31RowEstimates P Q) {C : ℝ} (hC : 0 ≤ C)
    (hCoarse : ∀ (x : Scale) (u v : ℝ), |cubeRootMarkedAdjustmentDensity x p P.side Q.side u v| ≤
      C * (dampedPositiveDensity x u * dampedPositiveDensity x v))
    (hMargin : CubeRootCase.retention .saving31Over200 ≤
      (cubeRootMarkedComparison p P.side Q.side).retention ((cubeRoot31RationalBudget.negativeLower : ℝ) - 1/10000) - 1/1000) :
    CubeRootMarkedEstimates p P.side Q.side := by
  let lower := (cubeRoot31RationalBudget.negativeLower : ℝ) - 1/10000
  let R := (cubeRootMarkedComparison p P.side Q.side).retention lower - 1/2000
  have hW {part : RoughLogPart} (W : CubeRoot31RowMarks p hη part) : W.side.HasSamplingWeights p :=
    ⟨fun i hi => (W.side_smooth.1 i hi).1, W.side_smooth.2, fun i _ => W.side_shape i⟩
  refine ⟨hW P, hW Q, ?_, ?_⟩
  · obtain ⟨Y, hY, hPos⟩ := P.side_covers
    obtain ⟨Z, _, hNeg⟩ := Q.side_covers
    obtain ⟨U, hFull⟩ := h.total_positive
    refine ⟨max Y (max Z U), hY.trans (le_max_left _ _), fun x n hx hlo hhi hSq => ?_⟩
    simp only [max_le_iff] at hx
    obtain ⟨hy, hz, hu⟩ := hx
    exact cubeRootMarkedComparison_centralCover p P.side Q.side x n (hPos x n hy hlo hhi hSq)
      (hNeg x n hz hlo hhi hSq) (hFull x n hu hlo hhi hSq)
  · obtain ⟨Y, hCentral⟩ := h.central_density
    refine ⟨lower, 1/2000, C + |1 - R|, ?_, by norm_num, add_nonneg hC (abs_nonneg _), ?_, Y, ?_⟩
    · norm_num [lower, cubeRoot31RationalBudget, cubeRootQuarticLower31_eq]
    · convert hMargin using 1
      ring
    · intro x hx N hn hTop hEven
      refine ⟨Filter.Eventually.of_forall (fun u => ?_), hCentral x N hx hn hTop hEven⟩
      refine (le_abs_self _).trans ((hCoarse x u (N-u)).trans (mul_le_mul_of_nonneg_right ?_
        (mul_nonneg (dampedPositiveDensity_nonneg x _) (dampedPositiveDensity_nonneg x _))))
      change C ≤ (1 - R) + (C + |1 - R|)
      linarith only [neg_le_abs (1-R)]

/-- Combine the labelled low-arity classification with the grouped high-arity layers. -/
theorem cubeRoot31_closedCellsCover (p : CubeRootParameters .saving31Over200) : CubeRoot31ClosedCellsCover p := by
  apply cubeRoot31_closedCellsCover_of_middle
  intro d hd short hValid θ hθ hCoeff
  by_cases hNine : d+1 ≤ 9
  · obtain ⟨r, hr, hPat, hMult, hCell⟩ := cubeRoot31_rows_exhaustive_le_nine p hNine hValid hθ hCoeff 0
    exact ⟨r, hr, hPat, hMult.symm, hCell⟩
  by_cases h24 : d+1 ≤ 24
  · exact cubeRoot31_rows_exhaustive_10_to_24 p d (mem_Icc.mpr ⟨by omega, h24⟩) hValid hθ hCoeff
  have he : d = 24 := by have := (mem_Icc.mp hd).2; omega
  subst d
  obtain ⟨r, hr, hPat, hMult, hCell⟩ := cubeRoot31_region25_exhaustive p hValid hθ
  exact ⟨r, hr, hPat, hMult.symm, hCell⟩

/-- Row geometry at a prescribed smoothing tolerance for the 49/100 threshold. -/
def CubeRoot31RegionalEstimates (ξ : ℝ) : Prop :=
  ∀ t : ℝ, 0 < t →
    ∃ (p : CubeRootParameters .saving31Over200) (η : ℝ) (hη : 0 < η)
      (U : CubeRoot31PositiveNeighborhoods p) (Q : CubeRoot31RowMarks p hη .negative),
      p.gap ≤ ξ ∧ cubeRoot31BoundaryConstant * η ≤ t ∧
        CubeRoot31RemainingModeCaps (U.rowMarks hη) t ∧ CubeRoot31RemainingModeCaps Q t

/-- The closed regions and the two systems of marks for the 49/100 threshold. -/
theorem cubeRootRegionalEstimates31_exists (ξ : ℝ) (hξ : 0 < ξ) :
    CubeRoot31RegionalEstimates ξ := by
  intro t ht
  let g : ℝ := min (1/10^30) (min ξ (t/600))
  have hg : 0 < g := lt_min (by norm_num) (lt_min hξ (div_pos ht (by norm_num)))
  have hgSmall : g ≤ 1/10^30 := min_le_left _ _
  let p : CubeRootParameters .saving31Over200 := ⟨g, hg, hgSmall.trans_lt (by norm_num)⟩
  have hpξ : p.gap ≤ ξ := (min_le_right _ _).trans (min_le_left _ _)
  have hpt : 600*p.gap ≤ t := by
    have h : p.gap ≤ t/600 := (min_le_right _ _).trans (min_le_right _ _)
    linarith only [h]
  obtain ⟨η, hη, hWidth⟩ := exists_cubeRoot31_boundaryWidth_cap ht
  obtain ⟨U, Q, hPos, hNeg⟩ := cubeRoot31_install_paid_compensation hη (cubeRoot31_closedCellsCover p) hgSmall ht.le
    (fun x _ hu hScale => cubeRootQuarticMarkedDensity_le x p hu hScale hpt)
  exact ⟨p, η, hη, U, Q, hpξ, hWidth η le_rfl, hPos, hNeg⟩
/-- At an arbitrarily small gap choose concrete marked sides satisfying the shared discrete and continuous estimates. -/
theorem cubeRootMarkedEstimates_of_regional
    (regions : ∀ ξ : ℝ, 0 < ξ → CubeRoot31RegionalEstimates ξ) (ξ : ℝ) (hξ : 0 < ξ) :
    ∃ (p : CubeRootParameters .saving31Over200) (pos neg : CubeRootMarkedSide ℕ),
      p.gap ≤ ξ ∧ CubeRootMarkedEstimates p pos neg := by
  let lower := (cubeRoot31RationalBudget.negativeLower : ℝ) - 1/10000
  let b := fun part => cubeRoot31RowCharge part CubeRoot31MarkRow.directUnits
  let d := fun part => cubeRoot31RowCharge part CubeRoot31MarkRow.compensationUnits
  obtain ⟨t, ht, hCost⟩ := exists_cubeRootSmoothedRowCost_le
    (cubeRoot31RowModes .positive) (cubeRoot31RowModes .negative) (b .positive) (d .positive)
    (b .negative) (d .negative) lower (by norm_num : (0 : ℝ) < 1/2000)
  obtain ⟨g, hg, hLower⟩ := eventually_cubeRoot31_negativeDensity_lower
  obtain ⟨p, η, hη, U, Q, hp, hWidth, hPos, hNeg⟩ :=
    regions (min ξ g) (lt_min hξ hg) t ht
  have hCells := cubeRoot31_closedCellsCover p
  let P := U.rowMarks hη
  let S := P.completeLast
  let T := Q.completeLast
  have hST : CubeRoot31RowEstimates S T := by
    refine ⟨?_, ?_⟩
    · simpa only [S, CubeRoot31RowMarks.positive_completeLast, P, CubeRoot31TotalPositive] using U.total_positive hη hCells
    · obtain ⟨Y, hP⟩ := P.central_caps_of_remaining hCells ht.le (hPos.to_rowCaps hCells hWidth)
      obtain ⟨Z, hQ⟩ := Q.central_caps_of_remaining hCells ht.le (hNeg.to_rowCaps hCells hWidth)
      obtain ⟨U, _, hL⟩ := hLower p (hp.trans (min_le_right _ _))
      refine ⟨max Y (max Z U), fun x N hx hn hTop hEven => Filter.Eventually.of_forall fun u hu => ?_⟩
      simp only [max_le_iff] at hx
      have hR {z : ℝ} (hz : z ∈ ({u, (N : ℝ)-u} : Set ℝ)) : x.X / x.log^8 ≤ z ∧ z ≤ 2*x.X := by
        have h₀ : 0 ≤ x.X / x.log^8 := div_nonneg (by linarith only [x.two_le]) (by positivity)
        rcases hz with rfl | hz
        · exact ⟨hu.1, by linarith only [hu.2, hTop, h₀]⟩
        · obtain rfl := Set.mem_singleton_iff.mp hz
          exact ⟨by linarith only [hu.2], by linarith only [hu.1, h₀, hTop]⟩
      have hA := cubeRootMarkedAdjustmentDensity_le_smoothedRowCost x p S.side T.side S.side_smooth T.side_smooth
        (u := u) (v := (N : ℝ)-u) (lower := lower) ht.le
        (fun z hz => hP x z hx.1 (hR hz).1 (hR hz).2) (fun z hz => hQ x z hx.2.1 (hR hz).1 (hR hz).2)
        (fun z hz => hL x z hx.2.2 (hR hz).1 (hR hz).2)
      apply hA.trans (mul_le_mul_of_nonneg_right ?_
        (mul_nonneg (dampedPositiveDensity_nonneg x _) (dampedPositiveDensity_nonneg x _)))
      simp only [CubeRootComparison.retention, cubeRootMarkedComparison, S.side_modes, T.side_modes,
        S.side_directCharge, S.side_markCharge, T.side_directCharge, T.side_markCharge]
      exact hCost.trans_eq (by ring)
  obtain ⟨C, hC, hCoarse⟩ := cubeRootMarkedAdjustmentDensity_coarse_bound p S.side T.side S.side_smooth T.side_smooth
  refine ⟨p, S.side, T.side, hp.trans (min_le_left _ _), hST.marked hC hCoarse ?_⟩
  simpa only [CubeRootComparison.retention, cubeRootMarkedComparison] using S.retention_le T

/-- Pass from the regional estimates at the 49/100 threshold to the cumulative count. -/
theorem cubeRootLowRepresentationCount_bound_of_regional (hGRH : DirichletLZerosOnLine)
    (regions : ∀ ξ : ℝ, 0 < ξ → CubeRoot31RegionalEstimates ξ) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt (49 / 100) X : ℝ) ≤ C * X ^ (69 / 200 + ε) := by
  obtain ⟨p, pos, neg, hp, h⟩ := cubeRootMarkedEstimates_of_regional regions (ε/2) (half_pos hε)
  have he : CubeRootCase.saving31Over200.exponent = (69 / 200 : ℝ) := by
    norm_num [CubeRootCase.exponent, CubeRootCase.endpoint]
  simpa only [CubeRootCase.threshold, he] using
    (h.certificate hGRH (cubeRootBilinearEstimate p)).lowRepresentationCount_bound ε hε hp
/-- Under Dirichlet GRH, for every ε > 0, at most O_ε(X^(69/200+ε)) even centres up to X have weighted prime-pair count below 49% of the main term. -/
theorem lowRepresentationCount_bound_69_200 (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt (49 / 100) X : ℝ) ≤ C * X ^ (69 / 200 + ε) :=
  cubeRootLowRepresentationCount_bound_of_regional hGRH cubeRootRegionalEstimates31_exists ε hε
/-- Under Dirichlet GRH, for every ε > 0, at most O_ε(X^(69/200+ε)) even integers from four to X have no representation as a sum of two primes. -/
theorem exceptionCount_bound_69_200 (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (exceptionCount X : ℝ) ≤ C * X ^ (69 / 200 + ε) := by
  obtain ⟨C, hC, h⟩ := lowRepresentationCount_bound_69_200 hGRH ε hε
  exact ⟨C, hC, fun X hX =>
    (Nat.cast_le.mpr (exceptionCount_le_lowRepresentationCountAt (49 / 100) (by norm_num) X)).trans (h X hX)⟩

end LeanGoldbach
