/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRoughEuler

/-! The parameter choices and the truncated logarithm of (DLV-E59). -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Parameter cases for the cube-root comparison and the associated exceptional-set savings. -/
inductive CubeRootCase
  | saving31Over200
  | saving153Over1000
  | savingThreeTwentieths
  | savingOneTenth

namespace CubeRootCase
/-- Power saving below the square-root exceptional-set exponent for this case. -/
def endpoint : CubeRootCase → ℝ
  | .saving31Over200 => 31 / 200
  | .saving153Over1000 => 153 / 1000
  | .savingThreeTwentieths => 3 / 20
  | .savingOneTenth => 1 / 10
/-- Fraction of the Hardy–Littlewood main term used to count low representations. -/
def threshold : CubeRootCase → ℝ
  | .saving31Over200 => 49 / 100
  | .saving153Over1000 => 4 / 5
  | .savingThreeTwentieths => 93 / 100
  | .savingOneTenth => 4 / 25
/-- Numerical retention target for the regional density estimates in this case. -/
def certifiedRetention : CubeRootCase → ℝ
  | .saving31Over200 => 493034 / 1000000
  | .saving153Over1000 => 804890 / 1000000
  | .savingThreeTwentieths => 936608 / 1000000
  | .savingOneTenth => 1
/-- Intermediate retention level halfway between the counting threshold and the regional target. -/
def retention (c : CubeRootCase) : ℝ := (c.threshold + c.certifiedRetention) / 2
/-- Exceptional-set exponent obtained by subtracting the endpoint saving from one half. -/
def exponent (c : CubeRootCase) : ℝ := 1 / 2 - c.endpoint
/-- The available endpoint savings range from one tenth to 31/200. -/
theorem endpoint_bounds (c : CubeRootCase) : 1 / 10 ≤ c.endpoint ∧ c.endpoint ≤ 31 / 200 := by
  cases c <;> norm_num [endpoint]
/-- The intermediate retention leaves positive slack above the counting threshold. -/
theorem threshold_lt_retention (c : CubeRootCase) : c.threshold < c.retention := by
  cases c <;> norm_num [threshold, retention, certifiedRetention]
/-- The regional retention target leaves positive slack above the intermediate level. -/
theorem retention_lt_certifiedRetention (c : CubeRootCase) : c.retention < c.certifiedRetention := by
  cases c <;> norm_num [threshold, retention, certifiedRetention]

end CubeRootCase
/-- A positive gap below the selected endpoint, smaller than one hundred-thousandth. -/
structure CubeRootParameters (c : CubeRootCase) where
  gap : ℝ
  gap_pos : 0 < gap
  gap_lt : gap < 1 / 100000

namespace CubeRootParameters

variable {c : CubeRootCase}
/-- Saving used in the estimates after subtracting the parameter gap. -/
def delta (p : CubeRootParameters c) : ℝ := c.endpoint - p.gap
/-- Margin in the bilinear window, equal to one hundredth of the gap. -/
def sigma (p : CubeRootParameters c) : ℝ := p.gap / 100
/-- Lower block-exponent cutoff, equal to twice the endpoint saving. -/
def lower (_ : CubeRootParameters c) : ℝ := 2 * c.endpoint
/-- Upper block-exponent cutoff, equal to one half minus the endpoint saving. -/
def upper (_ : CubeRootParameters c) : ℝ := 1 / 2 - c.endpoint
/-- Length of the interval between the two block-exponent cutoffs. -/
def width (p : CubeRootParameters c) : ℝ := p.upper - p.lower
/-- Exponent for the roughness cutoff, capped by half the block-window width and by 1/40. -/
def roughExponent (p : CubeRootParameters c) : ℝ := min (1 / 40) (p.width / 2)
/-- The effective saving lies between one twelfth and one sixth, strictly below the upper endpoint. -/
theorem delta_bounds (p : CubeRootParameters c) : 1 / 12 ≤ p.delta ∧ p.delta < 1 / 6 := by
  unfold delta
  exact ⟨by linarith [c.endpoint_bounds.1, p.gap_lt], by linarith [c.endpoint_bounds.2, p.gap_pos]⟩
/-- The window has width between 7/200 and one fifth. -/
theorem width_bounds (p : CubeRootParameters c) : 7 / 200 ≤ p.width ∧ p.width ≤ 1 / 5 := by
  dsimp [width, upper, lower]
  exact ⟨by linarith [c.endpoint_bounds.2], by linarith [c.endpoint_bounds.1]⟩
/-- The roughness cutoff has a strictly positive exponent. -/
theorem roughExponent_pos (p : CubeRootParameters c) : 0 < p.roughExponent :=
  lt_min (by norm_num) (by linarith [p.width_bounds.1])
