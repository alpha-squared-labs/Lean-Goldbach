/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootProjectionSpread
import LeanGoldbach.CubeRootRowSpreadCertificates
import LeanGoldbach.CubeRootRowBoxCertificates
import LeanGoldbach.CubeRootLastRowDensity
import LeanGoldbach.CubeRootClosedRowComparison

/-! The actual compensation costs of the rows with 19 to 25 atoms. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach
/-- Consecutive set of coordinate labels from b inclusive to e exclusive. -/
private def labelInterval (k b e : ℕ) : Finset (Fin k) :=
  univ.filter (fun i => b ≤ i.val ∧ i.val < e)
/-- The specified nonempty interval of labels contains a valid coordinate. -/
private theorem labelInterval_nonempty {k b e : ℕ} (hb : b < e) (he : e ≤ k) :
    (labelInterval k b e).Nonempty :=
  ⟨⟨b, hb.trans_le he⟩, by simp [labelInterval, hb]⟩
/-- Computes the scale of a consecutive block as an interval sum of its coordinate values. -/
private theorem roughBlockScale_labelInterval {k b e : ℕ} (he : e ≤ k) (θ : Fin k → ℝ) :
    roughBlockScale θ (labelInterval k b e) =
      ∑ i ∈ Ico b e, if h : i < k then θ ⟨i,h⟩ else 0 := by
  have hMap : (labelInterval k b e).map Fin.valEmbedding = Ico b e := by
    ext i
    constructor
    · intro hi
      obtain ⟨j, hj, rfl⟩ := mem_map.mp hi
      exact mem_Ico.mpr (mem_filter.mp hj).2
    · intro hi
      have h := mem_Ico.mp hi
      exact mem_map.mpr ⟨⟨i, h.2.trans_le he⟩, mem_filter.mpr ⟨mem_univ _, h⟩, rfl⟩
  rw [← hMap, sum_map]
  refine sum_congr rfl (fun i _ => ?_)
  change θ i = if h : i.val < k then θ ⟨i,h⟩ else 0
  rw [dite_eq_left i.isLt]
/-- Size of the row's initial coordinate group, using zero for an empty group list. -/
private def firstGroup (r : CubeRoot31MarkRow) : ℕ := r.groupSizes.headD 0
/-- Length of the long prefix used to constrain marked-coordinate spread in high arities. -/ private def longPrefixSize (r : CubeRoot31MarkRow) : ℕ := if r.groupSizes = [23] then 8 else 9
/-- Starting label for the high-row marking interval selected by the row's bitmask. -/ private def firstMark (r : CubeRoot31MarkRow) : ℕ := if r.markBits = 262142 then 1 else 2
/-- Number of marked coordinates after the first marked label. -/ private def markTailCount (r : CubeRoot31MarkRow) : ℕ := r.markBits.bitIndices.length - 1
/-- Row-dependent spread bound used for the high-arity projection. -/ private def geometricSpread (r : CubeRoot31MarkRow) : ℚ := if r.groupSizes = [23] then 13/4600 else 3/800
/-- Selects the certified mark spread according to the row arity and group shape. -/ private def markSpread (k : ℕ) (r : CubeRoot31MarkRow) : ℚ := if k ≤ 22 then 1/300 else geometricSpread r
/-- Uniform upper bound for the absolute partition multiplier at each high arity. -/ private def multiplierCap : ℕ → ℕ
  | 19 => 4*10^8
  | 20 => 3*10^9
  | 21 => 6*10^9
  | 22 => 2*10^10
  | 23 => 10^11
  | _ => 10^12
/-- Harmonic projection budget obtained by integrating over the allowed spread of the marked tail. -/
private def spreadHarmonicCap (k : ℕ) (r : CubeRoot31MarkRow) : ℚ :=
  (31/100 - 7/200) * ((7/200 : ℚ)⁻¹ * ((markSpread k r / (7/200))^(markTailCount r) / (markTailCount r).factorial))
/-- Selects the box or spread harmonic estimate for the given high-arity row. -/
private def harmonicCap (k : ℕ) (r : CubeRoot31MarkRow) : ℚ :=
  if k ≤ 20 then r.boxHarmonicCap (k-1) else spreadHarmonicCap k r
