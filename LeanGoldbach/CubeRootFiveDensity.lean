/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootVertexQuadrature
import LeanGoldbach.CubeRootFiveRegions

/-! Direct bounds for the five-factor regions of the 31/200 certificate. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- The edges selected by the rational longest-relative-edge rule in the paper
certificate, in breadth-first order. -/
private def cubeRootFiveSubdivisionEdges : Fin 6 → Fin 31 → Fin 5 × Fin 5 :=
  ![![(0, 4), (1, 4), (0, 4), (2, 4), (0, 3), (3, 4), (0, 3), (3, 4), (0, 3),
      (3, 4), (0, 2), (2, 4), (0, 3), (3, 4), (0, 2), (0, 4), (0, 3), (1, 3),
      (0, 2), (2, 4), (0, 1), (2, 4), (0, 1), (1, 4), (0, 2), (1, 4), (0, 2),
      (2, 4), (1, 3), (2, 4), (0, 1)],
    ![(0, 4), (1, 4), (0, 3), (2, 4), (1, 3), (1, 3), (0, 4), (0, 4), (2, 3),
      (2, 3), (0, 2), (2, 3), (2, 4), (2, 4), (0, 2), (1, 4), (0, 3), (0, 3),
      (0, 2), (0, 3), (0, 2), (2, 4), (0, 1), (0, 3), (2, 4), (1, 4), (0, 2),
      (1, 4), (0, 2), (2, 4), (0, 3)],
    ![(0, 3), (1, 3), (0, 4), (0, 3), (1, 4), (1, 4), (0, 2), (2, 3), (0, 4),
      (0, 4), (1, 2), (3, 4), (1, 2), (1, 2), (0, 1), (1, 3), (0, 2), (2, 3),
      (0, 2), (2, 4), (0, 2), (0, 2), (0, 1), (0, 4), (2, 3), (2, 3), (1, 3),
      (0, 2), (1, 3), (1, 3), (0, 3)],
    ![(0, 3), (1, 3), (0, 4), (0, 3), (1, 4), (1, 4), (0, 2), (1, 3), (0, 4),
      (0, 4), (1, 2), (3, 4), (1, 2), (1, 2), (0, 3), (2, 3), (1, 4), (1, 4),
      (0, 2), (3, 4), (0, 2), (0, 2), (0, 1), (0, 4), (2, 3), (2, 3), (1, 3),
      (2, 3), (1, 3), (1, 3), (0, 4)],
    ![(0, 2), (0, 1), (0, 3), (1, 2), (0, 2), (1, 2), (0, 4), (0, 2), (0, 3),
      (1, 2), (0, 3), (2, 3), (0, 1), (1, 2), (0, 1), (2, 4), (0, 3), (1, 3),
      (0, 4), (0, 4), (1, 3), (1, 3), (0, 4), (0, 3), (2, 4), (2, 3), (0, 3),
      (2, 4), (1, 3), (1, 2), (0, 2)],
    ![(0, 1), (1, 4), (0, 4), (0, 4), (1, 3), (1, 4), (0, 2), (2, 4), (0, 2),
      (0, 2), (1, 2), (2, 4), (0, 2), (2, 4), (0, 3), (1, 3), (1, 2), (1, 2),
      (0, 3), (2, 4), (0, 3), (0, 2), (0, 1), (3, 4), (0, 2), (1, 2), (1, 3),
      (1, 3), (1, 2), (1, 3), (0, 1)]]
/-- Choose the stored bisection edge of a five-atom simplex at a tree position, with a degenerate edge as fallback. -/
private def cubeRootFiveSubdivisionEdge (r : Fin 6) (position : ℕ) : Fin 5 × Fin 5 :=
  if h : position < 31 then cubeRootFiveSubdivisionEdges r ⟨position, h⟩ else (0, 0)
/-- Five levels of the recorded midpoint subdivisions for one five-atom region. -/
private def cubeRootFiveSubdivisions (r : Fin 6) : List (Fin 5 → Fin 5 → ℚ) :=
  cubeRootSimplexSubdivision (cubeRootFiveSubdivisionEdge r) 5 0 (cubeRootFiveVertex r)

/-- The five-factor direct density caps in units of `10⁻¹⁴`. -/
def cubeRootFiveDirectUnits : Fin 6 → ℕ :=
  ![0, 3539800500600, 2094995851800, 9401192277600, 7555804099200, 2598851911200]
/-- Explicit rational three-by-three minor used to evaluate the projected four-dimensional determinant. -/
private def cubeRootFiveMinorDet (M : Matrix (Fin 3) (Fin 3) ℚ) : ℚ :=
  M 0 0 * M 1 1 * M 2 2 - M 0 0 * M 1 2 * M 2 1 -
    M 0 1 * M 1 0 * M 2 2 + M 0 1 * M 1 2 * M 2 0 +
    M 0 2 * M 1 0 * M 2 1 - M 0 2 * M 1 1 * M 2 0
/-- Laplace expansion of the projected determinant of the five listed simplex vertices. -/
private def cubeRootFiveDet (v : Fin 5 → Fin 5 → ℚ) : ℚ :=
  let M := cubeRootVertexMatrix (fun (j : Fin 5) (i : Fin 4) => v j i.castSucc)
  ∑ j : Fin 4, (-1) ^ (j : ℕ) * M 0 j * cubeRootFiveMinorDet (M.submatrix Fin.succ j.succAbove)
/-- The executable five-vertex determinant equals the geometric projected determinant. -/
private theorem cubeRootFiveDet_eq (v : Fin 5 → Fin 5 → ℚ) :
    cubeRootFiveDet v = cubeRootProjectedVertexDet v := by
  unfold cubeRootFiveDet cubeRootProjectedVertexDet
  rw [Matrix.det_succ_row_zero]
  simp only [cubeRootFiveMinorDet, Matrix.det_fin_three]