/-- The block window enlarged by a quarter gap still lies inside the bilinear window. -/
theorem expandedWindow_inside_bilinear (p : CubeRootParameters c) :
    2 * p.delta + p.sigma < p.lower - p.gap / 4 ∧
      p.upper + p.gap / 4 < 1 / 2 - p.delta - p.sigma := by
  dsimp [delta, sigma, lower, upper]
  exact ⟨by linarith [p.gap_pos], by linarith [p.gap_pos]⟩
/-- The Type I cutoff lies strictly below the upper block exponent. -/
theorem typeI_cutoff_lt_upper (p : CubeRootParameters c) : 1 / 4 + p.delta / 2 + p.sigma < p.upper := by
  dsimp [delta, sigma, upper]
  linarith [c.endpoint_bounds.2, p.gap_pos]

end CubeRootParameters

variable {c : CubeRootCase}
/-- Smooth window selecting the small-block side of the logarithmic partition. -/
def cubeRootBlockWindow (p : CubeRootParameters c) (t : ℝ) : ℝ :=
  Real.smoothTransition ((p.lower + 2 * p.width / 3 - t) / (p.width / 3))
/-- Multiply the deletion factors over all nonempty labelled subsets of the supplied exponent tuple. -/
def cubeRootDeletionProduct (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) : ℝ :=
  ∏ S ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅,
    (1 - groupedInterval p.gap p.lower p.upper (roughBlockScale θ S))
/-- A subset whose exponent lies in the deletion plateau makes the entire product vanish. -/
theorem cubeRootDeletionProduct_eq_zero (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ)
    (S : Finset (Fin k)) (hS : S.Nonempty) (hLow : p.lower - p.gap / 8 ≤ roughBlockScale θ S)
    (hHigh : roughBlockScale θ S ≤ p.upper + p.gap / 8) : cubeRootDeletionProduct p θ = 0 := by
  unfold cubeRootDeletionProduct
  refine Finset.prod_eq_zero (Finset.mem_erase.mpr ⟨hS.ne_empty, by simp⟩) ?_
  unfold groupedInterval
  rw [groupedLowerCut_eq_one p.gap_pos hLow,
    groupedLowerCut_eq_one p.gap_pos (by linarith only [hHigh] : -p.upper - p.gap / 8 ≤ -roughBlockScale θ S)]
  norm_num
/-- On surviving coordinates the weighted partition multiplier is an integer. -/
theorem cubeRootPartitionMultiplier_integer (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ)
    (hP : cubeRootDeletionProduct p θ ≠ 0) :
    ∃ z : ℤ, roughPartitionMultiplier θ (cubeRootBlockWindow p) = z := by
  apply roughPartitionMultiplier_integer_of_indicator θ (cubeRootBlockWindow p) (p.lower - p.gap / 8)
  intro S hS
  have hw : 0 < p.width := by linarith [p.width_bounds.1]
  unfold cubeRootBlockWindow
  split_ifs with h
  · apply Real.smoothTransition.one_of_one_le
    exact (le_div_iff₀ (by positivity : 0 < p.width / 3)).mpr (by linarith [p.gap_pos])
  · have hLong := lt_of_not_ge (fun hHigh => hP
      (cubeRootDeletionProduct_eq_zero p θ S hS (le_of_not_gt h) hHigh))
    apply Real.smoothTransition.zero_of_nonpos
    refine div_nonpos_of_nonpos_of_nonneg ?_ (by positivity)
    have hWidth : p.width = p.upper - p.lower := rfl
    linarith only [hWidth, hLong, hw, p.gap_pos]

/-- The signed coefficient of the truncated convolution logarithm with the cube-root window. -/
def cubeRootLogCoefficient (x : Scale) (p : CubeRootParameters c) (n : ℕ) : ℝ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
    ∑ a ∈ roughAtomTuples x j n,
      let θ := fun i => roughAtomScale x ((a i ^ j i : ℕ) : ℝ)
      Real.log n * x.damping n * roughProductWindow x n *
        (cubeRootDeletionProduct p θ * roughPartitionMultiplier θ (cubeRootBlockWindow p)) /
        (k.factorial : ℝ) *
        ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i)
/-- Fourier sum of the truncated logarithmic coefficients at the chosen scale. -/
def cubeRootLogSum (x : Scale) (p : CubeRootParameters c) (α : Circle) : ℂ :=
  ∑ n ∈ Icc 1 x.H0, (cubeRootLogCoefficient x p n : ℂ) * frequency n α
/-- The logarithmic Fourier sum is continuous on the circle. -/
theorem continuous_cubeRootLogSum (x : Scale) (p : CubeRootParameters c) : Continuous (cubeRootLogSum x p) :=
  continuous_finsetSum _ (fun n _ => continuous_const.mul (fourier (n : ℤ)).continuous)

end LeanGoldbach