/-- Numerical budget controlling multiplicity, marked projection mass and smoothing slack for one compensation unit. -/
private def highRowBudget (k : ℕ) (r : CubeRoot31MarkRow) : Prop :=
  (r.marks k).card = markTailCount r + 1 ∧ r.compensationUnits = 1 ∧
    |r.coefficient| ≤ (multiplierCap k : ℤ) ∧
    ((multiplierCap k : ℚ)*40) * (harmonicCap k r + 1/10^28) ≤ 1/10^12
/-- Decides whether the marked count, coefficient and harmonic charge meet the high-arity row budget. -/
private instance (k : ℕ) (r : CubeRoot31MarkRow) : Decidable (highRowBudget k r) := by
  unfold highRowBudget
  infer_instance

set_option maxRecDepth 8192 in
/-- Verifies the high-row numerical budgets for the stored rows of arities nineteen through twenty-five. -/ private theorem highRows_budget :
    ∀ j : Fin 7, (cubeRoot31MarkRows (19+j.val)).all
      (fun r => decide (highRowBudget (19+j.val) r)) = true := by decide +kernel
/-- Obtains the checked compensation budget for a given high-arity table row. -/
private theorem highRow_budget {k : ℕ} (hk : k ∈ Icc 19 25)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows k) : highRowBudget k r := by
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hk
  let j : Fin 7 := ⟨k-19, by omega⟩
  have hj : 19+j.val = k := by dsimp [j]; omega
  have hTest := highRows_budget j
  rw [hj] at hTest
  exact of_decide_eq_true (List.all_eq_true.mp hTest r hr)
/-- Collects the combinatorial prefix, interval and group conditions used to prove the geometric spread. -/
private def highRowChecks (k : ℕ) (r : CubeRoot31MarkRow) : Prop :=
  let g := firstGroup r
  let q := longPrefixSize r
  let b := firstMark r
  let e := b + markTailCount r
  g ≤ k ∧ 1 < q ∧ b < q ∧ q ≤ e ∧ e < g ∧ g ≤ (b+1)*(g-q) ∧ g ≤ q*(g-e) ∧
    r.shortBlock (labelInterval k 0 q) = false ∧
    r.shortBlock (labelInterval k (g-(q-1)) g) = true ∧
    ∀ i : Fin k, i ∈ r.marks k → b ≤ i.val ∧ i.val ≤ e
/-- Decides the prefix and suffix conditions and the bounds on marked labels in the first group. -/
private instance (k : ℕ) (r : CubeRoot31MarkRow) : Decidable (highRowChecks k r) := by
  unfold highRowChecks
  infer_instance

set_option maxRecDepth 8192 in
/-- Checks the geometric prefix conditions throughout the row tables at arities twenty-three through twenty-five. -/ private theorem highRows_checks :
    ∀ j : Fin 3, (cubeRoot31MarkRows (23+j.val)).all
      (fun r => decide (highRowChecks (23+j.val) r)) = true := by decide +kernel
/-- Recovers the checked prefix conditions for an individual row in that arity range. -/
private theorem highRow_checks {k : ℕ} (hk : k ∈ Icc 23 25)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows k) : highRowChecks k r := by
  obtain ⟨hLo,hHi⟩ := mem_Icc.mp hk
  let j : Fin 3 := ⟨k-23, by omega⟩
  have hj : 23+j.val = k := by dsimp [j]; omega
  have hTest := highRows_checks j
  rw [hj] at hTest
  exact of_decide_eq_true (List.all_eq_true.mp hTest r hr)
