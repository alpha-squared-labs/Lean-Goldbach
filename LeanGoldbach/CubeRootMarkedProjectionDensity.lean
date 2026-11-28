/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkedProjectionVertexCheck
import LeanGoldbach.CubeRootMarkedBoxDensity

/-! Smooth compensation for rows with a recursive marked-projection bound. -/

open Finset

namespace LeanGoldbach.CubeRootMarkedProjectionCertificate
/-- Constructs a paid marking neighborhood from the checked projection mass, sum bounds and budget. -/
theorem exists_paidNeighborhood {d : ℕ} (s : CubeRootMarkedProjectionCertificate d)
    (h : s.valid = true) {simplices : List (CubeRootTableSimplex d)}
    {polytopes : List (CubeRootPolytopeSimplexCertificate d)}
    (hS : simplices.all CubeRootTableSimplex.valid = true) (hP : polytopes.all CubeRootPolytopeSimplexCertificate.valid = true)
    (hProducts : s.productsValid simplices polytopes = true)
    (p : CubeRootParameters .saving31Over200) (hd : d+1 < 29)
    (hr : s.row ∈ cubeRoot31MarkRows (d+1)) (hCells : CubeRoot31ClosedCellsCover p) (hGap : p.gap ≤ 1/10^30)
    (hBuckets : ∀ j ∈ Icc 157 422, cubeRoot31CofactorBucketUnits j ≤ cubeRootBasicCofactorCapUnits j) :
    Nonempty (CubeRoot31PaidNeighborhood p d s.row) := by
  obtain ⟨hCard, hBudget⟩ := s.budget_of_check h
  exact cubeRoot31_exists_paidNeighborhood_of_interval s.row p hd hr hCells hGap hCard s.sumLower s.sumUpper
    (s.projection_harmonic_le_of_vertices h p hS hP hProducts) (fun _ ha => s.projection_sum_mem h p ha)
    hBudget hBuckets
/-- Finds a paid marking neighborhood using the corresponding verified projection certificate in the table. -/
theorem exists_paidNeighborhood_of_table {d : ℕ} {r : CubeRoot31MarkRow}
    (p : CubeRootParameters .saving31Over200) (hd : d+1 < 29)
    (hr : r ∈ cubeRoot31MarkRows (d+1)) (hCells : CubeRoot31ClosedCellsCover p) (hGap : p.gap ≤ 1/10^30)
    (hBuckets : ∀ j ∈ Icc 157 422, cubeRoot31CofactorBucketUnits j ≤ cubeRootBasicCofactorCapUnits j)
    (certificates : List (CubeRootMarkedProjectionCertificate d))
    (hRows : certificates.map (·.row) = cubeRoot31MarkRows (d+1))
    (hLinear : certificates.all CubeRootMarkedProjectionCertificate.valid = true)
    {simplices : List (CubeRootTableSimplex d)} {polytopes : List (CubeRootPolytopeSimplexCertificate d)}
    (hSimplex : simplices.all CubeRootTableSimplex.valid = true)
    (hPolytope : polytopes.all CubeRootPolytopeSimplexCertificate.valid = true)
    (hProducts : certificates.all (fun s => s.productsValid simplices polytopes) = true) :
    Nonempty (CubeRoot31PaidNeighborhood p d r) := by
  have hMem : r ∈ certificates.map (·.row) := hRows.symm ▸ hr
  obtain ⟨s, hs, rfl⟩ := List.mem_map.mp hMem
  exact s.exists_paidNeighborhood (List.all_eq_true.mp hLinear s hs) hSimplex hPolytope
    (List.all_eq_true.mp hProducts s hs) p hd hr hCells hGap hBuckets

end LeanGoldbach.CubeRootMarkedProjectionCertificate
