/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

/-! Verify rational simplex coordinates and their barycentric inverses after clearing a common denominator. -/

open Finset

namespace LeanGoldbach.CubeRootPolytopeSimplex

/-- The integer numerator at the common denominator of a certificate. -/
def scaledNumerator (D : ℕ) (q : ℚ) : ℤ :=
  q.num * (D / q.den : ℕ)
/-- The scaled integer numerator represents the rational coordinate times its common denominator. -/
theorem scaledNumerator_eq (D : ℕ) (q : ℚ) (h : q.den ∣ D) :
    (scaledNumerator D q : ℚ) = q * D := by
  obtain ⟨k, rfl⟩ := h
  have hq : q * (q.den : ℚ) = q.num := (eq_div_iff (by positivity : (q.den : ℚ) ≠ 0)).mp q.num_div_den.symm
  simp only [scaledNumerator, Nat.mul_div_cancel_left _ q.den_pos, Int.cast_mul, Int.cast_natCast, Nat.cast_mul,
    ← mul_assoc, hq]

/-- Integer row sums, positive coordinates and the scaled inverse identity. -/
def scaledGeometry {d : ℕ} (s : CubeRootPolytopeSimplex d) (D : ℕ) : Prop :=
  let V := fun j i => scaledNumerator D (s.vertices j i)
  let B := fun j i => scaledNumerator D (s.barycentric j i)
  D ≠ 0 ∧ (∀ j i, (s.vertices j i).den ∣ D ∧ (s.barycentric j i).den ∣ D) ∧
    (∀ j, ∑ i, V j i = (D : ℤ)) ∧ (∀ j i, 0 < V j i) ∧
    (∀ j i, ∑ v, B v j * V v i = if i = j then (D : ℤ) * D else 0)
/-- Decide the denominator, row-sum, positivity and inverse-matrix conditions for a simplex at integer scale `D`. -/
instance {d : ℕ} (s : CubeRootPolytopeSimplex d) (D : ℕ) : Decidable (s.scaledGeometry D) := by
  unfold scaledGeometry
  infer_instance
/-- Verified geometry at the common integer scale yields the rational simplex geometry conditions. -/
theorem geometry_of_scaled {d : ℕ} (s : CubeRootPolytopeSimplex d) {D : ℕ} (h : s.scaledGeometry D) :
    s.geometry := by
  obtain ⟨hD, hDiv, hMass, hPos, hDual⟩ := h
  have hDpos : (0 : ℚ) < D := by exact_mod_cast Nat.pos_of_ne_zero hD
  have hV j i := scaledNumerator_eq D (s.vertices j i) (hDiv j i).1
  have hB j i := scaledNumerator_eq D (s.barycentric j i) (hDiv j i).2
  refine ⟨fun j => ?_, fun j i => ?_, fun j i => ?_⟩
  · have hq := congrArg ((↑) : ℤ → ℚ) (hMass j)
    simp only [Int.cast_sum, hV, Int.cast_natCast, ← Finset.sum_mul] at hq
    exact (mul_right_cancel₀ hDpos.ne' (hq.trans (one_mul _).symm))
  · have hq : (0:ℚ) < (scaledNumerator D (s.vertices j i) : ℤ) := by exact_mod_cast hPos j i
    rw [hV] at hq
    exact pos_of_mul_pos_left hq hDpos.le
  · have hq := congrArg ((↑) : ℤ → ℚ) (hDual j i)
    simp only [Int.cast_sum, Int.cast_mul, Int.cast_ite, Int.cast_natCast, Int.cast_zero, hV, hB] at hq
    simp_rw [show ∀ v, s.barycentric v j * D * (s.vertices v i * D) =
        s.barycentric v j * s.vertices v i * (D * D) by intro v; ring] at hq
    rw [← Finset.sum_mul] at hq
    apply mul_right_cancel₀ (mul_ne_zero hDpos.ne' hDpos.ne')
    convert hq using 1
    split_ifs <;> simp_all

end LeanGoldbach.CubeRootPolytopeSimplex