/-- The separation and prefix constraints bound the difference between the indicated marked coordinates. -/
private theorem highRow_spread {p : CubeRootParameters .saving31Over200} {d : ℕ}
    {r : CubeRoot31MarkRow} (h : highRowChecks (d+1) r)
    {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0)
    {i j : Fin (d+1)} (hi : i ∈ r.marks (d+1)) (hj : j ∈ r.marks (d+1)) :
    θ j - θ i ≤ (geometricSpread r : ℝ) := by
  let g := firstGroup r
  let q := longPrefixSize r
  let b := firstMark r
  let e := b + markTailCount r
  obtain ⟨hg, hq, hbq, hqe, heg, hLeft, hRight, hLong, hShort, hMarks⟩ := h
  have hqg : q < g := hqe.trans_lt heg
  have hqk := hqg.le.trans hg
  have hRegion := r.cell_subset d p 0 hθ
  let v (i : ℕ) := if h : i < d+1 then θ ⟨i,h⟩ else 0
  have hEval (i : Fin (d+1)) : v i.val = θ i := dite_eq_left i.isLt
  have hOrder (i j : ℕ) (hj : j < g) (hij : i ≤ j) : v i ≤ v j := by
    have hj' := hj.trans_le hg
    simp only [v, dite_eq_left (hij.trans_lt hj'), dite_eq_left hj']
    exact hRegion.2.1 (Fin.le_iff_val_le_val.mpr hij)
  let P := labelInterval (d+1) 0 q
  let S := labelInterval (d+1) (g-(q-1)) g
  have hP : P.Nonempty := labelInterval_nonempty (by omega) hqk
  have hS : S.Nonempty := labelInterval_nonempty (by omega) hg
  have hNot : P ∉ r.pattern (d+1) := by
    intro hp
    have hn := (mem_filter.mp hp).2
    rw [hLong] at hn
    contradiction
  have hMem : S ∈ r.pattern (d+1) :=
    mem_filter.mpr ⟨mem_cubeRootNonemptyBlocks.mpr hS, hShort⟩
  have hPrefix := hRegion.2.2.2 P (mem_cubeRootNonemptyBlocks.mpr hP)
  rw [ite_eq_right hNot, roughBlockScale_labelInterval hqk, ← range_eq_Ico] at hPrefix
  change p.upper ≤ ∑ i ∈ range q, v i at hPrefix
  have hSuffix := hRegion.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
  rw [ite_eq_left hMem, roughBlockScale_labelInterval hg] at hSuffix
  change (∑ i ∈ Ico (g-(q-1)) g, v i) ≤ p.lower at hSuffix
  have hSum : (∑ i ∈ range g, v i) ≤ 1 := by
    rw [range_eq_Ico, ← roughBlockScale_labelInterval hg θ]
    exact (sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun i _ _ =>
      (by linarith only [p.width_bounds.1] : 0 ≤ p.width).trans (hRegion.1 i).1)).trans_eq hRegion.2.2.1
  have hUpper : p.upper = 69/200 := by norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
  have hLower : p.lower = 31/100 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  have hSpread := cubeRoot_orderedSpread_le_of_prefix hbq hqe heg hLeft hRight hOrder
  have hBound : (q : ℝ)/g * (∑ j ∈ range g, v j) - ∑ j ∈ range q, v j ≤ (geometricSpread r : ℝ) := by
    by_cases hc : r.groupSizes = [23]
    · have hg' : g = 23 := by simp [g, firstGroup, hc]
      have hq' : q = 8 := by simp [q, longPrefixSize, hc]
      rw [hg', hq', show (geometricSpread r : ℝ) = 13/4600 by norm_num [geometricSpread, hc]]
      rw [hUpper, hq'] at hPrefix
      rw [hg'] at hSum
      norm_num
      linarith only [hSum, hPrefix]
    · have hq' : q = 9 := by simp [q, longPrefixSize, hc]
      have hGroup := cubeRoot_orderedSum_le_of_suffix (v := v) (r := q-1) (by omega) (by omega) hOrder hSuffix
      rw [hq', hLower] at hGroup
      norm_num at hGroup
      have hg₀ : 0 < (g : ℝ) := Nat.cast_pos.mpr (by omega)
      have hTop : (9 : ℝ) / g * (∑ j ∈ range g, v j) ≤ 279 / 800 := calc
        _ ≤ (9 : ℝ) / g * ((g : ℝ) * (31/100) / 8) :=
          mul_le_mul_of_nonneg_left hGroup (div_nonneg (by norm_num) hg₀.le)
        _ = _ := by field_simp [hg₀.ne']; ring
      rw [hq', show (geometricSpread r : ℝ) = 3/800 by norm_num [geometricSpread, hc]]
      rw [hUpper, hq'] at hPrefix
      norm_num
      linarith only [hTop, hPrefix]
  obtain ⟨hib,hie⟩ := hMarks i hi
  obtain ⟨hjb,hje⟩ := hMarks j hj
  have hMin : v b ≤ θ i := (hOrder b i.val (hie.trans_lt heg) hib).trans_eq (hEval i)
  have hMax : θ j ≤ v e := (hEval j).symm.le.trans (hOrder j.val e heg hje)
  exact (sub_le_sub hMax hMin).trans (hSpread.trans hBound)
/-- Integrating the marked coordinates with their spread constraint gives the spread harmonic cap. -/
private theorem highRow_projection_of_spread {p : CubeRootParameters .saving31Over200} {d : ℕ}
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows (d+1)) (hk : d+1 ∈ Icc 21 25) :
    (∫ a in cubeRootMarkProjection (r.marks (d+1)) '' r.cell d p 0, ∏ i, (a i)⁻¹) ≤
      (spreadHarmonicCap (d+1) r : ℝ) := by
  let I := r.marks (d+1)
  let P := cubeRootMarkProjection I '' r.cell d p 0
  have hk' : d+1 ∈ Icc 19 25 := mem_Icc.mpr ⟨(by decide : 19 ≤ 21).trans (mem_Icc.mp hk).1, (mem_Icc.mp hk).2⟩
  have hCard := (highRow_budget hk' hr).1
  have hPos : 0 < I.card := by change 0 < (r.marks (d+1)).card; omega
  have hδ : 0 ≤ (markSpread (d+1) r : ℝ) := by
    unfold markSpread geometricSpread
    split_ifs <;> norm_num
  have hRange (a : Fin I.card → ℝ) (ha : a ∈ P) (i : Fin I.card) :
      a i ∈ Set.Icc (7/200 : ℝ) (31/100) := by
    rcases ha with ⟨θ, hθ, rfl⟩
    have hCoord := (r.cell_subset d p 0 hθ).1 (I.orderEmbOfFin rfl i)
    refine ⟨p.width_bounds.1.trans hCoord.1, ?_⟩
    change θ (I.orderEmbOfFin rfl i) ≤ _
    have hLower : p.lower = 31/100 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
    exact hLower ▸ hCoord.2
  have hOrder (a : Fin I.card → ℝ) (ha : a ∈ P) : Monotone a := by
    rcases ha with ⟨θ, hθ, rfl⟩
    exact (r.cell_subset d p 0 hθ).2.1.comp (I.orderEmbOfFin rfl).monotone
  have hSpread (a : Fin I.card → ℝ) (ha : a ∈ P) (i j : Fin I.card) :
      a j - a i ≤ (markSpread (d+1) r : ℝ) := by
    rcases ha with ⟨θ, hθ, rfl⟩
    have hi := I.orderEmbOfFin_mem rfl i
    have hj := I.orderEmbOfFin_mem rfl j
    obtain ⟨hLo, hHi⟩ := mem_Icc.mp hk
    change θ (I.orderEmbOfFin rfl j) - θ (I.orderEmbOfFin rfl i) ≤ _
    by_cases hArity : d+1 ≤ 22
    · have hm : d+1 ∈ Icc 21 22 := mem_Icc.mpr ⟨hLo, hArity⟩
      have h := CubeRoot31MarkRow.spread_le_of_arity21_22 p hm hr hθ hi hj
      simpa only [markSpread, ite_eq_left hArity, Rat.cast_div, Rat.cast_one, Rat.cast_ofNat] using h
    · have hg : d+1 ∈ Icc 23 25 := mem_Icc.mpr ⟨by omega, hHi⟩
      rw [markSpread, ite_eq_right hArity]
      exact highRow_spread (highRow_checks hg hr) hθ hi hj
  have hMass := cubeRootProjection_harmonic_le_of_spread hPos (by norm_num : (0 : ℝ) < 7/200)
    (by norm_num : (7/200 : ℝ) ≤ 31/100) hδ hRange hOrder hSpread
  change (∫ a in P, ∏ i, (a i)⁻¹) ≤ _
  have hTail : I.card - 1 = markTailCount r := by
    change (r.marks (d+1)).card - 1 = markTailCount r
    omega
  rw [hTail] at hMass
  unfold spreadHarmonicCap
  push_cast
  exact hMass
/-- Bounds the marked projection's harmonic integral by the selected high-row budget. -/
private theorem highRow_projection {p : CubeRootParameters .saving31Over200} {d : ℕ}
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows (d+1)) (hk : d+1 ∈ Icc 19 25) :
    (∫ a in cubeRootMarkProjection (r.marks (d+1)) '' r.cell d p 0, ∏ i, (a i)⁻¹) ≤
      (harmonicCap (d+1) r : ℝ) := by
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hk
  by_cases hArity : d+1 ≤ 20
  · rw [harmonicCap, ite_eq_left hArity, Nat.add_sub_cancel]
    exact CubeRoot31MarkRow.projection_harmonic_le_boxes_of_arity19_20 p (mem_Icc.mpr ⟨hLo, hArity⟩) hr
  · rw [harmonicCap, ite_eq_right hArity]
    exact highRow_projection_of_spread hr (mem_Icc.mpr ⟨by omega, hHi⟩)
/-- Enlarges the compact projected cell inside positive coordinates while keeping the marked harmonic budget. -/
private theorem highRow_compactSupport (p : CubeRootParameters .saving31Over200)
    (hCells : CubeRoot31ClosedCellsCover p) {d : ℕ} {r : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows (d+1)) (hk : d+1 ∈ Icc 19 25) :
    ∃ L : Set (Fin (r.marks (d+1)).card → ℝ), IsCompact L ∧
      cubeRootMarkProjection (r.marks (d+1)) '' r.cell d p 0 ⊆ interior L ∧
      (∀ a ∈ L, ∀ i, 0 < a i) ∧ ∀ part : RoughLogPart,
        (part.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ) * 40) *
          (∫ a in L, ∏ i, (a i)⁻¹) ≤ (r.compensationUnits : ℝ) / 10^12 := by
  let I := r.marks (d+1)
  let P := cubeRootMarkProjection I '' r.cell d p 0
  have hProjection := highRow_projection (p := p) hr hk
  obtain ⟨_, hUnits, _, hBudget⟩ := highRow_budget hk hr
  by_cases hNonempty : (r.cell d p 0).Nonempty
  · obtain ⟨θ, hθ⟩ := hNonempty
    let C := cubeRootPatternMultiplier (r.pattern (d+1))
    have hCoeff : |(C : ℝ)| ≤ (multiplierCap (d+1) : ℝ) := by
      by_cases hZero : C = 0
      · simp [hZero]
      obtain ⟨s, hs, _, hMult, _⟩ := hCells d (r.pattern_valid _) (r.cell_subset d p 0 hθ) hZero
      obtain ⟨_, _, hCap, _⟩ := highRow_budget hk hs
      have hCast : |(s.coefficient : ℝ)| ≤ (multiplierCap (d+1) : ℝ) := by exact_mod_cast hCap
      change |(cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ)| ≤ _
      rw [← hMult]
      exact hCast
    have hP : IsCompact P := (r.cell_compact d p 0).image
      (continuous_pi (fun j => continuous_apply (I.orderEmbOfFin rfl j)))
    have hLower : ∀ a ∈ P, ∀ i, (1/32 : ℝ) < a i := by
      rintro _ ⟨b, hb, rfl⟩ i
      exact (by norm_num : (1/32 : ℝ) < 7/200).trans_le
        (p.width_bounds.1.trans ((r.cell_subset d p 0 hb).1 (I.orderEmbOfFin rfl i)).1)
    obtain ⟨V, hV, hPV, hPos, hCost⟩ := cubeRootProjection_harmonic_neighborhood hP
      (by norm_num : (0 : ℝ) < 1/32) hLower (by norm_num : (0 : ℝ) < 1/10^28)
    obtain ⟨L, hL, hPL, hLV⟩ := exists_compact_between hP hV hPV
    refine ⟨L, hL, hPL, fun a ha i => (by norm_num : (0 : ℝ) < 1/32).trans (hPos a (hLV ha) i), ?_⟩
    let w := L.indicator (fun _ => (1 : ℝ))
    have hMass := hCost w (measurable_const.indicator hL.measurableSet)
      (fun a => by by_cases ha : a ∈ L <;> simp [w, ha]) (fun a ha => hLV (Set.mem_of_indicator_ne_zero ha))
    have hIntegral : (∫ a, w a * ∏ i, (a i)⁻¹) = ∫ a in L, ∏ i, (a i)⁻¹ := by
      rw [← integral_indicator hL.measurableSet]
      refine integral_congr_ae (Filter.Eventually.of_forall (fun a => ?_))
      by_cases ha : a ∈ L <;> simp [w, ha]
    rw [hIntegral] at hMass
    have hMassCap := hMass.trans (add_le_add hProjection (le_refl (1/10^28 : ℝ)))
    have hBudgetReal := (Rat.cast_le (K := ℝ)).mpr hBudget
    push_cast at hBudgetReal
    intro part
    have hMult : part.multiplier (C : ℝ) ≤ (multiplierCap (d+1) : ℝ) := by
      cases part <;> simp only [RoughLogPart.multiplier, max_le_iff]
      · exact ⟨(le_abs_self _).trans hCoeff, Nat.cast_nonneg _⟩
      · exact ⟨(neg_le_abs _).trans hCoeff, Nat.cast_nonneg _⟩
    have hMassNonneg : 0 ≤ ∫ a in L, ∏ i, (a i)⁻¹ :=
      setIntegral_nonneg hL.measurableSet (fun a ha => prod_nonneg (fun i _ =>
        inv_nonneg.mpr ((by norm_num : (0 : ℝ) < 1/32).trans (hPos a (hLV ha) i)).le))
    rw [hUnits, Nat.cast_one]
    exact (mul_le_mul (mul_le_mul_of_nonneg_right hMult (by norm_num)) hMassCap
      hMassNonneg (by positivity)).trans hBudgetReal
  · refine ⟨∅, isCompact_empty, ?_, by simp, ?_⟩
    · simp [Set.not_nonempty_iff_eq_empty.mp hNonempty]
    · intro part
      rw [setIntegral_empty, mul_zero]
      positivity
/-- The projected marking weight on a high row is paid by its compensation units. -/
private theorem highRow_weight_density {p : CubeRootParameters .saving31Over200} {d : ℕ}
    {r : CubeRoot31MarkRow} (hCard : 0 < (r.marks (d+1)).card)
    {L : Set (Fin (r.marks (d+1)).card → ℝ)} (hL : IsCompact L) (hPos : ∀ a ∈ L, ∀ i, 0 < a i)
    (part : RoughLogPart) {w : (Fin (r.marks (d+1)).card → ℝ) → ℝ} (hSm : ContDiff ℝ ∞ w)
    (hRange : ∀ a, w a ∈ Set.Icc 0 1) (hSupp : ∀ a, w a ≠ 0 → a ∈ L)
    (hBudget : (part.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ) * 40) *
      (∫ a in L, ∏ i, (a i)⁻¹) ≤ (r.compensationUnits : ℝ) / 10^12)
    (x : Scale) {u : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootMarkedDensity x p (cubeRootProjectedMarkWeight
      (fun a => part.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ) * w a)) u ≤
      (x.damping u * roughProductWindow x u) * ((r.compensationUnits : ℝ) / 10^12) := by
  let A := part.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ)
  have hA : 0 ≤ A := part.multiplier_nonneg _
  have hW (a) : A * w a ∈ Set.Icc 0 A :=
    ⟨mul_nonneg hA (hRange a).1, mul_le_of_le_one_right hA (hRange a).2⟩
  have hBound := cubeRootMarkedDensity_projected_le_absoluteProjection x p (fun a => A * w a)
    (contDiff_const.mul hSm) hCard hu hScale hA hW hL hPos (fun a ha => hSupp a (right_ne_zero_of_mul ha))
  exact hBound.trans (mul_le_mul_of_nonneg_left hBudget (mul_nonneg (Real.exp_nonneg _)
    (Real.smoothTransition.nonneg _)))

/-- Choose compactly supported marks for the rows with 19 through 25 atoms. -/
def CubeRoot31PositiveNeighborhoods.withHighRows {p : CubeRootParameters .saving31Over200}
    (U : CubeRoot31PositiveNeighborhoods p) (hCells : CubeRoot31ClosedCellsCover p) :
    CubeRoot31PositiveNeighborhoods p := fun i =>
  let a := (cubeRoot31SignedRows .positive).get i
  if hk : a.1+1 ∈ Icc 19 25 then
    let h := highRow_compactSupport p hCells
      (cubeRoot31SignedRows_mem ((cubeRoot31SignedRows .positive).get_mem i)).2.1 hk
    ⟨interior h.choose, isOpen_interior, h.choose_spec.2.1, 1/10^28, by norm_num⟩
  else U i

/-- The neighborhood selected for this row pays for the same mark used in
the positive coefficient comparison. -/
theorem CubeRoot31PositiveNeighborhoods.highRows_density {p : CubeRootParameters .saving31Over200}
    (U : CubeRoot31PositiveNeighborhoods p) (hCells : CubeRoot31ClosedCellsCover p) {η : ℝ} (hη : 0 < η)
    (i : Fin (cubeRoot31SignedRows .positive).length)
    (hk : ((cubeRoot31SignedRows .positive).get i).1+1 ∈ Icc 19 25)
    (x : Scale) {u : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootMarkedDensity x p (((U.withHighRows hCells).rowMarks hη) i).mark u ≤
      (x.damping u * roughProductWindow x u) * ((((cubeRoot31SignedRows .positive).get i).2.compensationUnits : ℝ) / 10^12) := by
  let a := (cubeRoot31SignedRows .positive).get i
  have hs := (cubeRoot31SignedRows .positive).get_mem i
  have hr := (cubeRoot31SignedRows_mem hs).2.1
  let h := highRow_compactSupport p hCells hr hk
  obtain ⟨hL, _, hPos, hBudget⟩ := h.choose_spec
  have hCard : 0 < (a.2.marks (a.1+1)).card := by rw [(highRow_budget hk hr).1]; omega
  obtain ⟨w, hSm, hRange, hSupp, _, hMark⟩ :=
    (((U.withHighRows hCells) i).exists_mark hη hs).choose_spec.1
  change (((U.withHighRows hCells).rowMarks hη) i).mark = _ at hMark
  rw [hMark]
  have hSupport (b : Fin (a.2.marks (a.1+1)).card → ℝ) (hb : w b ≠ 0) : b ∈ h.choose := by
    apply interior_subset
    simpa only [CubeRoot31PositiveNeighborhoods.withHighRows, dite_eq_left hk, h] using (hSupp b hb).1
  exact highRow_weight_density hCard hL hPos .positive hSm hRange hSupport (hBudget .positive) x hu hScale

/-- For each signed row, the mark covering its raw window satisfies the full
continuous compensation bound on the same projected weight. -/
theorem cubeRoot31_highRow_exists_mark_density (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) (hCells : CubeRoot31ClosedCellsCover p) {part : RoughLogPart}
    {d : ℕ} {r : CubeRoot31MarkRow} (hs : (d,r) ∈ cubeRoot31SignedRows part) (hk : d+1 ∈ Icc 19 25) :
    ∃ M : CubeRoot31RowMark p hη part d r, ∀ (x : Scale) (u : ℝ), 1 < u →
      |Real.log u / Real.log x.X - 1| ≤ p.gap / 8 → cubeRootMarkedDensity x p M.mark u ≤
        (x.damping u * roughProductWindow x u) * ((r.compensationUnits : ℝ) / 10^12) := by
  obtain ⟨hd, hr, _⟩ := cubeRoot31SignedRows_mem hs
  have hAdm := (cubeRoot31MarkRow_admissible (k := ⟨d+1,hd⟩) hr).2.2
  have hm : r.markBits ≠ 0 := by
    intro hz
    have he : d+1 = 4 := (ite_eq_left hz ▸ hAdm).1
    have hLo := (mem_Icc.mp hk).1
    omega
  have hCard : 0 < (r.marks (d+1)).card := by rw [(highRow_budget hk hr).1]; omega
  obtain ⟨L, hL, hInside, hPos, hBudget⟩ := highRow_compactSupport p hCells hr hk
  obtain ⟨w, hSm, hRange, hSupp, _, Y, hY, hCover⟩ := eventually_cubeRoot31_selectedRow_covers hd hr hm p hη
    (by norm_num : (0 : ℝ) < 1/10^28) isOpen_interior hInside
  let A := part.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ)
  have hA : 0 ≤ A := part.multiplier_nonneg _
  have hW (a) : A * w a ∈ Set.Icc 0 A :=
    ⟨mul_nonneg hA (hRange a).1, mul_le_of_le_one_right hA (hRange a).2⟩
  let M : CubeRoot31RowMark p hη part d r :=
    ⟨cubeRootProjectedMarkWeight (fun a => A * w a), cubeRootProjectedMarkWeight_nonneg (fun a => (hW a).1),
      .projected _ hCard (contDiff_const.mul hSm) hA (fun a => (abs_of_nonneg (hW a).1).trans_le (hW a).2),
      Y, hY, fun x n hx hn hTop hSq => hCover x n hx hn hTop hSq part⟩
  exact ⟨M, fun x u hu hScale => highRow_weight_density hCard hL hPos part hSm hRange
    (fun a ha => interior_subset (hSupp a ha).1) (hBudget part) x hu hScale⟩

end LeanGoldbach
