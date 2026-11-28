/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootQuarticLower
import LeanGoldbach.CubeRootWindowDensityPartition

/-! The central lower bound for the complete negative continuous density. -/

noncomputable section

open Finset

namespace LeanGoldbach

/-- Keeping the four-factor term in the nonnegative sum for the full negative
density gives the lower coefficient used in the central comparison. -/
theorem eventually_cubeRoot31_negativeDensity_lower :
    ∃ g > (0 : ℝ), ∀ (p : CubeRootParameters .saving31Over200), p.gap ≤ g →
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (u : ℝ), Y ≤ x.X →
        x.X / x.log ^ 8 ≤ u → u ≤ 2 * x.X →
        ((cubeRoot31RationalBudget.negativeLower : ℝ) - 1 / 10000) * dampedPositiveDensity x u ≤
          cubeRootWindowDensity x p .negative (fun _ _ _ => 1) u := by
  obtain ⟨g, hg, Y, hY, hLower⟩ := eventually_cubeRootQuartic31_actual_direct_lower
    (by norm_num : (0 : ℝ) < 1 / 10000)
  refine ⟨g, hg, fun p hp => ?_⟩
  obtain ⟨Z, _, hCentral⟩ := eventually_cubeRootCentralLogScale p
  refine ⟨max (max Y Z) (Real.exp 2), (hY.trans (le_max_left _ _)).trans (le_max_left _ _), ?_⟩
  intro x u hx hLo hHi
  have hxY := (le_max_left Y Z).trans ((le_max_left _ _).trans hx)
  have hxZ := (le_max_right Y Z).trans ((le_max_left _ _).trans hx)
  obtain ⟨hu, hScale⟩ := hCentral x u hxZ hLo hHi
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hLog : 2 ≤ x.log := by
    apply (Real.le_log_iff_exp_le (by linarith only [hX] : 0 < 2 * x.X)).mpr
    exact ((le_max_right _ _).trans hx).trans (by linarith only [hX])
  have hDenom : 0 < x.X * x.log ^ 2 := mul_pos hX (sq_pos_of_pos (by linarith only [hLog]))
  have hTwice : 2 * u ≤ x.X * x.log ^ 2 := calc
    _ ≤ x.X * 4 := by linarith only [hHi]
    _ ≤ _ := mul_le_mul_of_nonneg_left (by nlinarith only [hLog, sq_nonneg (x.log - 2)]) hX.le
  have hProduct : roughProductWindow x u = 1 := by
    unfold roughProductWindow
    exact Real.smoothTransition.one_of_one_le
      (by linarith only [(div_le_one hDenom).mpr hTwice])
  have hBudget : (cubeRoot31RationalBudget.negativeLower : ℝ) = (cubeRootQuarticLower31 : ℝ) := rfl
  have hQuartic := hLower p x u hp hxY hu hScale
  rw [hProduct, mul_one] at hQuartic
  rw [hBudget, dampedPositiveDensity, ite_eq_left (zero_lt_one.trans hu)]
  refine hQuartic.trans ?_
  change cubeRootDensityAtArity x (fun _ : Fin 4 => x.X ^ p.roughExponent)
    (cubeRootWindowTupleWeight x p .negative (fun _ _ _ => 1) (fun _ => 1)) u ≤ _
  unfold cubeRootWindowDensity
  exact single_le_sum
    (fun k _ => cubeRootDensityAtArity_window_nonneg x p .negative
      (window := fun _ _ _ => 1) (fun _ _ => zero_le_one) k u)
    (by decide : 4 ∈ Icc 1 groupedMaxAtoms)

end LeanGoldbach
