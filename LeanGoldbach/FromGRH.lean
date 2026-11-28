/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import Main
import LeanGoldbach.CubeRootExceptionalSet
import LeanGoldbach.TwoFifthsFromGRH

/-! Instantiate the two cumulative 69/200 bounds with the readable GRH theorem. -/

namespace LeanGoldbach
/-- Using the upstream Dirichlet GRH theorem, bound the cumulative count below 49% of the main term by Oε(X^(69/200+ε)). -/
theorem lowRepresentationCount_bound_69_200_fromGRH (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt (49 / 100) X : ℝ) ≤ C * X ^ (69 / 200 + ε) :=
  lowRepresentationCount_bound_69_200 LFunction_eq_zero_re ε hε
/-- Using the upstream Dirichlet GRH theorem, bound the number of unrepresented even centres by Oε(X^(69/200+ε)). -/
theorem exceptionCount_bound_69_200_fromGRH (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (exceptionCount X : ℝ) ≤ C * X ^ (69 / 200 + ε) :=
  exceptionCount_bound_69_200 LFunction_eq_zero_re ε hε

end LeanGoldbach
