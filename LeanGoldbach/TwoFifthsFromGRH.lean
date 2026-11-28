/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import Main
import LeanGoldbach.TwoFifths

namespace LeanGoldbach.TwoFifths
/-- Using the upstream Dirichlet GRH theorem, bound the count below 4/25 of the main term by Oε(X^(2/5+ε)). -/
theorem lowRepresentationCount_bound_fromGRH (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt (4 / 25) X : ℝ) ≤ C * X ^ (2 / 5 + ε) :=
  lowRepresentationCount_bound LFunction_eq_zero_re ε hε
/-- Using the upstream Dirichlet GRH theorem, bound the number of unrepresented even centres by Oε(X^(2/5+ε)). -/
theorem exceptionCount_bound_fromGRH (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X → (exceptionCount X : ℝ) ≤ C * X ^ (2 / 5 + ε) :=
  exceptionCount_bound LFunction_eq_zero_re ε hε

end LeanGoldbach.TwoFifths
