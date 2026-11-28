/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCofactorCertificate
import LeanGoldbach.CubeRootQuarticCompensationDensity

/-! Check that the integer prefixes cover the required quartic cofactor cells. -/

namespace LeanGoldbach

open Finset
/-- Radial grid label paired with its list of angular cofactor certificates. -/
abbrev CubeRootQuarticFineRow := Fin 48 × List CubeRootCofactorPrefixCertificate
/-- Retrieves the cofactor certificate for one angular cell of the radial row. -/
def CubeRootQuarticFineRow.cell (r : CubeRootQuarticFineRow) (j : Fin 24) :
    CubeRootCofactorPrefixCertificate :=
  (r.2[j.val]?).getD ⟨[], 0, 0, 0, 0⟩
/-- Checks all 24 angular certificates against their exact bands, radial coverage and prefix caps. -/
def CubeRootQuarticFineRow.check (r : CubeRootQuarticFineRow) : Bool :=
  (List.finRange 24).all fun j =>
    let c := r.cell j
    decide (c.bands.toFinset = cubeRootQuarticFineBands r.1 j) &&
      decide (cubeRootQuarticFineSpan r.1 ⊆ Finset.Ico c.left c.right) &&
        c.check (64*10^10)
/-- A passing radial row bounds each angular cofactor cap by the scaled integer in its certificate. -/
theorem CubeRootQuarticFineRow.cap_le (r : CubeRootQuarticFineRow) (h : r.check = true) (j : Fin 24) :
    cubeRootQuarticCofactorCap r.1 j ≤ ((r.cell j).cap : ℝ) / 350000000 := by
  let c := r.cell j
  have hCell := List.all_eq_true.mp h j (by simp)
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hCell
  obtain ⟨⟨hBands, hSpan⟩, hRows⟩ := hCell
  refine (min_le_right _ _).trans ?_
  rw [cubeRootQuarticFineCofactorCap_eq_grid, ← hBands]
  refine div_le_div_of_nonneg_right ?_ (by norm_num)
  exact_mod_cast Finset.sup_le (fun i hi => by
    obtain ⟨hl,hr⟩ := Finset.mem_Ico.mp (hSpan hi)
    exact c.value_le_of_check hRows hl hr)
/-- Checks the bands, span and prefix calculation of one basic quartic cofactor bucket. -/
def cubeRootQuarticBasicCertificateCheck (k : ℕ) (c : CubeRootCofactorPrefixCertificate) : Bool :=
  decide (c.bands.toFinset = cubeRoot31CofactorBands k) && decide (c.left ≤ 8*k) &&
    decide (8*k+8 ≤ c.right) && c.check (128*10^10)
/-- The validated basic certificate bounds its bucket's integer cofactor budget. -/
theorem cubeRootQuartic_basic_le_of_certificate (k : ℕ) (c : CubeRootCofactorPrefixCertificate)
    (h : cubeRootQuarticBasicCertificateCheck k c = true) :
    cubeRoot31CofactorBucketUnits k ≤ c.cap := by
  simp only [cubeRootQuarticBasicCertificateCheck, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hBands, hLeft⟩, hRight⟩, hRows⟩ := h
  unfold cubeRoot31CofactorBucketUnits
  rw [← hBands]
  apply Finset.sup_le
  intro i hi
  have hi' := Finset.mem_range.mp hi
  exact c.value_le_of_check hRows (by omega) (by omega)

end LeanGoldbach
