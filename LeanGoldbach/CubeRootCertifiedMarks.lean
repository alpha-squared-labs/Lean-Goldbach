/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkRowsData
import LeanGoldbach.CubeRootProjectionSmoothing
import LeanGoldbach.CubeRootDensityBudget

/-! Kernel checks of the labeled and grouped mark choices at 31/200. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

set_option maxRecDepth 8192 in
/-- Every tabulated row up to arity 28 passes the admissibility test for its arity. -/ private theorem cubeRoot31MarkRows_all_admissible :
    ∀ k : Fin 29, (cubeRoot31MarkRows k).all (fun r => decide (r.admissible k)) = true := by
  decide +kernel

set_option maxRecDepth 8192 in
/-- Each tabulated row is assigned to the density group determined by its two recorded costs. -/ private theorem cubeRoot31MarkRows_all_groups :
    ∀ k : Fin 29, (cubeRoot31MarkRows k).all (fun r => r.group == cubeRoot31DensityGroup r.directUnits r.compensationUnits) =
      true := by decide +kernel
/-- Read the density group of an actual row from its direct and compensation units. -/
theorem cubeRoot31MarkRow_group {k : Fin 29} {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows k) :
    r.group = cubeRoot31DensityGroup r.directUnits r.compensationUnits :=
  beq_iff_eq.mp ((List.all_eq_true.mp (cubeRoot31MarkRows_all_groups k)) r hr)
/-- Every member of the row table is admissible at the indicated arity. -/
theorem cubeRoot31MarkRow_admissible {k : Fin 29} {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows k) :
    r.admissible k := of_decide_eq_true ((List.all_eq_true.mp (cubeRoot31MarkRows_all_admissible k)) r hr)

/-- The projected marks returned by the optimizer are long-complement marks
on the closed labeled region, including the grouped subregions of that pattern. -/
theorem cubeRoot31MarkRow_long {k : Fin 29} {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows k)
    (hm : r.markBits ≠ 0) (p : CubeRootParameters .saving31Over200)
    {θ : Fin k.val → ℝ} (hθ : θ ∈ cubeRootClosedRegion p (r.pattern k)) :
    p.upper ≤ roughBlockScale θ (univ \ r.marks k) :=
  r.mark_long (cubeRoot31MarkRow_admissible hr) hm p hθ
/-- Locate each required five-atom pattern with its prescribed marks and signed coefficient. -/
private theorem cubeRoot31FiveRows_check : ∀ s : Fin 6, s ≠ 0 →
    (cubeRoot31MarkRows 5).any (fun r =>
      r.pattern 5 == cubeRootFiveShort s && r.marks 5 == cubeRootFiveMark s &&
      r.coefficient == cubeRootFiveCoefficient s) = true := by decide +kernel

/-- All active five-atom patterns and multipliers agree with the numerical table.
The only omitted pattern has zero multiplier. -/
theorem cubeRoot31FiveRows_exhaustive (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 5))} (hValid : short ∈ cubeRootBlockPatterns 5)
    (hRegion : (cubeRootClosedRegion p short).Nonempty) (hCoeff : cubeRootPatternMultiplier short ≠ 0) :
    ∃ (r : CubeRoot31MarkRow) (s : Fin 6), r ∈ cubeRoot31MarkRows 5 ∧ short = r.pattern 5 ∧
      r.marks 5 = cubeRootFiveMark s ∧ r.coefficient = cubeRootPatternMultiplier short ∧
      cubeRootClosedRegion p short = cubeRootFiveRegionHull s := by
  obtain ⟨s, hs, hHull⟩ := cubeRootFiveRegions_exhaustive p hValid hRegion
  have hNonzero : s ≠ 0 := by
    rintro rfl
    exact hCoeff (hs ▸ (cubeRootFivePatternMultiplier 0))
  obtain ⟨r, hr, hc⟩ := List.any_eq_true.mp (cubeRoot31FiveRows_check s hNonzero)
  simp only [Bool.and_eq_true, beq_iff_eq] at hc
  refine ⟨r, s, hr, hs.trans hc.1.1.symm, hc.1.2, ?_, hHull⟩
  rw [hc.2, hs, cubeRootFivePatternMultiplier]

