/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootProjectedHullCertificate
import LeanGoldbach.CubeRootMarkedCofactorGrid

/-! Marked-sum ranges, excluded cofactor intervals and harmonic budgets for
the five- and six-atom cells. -/

noncomputable section
open Finset MeasureTheory
namespace LeanGoldbach
/-- Mask of marked coordinates and dual certificates bounding their sum on the row cell. -/
structure CubeRootLowMarkRange (d : ℕ) where
  mask : ℕ
  lowerDual : CubeRootCellDual d
  upperDual : CubeRootCellDual d
/-- Selected coordinate ranges and a fine prefix-grid certificate for the remaining cofactor. -/
structure CubeRootFineMarkGrid (d : ℕ) where
  ranges : List (CubeRootLowMarkRange d)
  table : CubeRootCofactorPrefixCertificate
/-- Projected hull, marked-sum interval bounds and optional grid refinement for a low-arity row. -/
structure CubeRootLowMarkCertificate (d : ℕ) where
  geometry : CubeRootProjectedHullCertificate d
  lowerDual : CubeRootCellDual d
  upperDual : CubeRootCellDual d
  refinement : Option (CubeRootFineMarkGrid d)

namespace CubeRootLowMarkRange
/-- Coordinates selected by the range certificate's binary mask. -/
def subset {d : ℕ} (b : CubeRootLowMarkRange d) (m : ℕ) : Finset (Fin m) := univ.filter fun i => b.mask.testBit i.val

variable {d m : ℕ} (label : Fin m → Fin (d+1))
/-- Linear form summing the selected labelled coordinates with a common coefficient. -/
private def target (J : Finset (Fin m)) (v : ℚ) (j : Fin (d+1)) : ℚ :=
  ∑ i ∈ J, if label i = j then v else 0
/-- Checks the dual certificates for the lower and upper bounds on this sum. -/
def check (r : CubeRoot31MarkRow) (J : Finset (Fin m)) (lo hi : CubeRootCellDual d) : Bool :=
  lo.check r (target label J (-1)) && hi.check r (target label J 1)
/-- The checked dual inequalities place the selected coordinate sum in their closed interval. -/
theorem mem_of_check {r : CubeRoot31MarkRow} (J : Finset (Fin m)) (lo hi : CubeRootCellDual d)
    (h : check label r J lo hi = true) (p : CubeRootParameters .saving31Over200)
    {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0) :
    (∑ i ∈ J, θ (label i)) ∈ Set.Icc (-(lo.bound r : ℝ)) (hi.bound r : ℝ) := by
  have hPair := Bool.and_eq_true_iff.mp h
  have he (v : ℚ) : ∑ j, ((target label J v j : ℚ) : ℝ) * θ j = (v : ℝ) * ∑ i ∈ J, θ (label i) := by
    unfold target
    push_cast
    simp only [Finset.sum_mul]
    rw [Finset.sum_comm]
    simp only [apply_ite (fun z : ℚ => (z : ℝ)), Rat.cast_zero, ite_mul, zero_mul,
      Finset.sum_ite_eq, Finset.mem_univ, ite_true, Finset.mul_sum]
  have hL := lo.sound r _ hPair.1 p hθ
  have hU := hi.sound r _ hPair.2 p hθ
  rw [he] at hL hU
  simp only [Rat.cast_neg, Rat.cast_one, neg_one_mul, one_mul] at hL hU
  exact ⟨neg_le.mp hL,hU⟩
/-- Excluded cofactor intervals inferred from the selected sum and its complementary sum. -/
def intervals (b : CubeRootLowMarkRange d) (r : CubeRoot31MarkRow) : List (ℚ × ℚ) :=
  let l := -b.lowerDual.bound r - 1/10^16
  let u := b.upperDual.bound r + 1/10^16
  [(31/100-l, 69/200-u), (1-l-69/200, 1-u-31/100)]

end CubeRootLowMarkRange

namespace CubeRootLowMarkCertificate

variable {d : ℕ} (s : CubeRootLowMarkCertificate d)
/-- Certified lower bound on the sum of all marked coordinates. -/
def sumLower : ℚ := -s.lowerDual.bound s.geometry.row
/-- Certified upper bound on the sum of all marked coordinates. -/ def sumUpper : ℚ := s.upperDual.bound s.geometry.row
/-- Excluded intervals used when checking the fine cofactor grid. -/
def cuts (g : CubeRootFineMarkGrid d) : List (ℚ × ℚ) :=
  (31/100,69/200) :: ((7/25600)*g.table.right-69/200,(7/25600)*g.table.left-31/100) ::
    g.ranges.flatMap (fun b => b.intervals s.geometry.row)
/-- Checks the marked-subset duals, grid endpoints and exclusion of uncovered grid cells. -/
def fineValid (g : CubeRootFineMarkGrid d) : Bool :=
  g.ranges.all (fun b => CubeRootLowMarkRange.check s.geometry.label s.geometry.row
    (b.subset _) b.lowerDual b.upperDual) &&
  decide ((7/25600 : ℚ)*g.table.left ≤ max (69/200) (1-s.sumUpper-1/10^16) ∧
    1-s.sumLower+1/10^16 < (7/25600 : ℚ)*g.table.right) &&
  g.table.coversCuts (s.cuts g) && g.table.check (128*10^10)
/-- Cofactor density cap chosen from the refined grid or the enclosing interval, including slack. -/
def cofactorCap : ℚ :=
  (match s.refinement with
  | some g => (g.table.cap : ℚ)/350000000
  | none => CubeRootIntervalCofactorCap (1-s.sumUpper-1/10^16) (1-s.sumLower+1/10^16)) + 1/10^25
/-- Checks the projected geometry, marked-sum bounds, cardinality, optional refinement and budget for the row. -/
def valid : Bool :=
  s.geometry.valid &&
  CubeRootLowMarkRange.check s.geometry.label s.geometry.row univ s.lowerDual s.upperDual &&
  decide (3 ≤ (s.geometry.row.marks (d+1)).card) &&
  (s.refinement.map s.fineValid).getD true &&
  decide (|(s.geometry.row.coefficient : ℚ)| * s.cofactorCap * (s.geometry.massCap + 1/10^28) ≤
    (s.geometry.row.compensationUnits : ℚ)/10^12)

end CubeRootLowMarkCertificate
end LeanGoldbach