/-- Rational harmonic upper estimate from the five vertex weights, projected determinant and factor 1/120. -/
private def cubeRootFiveVertexUpper (v : Fin 5 → Fin 5 → ℚ) : ℚ :=
  |cubeRootFiveDet v| * (∑ j, ∏ i, (v j i)⁻¹) / 120
/-- The five-vertex rational estimate equals the general simplex harmonic upper bound. -/
private theorem cubeRootFiveVertexUpper_eq (v : Fin 5 → Fin 5 → ℚ) :
    cubeRootFiveVertexUpper v = cubeRootHarmonicVertexUpper v := by
  norm_num [cubeRootFiveVertexUpper, cubeRootHarmonicVertexUpper, cubeRootFiveDet_eq, Nat.factorial_succ]

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
/-- Verify the subdivision determinant and rational cost inequalities for the five-atom quadrature data. -/ private theorem cubeRootFiveQuadratureArithmetic :
    (∀ r v, ∑ i, cubeRootFiveVertex r v i = 1) ∧
    (∀ r v i, 0 < cubeRootFiveVertex r v i) ∧
    (∀ r, (cubeRootFiveSubdivisions r).all (fun v => decide (cubeRootFiveDet v ≠ 0)) = true) ∧
    (∀ r, (cubeRootFiveCoefficient r : ℚ) * ((cubeRootFiveSubdivisions r).map cubeRootFiveVertexUpper).sum ≤
      (cubeRootFiveDirectUnits r : ℚ) / 10 ^ 14) := by
  decide +kernel
/-- Transfer the finite arithmetic checks to the geometric simplex costs of all five-atom subdivisions. -/
private theorem cubeRootFiveQuadratureChecks :
    (∀ r v, ∑ i, cubeRootFiveVertex r v i = 1) ∧
    (∀ r v i, 0 < cubeRootFiveVertex r v i) ∧
    (∀ r, (cubeRootFiveSubdivisions r).all (fun v => decide (cubeRootProjectedVertexDet v ≠ 0)) = true) ∧
    (∀ r, (cubeRootFiveCoefficient r : ℚ) * ((cubeRootFiveSubdivisions r).map cubeRootHarmonicVertexUpper).sum ≤
      (cubeRootFiveDirectUnits r : ℚ) / 10 ^ 14) := by
  simpa only [cubeRootFiveDet_eq, show cubeRootFiveVertexUpper = cubeRootHarmonicVertexUpper from
    funext cubeRootFiveVertexUpper_eq] using cubeRootFiveQuadratureArithmetic

/-- Bound each five-atom harmonic integral, weighted by its signed row multiplier, by its rational quadrature allowance. -/
theorem cubeRootFive_hull_direct_upper (r : Fin 6) :
    (cubeRootFiveCoefficient r : ℝ) *
      (∫ a in cubeRootSimplexProjection '' cubeRootFiveRegionHull r, cubeRootSimplexHarmonic 1 a) ≤
      (cubeRootFiveDirectUnits r : ℝ) / 10 ^ 14 := by
  have hPos : ∀ r, 0 ≤ cubeRootFiveCoefficient r := by decide +kernel
  have hDet : ∀ v ∈ cubeRootFiveSubdivisions r, cubeRootProjectedVertexDet v ≠ 0 := by
    intro v hv
    exact of_decide_eq_true (List.all_eq_true.mp (cubeRootFiveQuadratureChecks.2.2.1 r) v hv)
  have hUpper := cubeRootHarmonicIntegral_le_subdivision (cubeRootFiveSubdivisionEdge r) 5 0 (cubeRootFiveVertex r)
    (cubeRootFiveQuadratureChecks.1 r) (cubeRootFiveQuadratureChecks.2.1 r) hDet
  have hCap : (cubeRootFiveCoefficient r : ℝ) *
      (((cubeRootFiveSubdivisions r).map cubeRootHarmonicVertexUpper).sum : ℚ) ≤
      (cubeRootFiveDirectUnits r : ℝ) / 10 ^ 14 := by
    simpa only [Rat.cast_mul, Rat.cast_intCast, Rat.cast_div, Rat.cast_natCast, Rat.cast_pow, Rat.cast_ofNat] using
      (Rat.cast_le (K := ℝ)).mpr (cubeRootFiveQuadratureChecks.2.2.2 r)
  exact (mul_le_mul_of_nonneg_left hUpper (by exact_mod_cast hPos r)).trans hCap

/-- The direct positive signal of each five-factor region has the corresponding
rational density cap on the central frequency range. -/
theorem cubeRootFive_actual_direct_upper (x : Scale) (p : CubeRootParameters .saving31Over200)
    (r : Fin 6) {u : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootContinuousTupleDensity x (k := 4) (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p .positive
        (cubeRootOrderedRegionWindow p (cubeRootFiveShort r)) (fun _ => 1)) u ≤
      (x.damping u * roughProductWindow x u) * ((cubeRootFiveDirectUnits r : ℝ) / 10 ^ 14) := by
  have hPos : ∀ r, 0 ≤ cubeRootFiveCoefficient r := by decide +kernel
  have h := cubeRootFive_actual_direct_le_hullIntegral x p r .positive hu hScale
  rw [RoughLogPart.multiplier, max_eq_left (by exact_mod_cast hPos r)] at h
  exact h.trans (mul_le_mul_of_nonneg_left (cubeRootFive_hull_direct_upper r)
    (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _)))

end LeanGoldbach