/-- The actual quartic row uses the two-mark weight. -/
theorem cubeRoot31QuarticRow_covers {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 4)
    (p : CubeRootParameters .saving31Over200) :
    r.markBits = 0 ∧ ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2*x.X → Squarefree n →
      cubeRootWindowCoefficient x p .negative (cubeRootOrderedRegionWindow p (r.pattern 4)) n ≤
        cubeRootMarkedCoefficient x p p.compensationRoughExponent (cubeRootQuarticMarkWeight p) n := by
  have h : (cubeRoot31MarkRows 4).all (fun row => row.markBits == 0) = true := by decide +kernel
  exact ⟨beq_iff_eq.mp ((List.all_eq_true.mp h) r hr), eventually_cubeRootOrderedQuarticCompensation_covers p
    (r.pattern_valid 4)⟩

/-- For every ordinary row, the same projected weight pays for the original
squarefree coefficients and for the specified harmonic projection, to within ε. -/
theorem eventually_cubeRoot31MarkRow_covers {k : Fin 29} {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows k)
    (hm : r.markBits ≠ 0) (p : CubeRootParameters .saving31Over200) {K : Set (Fin k.val → ℝ)}
    (hK : IsCompact K) (hSub : K ⊆ cubeRootClosedRegion p (r.pattern k))
    (window : ∀ m : ℕ, (Fin m → ℕ) → (Fin m → ℝ) → ℝ)
    (hNonneg : ∀ m j θ, 0 ≤ window m j θ)
    (hWindow : ∀ m j θ, window m j θ ≤ cubeRootOrderedRegionWindow p (r.pattern k) m j θ)
    {tol : ℝ} (hTol : 0 < tol)
    (hSelect : ∀ θ ∈ cubeRootClosedRegion p (r.pattern k), ∀ (ρ : Equiv.Perm (Fin k.val)) (j : Fin k.val → ℕ) (s : ℝ),
      |s - 1| ≤ tol → 0 < window k j ((s • θ) ∘ ρ) → θ ∈ K)
    {V : Set (Fin (r.marks k).card → ℝ)} (hV : IsOpen V)
    (hInside : cubeRootMarkProjection (r.marks k) '' K ⊆ V) {ε : ℝ} (hε : 0 < ε) :
    ∃ w : (Fin (r.marks k).card → ℝ) → ℝ, ContDiff ℝ ∞ w ∧ (∀ a, w a ∈ Set.Icc 0 1) ∧
      (∀ a, w a ≠ 0 → a ∈ V ∧ (∑ i, a i) < 1 - p.lower) ∧
      (∫ a, w a * ∏ i, (a i)⁻¹) ≤ (∫ a in cubeRootMarkProjection (r.marks k) '' K, ∏ i, (a i)⁻¹) + ε ∧
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
        (n : ℝ) ≤ 2 * x.X → Squarefree n → ∀ part : RoughLogPart,
        cubeRootWindowCoefficient x p part window n ≤ cubeRootMarkedCoefficient x p p.compensationRoughExponent
          (cubeRootProjectedMarkWeight (fun a => part.multiplier (cubeRootPatternMultiplier (r.pattern k) : ℝ) * w a)) n := by
  have hMark := (cubeRoot31MarkRow_admissible hr).2.2
  rw [ite_eq_right hm] at hMark
  exact eventually_cubeRootSubregionMark_harmonic p (r.pattern_valid k) hK hSub window hNonneg hWindow hTol hSelect _
    hMark.1 hMark.2.1 (fun θ hθ => cubeRoot31MarkRow_long hr hm p (hSub hθ)) hV hInside hε
/-- List the rows in a specified density group and coefficient sign across all tabulated arities. -/
def cubeRoot31MarkRowsInGroup (part : RoughLogPart) (g : Fin 18) : List CubeRoot31MarkRow :=
  ((List.range 29).flatMap cubeRoot31MarkRows).filter fun r => r.group == g &&
    match part with
    | .positive => decide (0 < r.coefficient)
    | .negative => decide (r.coefficient < 0)

set_option maxRecDepth 8192 in
/-- Recompute the eighteen pairs of caps for both signs directly from the
listed rows, including the factor 1.0001 for smoothing. -/
theorem cubeRoot31MarkRows_group_caps (part : RoughLogPart) (g : Fin 18) :
    10001 * ((cubeRoot31MarkRowsInGroup part g).map CubeRoot31MarkRow.directUnits).sum =
      cubeRoot31GroupedDirectUnits part g ∧
    10001 * ((cubeRoot31MarkRowsInGroup part g).map CubeRoot31MarkRow.compensationUnits).sum =
      cubeRoot31GroupedCompensationUnits part g := by
  cases part <;> revert g <;> decide +kernel

end LeanGoldbach
