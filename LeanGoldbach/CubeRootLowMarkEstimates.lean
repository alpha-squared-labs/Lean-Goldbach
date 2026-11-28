/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLowMarkDensity
import LeanGoldbach.CubeRootLowMarkCertificates5
import LeanGoldbach.CubeRootLowMarkCertificates6
import LeanGoldbach.CubeRootBasicCofactorCaps

/-! Paid projection neighborhoods for all five- and six-atom rows. -/

noncomputable section
open Finset
namespace LeanGoldbach
/-- Every row in the indicated low-arity range has a marked neighborhood paid by its compensation budget. -/
theorem cubeRoot31_lowRow_exists_paidNeighborhood {d : ℕ} {r : CubeRoot31MarkRow}
    (p : CubeRootParameters .saving31Over200) (hk : d+1 ∈ Icc 5 6) (hr : r ∈ cubeRoot31MarkRows (d+1))
    (hCells : CubeRoot31ClosedCellsCover p) (hGap : p.gap ≤ 1/10^30) : Nonempty (CubeRoot31PaidNeighborhood p d r) := by
  have h (L : List (CubeRootLowMarkCertificate d)) (hRows : L.map (·.geometry.row) = cubeRoot31MarkRows (d+1))
      (hAll : L.all (·.valid) = true) : Nonempty (CubeRoot31PaidNeighborhood p d r) := by
    have hIn : r ∈ L.map (·.geometry.row) := hRows.symm ▸ hr
    obtain ⟨s,hs,he⟩ := List.mem_map.mp hIn
    subst r
    exact s.exists_paidNeighborhood p (List.all_eq_true.mp hAll s hs) ((mem_Icc.mp hk).2.trans_lt (by decide))
      hr hCells hGap (fun _ hj => cubeRoot31CofactorBucketUnits_le_cap hj)
  obtain ⟨hl,hu⟩ := mem_Icc.mp hk
  have hArity : d = 4 ∨ d = 5 := by omega
  rcases hArity with rfl | rfl
  · exact h _ cubeRootLowMarkCertificates5_rows cubeRootLowMarkCertificates5_valid
  · exact h _ cubeRootLowMarkCertificates6_rows cubeRootLowMarkCertificates6_valid

end LeanGoldbach
