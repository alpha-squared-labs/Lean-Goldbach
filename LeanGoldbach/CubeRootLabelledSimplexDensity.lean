/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSevenSimplexCosts
import LeanGoldbach.CubeRootEightSimplexCosts
import LeanGoldbach.CubeRootNineSimplexCosts
import LeanGoldbach.CubeRootLabelledMultipliers

/-! Direct density bounds from the certified labelled seven- to nine-atom simplices. -/

namespace LeanGoldbach.CubeRoot31MarkRow
/-- Selects verified direct simplices for arities seven through nine, using the empty list outside that range. -/
private def checkedDirectSimplices (d : ℕ) :
    {L : List (CubeRootTableSimplex d) //
      L.all CubeRootTableSimplex.valid = true ∧ ((6 ≤ d ∧ d ≤ 8) ∨ L = [])} :=
  match d with
  | 6 => ⟨cubeRootSevenDirectSimplices, cubeRootSevenDirectSimplices_valid, Or.inl (by decide)⟩
  | 7 => ⟨cubeRootEightDirectSimplices, cubeRootEightDirectSimplices_valid, Or.inl (by decide)⟩
  | 8 => ⟨cubeRootNineDirectSimplices, cubeRootNineDirectSimplices_valid, Or.inl (by decide)⟩
  | _ => ⟨[], rfl, Or.inr rfl⟩

/-- The certificate list contains the same row, including its direct budget. -/
def simplexPays (r : CubeRoot31MarkRow) (d : ℕ) : Bool :=
  (checkedDirectSimplices d).val.any (fun s => decide (s.row = r))
/-- Payment by a verified table simplex bounds the actual window density by the row's direct units. -/
theorem windowDensity_le_units_of_simplexPays (r : CubeRoot31MarkRow) (d : ℕ)
    (hr : r ∈ cubeRoot31MarkRows (d+1)) (hPays : r.simplexPays d = true)
    (x : Scale) (p : CubeRootParameters .saving31Over200) (part : RoughLogPart)
    {η : ℝ} (hη : 0 < η) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (r.directWindow d p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  obtain ⟨s, hs, hEq⟩ := List.any_eq_true.mp hPays
  have hRow : s.row = r := of_decide_eq_true hEq
  have hValid := List.all_eq_true.mp (checkedDirectSimplices d).property.1 s hs
  have hArity : 6 ≤ d ∧ d ≤ 8 := (checkedDirectSimplices d).property.2.resolve_right fun h => by
    rw [h] at hs
    exact List.not_mem_nil hs
  have hsRow : s.row ∈ cubeRoot31MarkRows (d+1) := by simpa only [hRow] using hr
  have hMult := s.row.labelled_multiplier (by omega) (by omega) hsRow
  have hd : d+1 ≤ groupedMaxAtoms := by unfold groupedMaxAtoms; omega
  simpa only [hRow] using s.windowDensity_le_units hd hValid hMult x p part hη hu hScale

end LeanGoldbach.CubeRoot31MarkRow
