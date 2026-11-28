/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLowMarkCertificate
import LeanGoldbach.CubeRootMarkedBoxDensity

/-! The same smoothly selected marks pay for the projected polytope mass and
the refined, marked-subset cofactor exclusions. -/

noncomputable section
open Finset MeasureTheory
namespace LeanGoldbach
/-- Open strip where the sum over the indicated coordinates is inside the widened certificate interval. -/
private def sumNeighborhood {m : ℕ} (J : Finset (Fin m)) (l u : ℚ) : Set (Fin m → ℝ) :=
  {a | roughBlockScale a J ∈ Set.Ioo ((l:ℝ)-1/(2*10^16)) ((u:ℝ)+1/(2*10^16))}
/-- The widened strip for a coordinate sum is open. -/
private theorem sumNeighborhood_open {m : ℕ} (J : Finset (Fin m)) (l u : ℚ) : IsOpen (sumNeighborhood J l u) :=
  isOpen_Ioo.preimage (continuous_finsetSum _ fun i _ => continuous_apply i)
/-- A coordinate sum in the certified closed interval lies inside the widened strip. -/
private theorem mem_sumNeighborhood {m : ℕ} {a : Fin m → ℝ} {J : Finset (Fin m)} {l u : ℚ}
    (h : roughBlockScale a J ∈ Set.Icc (l:ℝ) (u:ℝ)) : a ∈ sumNeighborhood J l u :=
  ⟨by linarith only [h.1], by linarith only [h.2]⟩
/-- Controls the normalized coordinate sum in the slightly enlarged closed interval. -/
private theorem normalized_sum_mem {m : ℕ} {a : Fin m → ℝ} (J : Finset (Fin m)) {l u : ℚ}
    {s g : ℝ} (hDil : |s-1| ≤ g/8) (hGap : g ≤ 1/10^30) (hPos : ∀ i, 0 ≤ a i)
    (hSum : ∑ i, a i ≤ 1) (h : s • a ∈ sumNeighborhood J l u) :
    roughBlockScale a J ∈ Set.Icc ((l : ℝ)-1/10^16) ((u : ℝ)+1/10^16) := by
  have h₀ : 0 ≤ roughBlockScale a J := sum_nonneg fun i _ => hPos i
  have h₁ : roughBlockScale a J ≤ 1 :=
    (sum_le_sum_of_subset_of_nonneg (subset_univ J) (fun i _ _ => hPos i)).trans hSum
  have hErr : |(s-1)*roughBlockScale a J| ≤ g/8 := by
    rw [abs_mul, abs_of_nonneg h₀]
    exact (mul_le_of_le_one_right (abs_nonneg _) h₁).trans hDil
  obtain ⟨he₀,he₁⟩ := abs_le.mp hErr
  rw [sub_mul, one_mul] at he₀ he₁
  obtain ⟨hL,hU⟩ := h
  have hm : roughBlockScale (s • a) J = s*roughBlockScale a J := by
    simp [roughBlockScale, Pi.smul_apply, mul_sum]
  rw [hm] at hL hU
  exact ⟨by linarith only [he₁,hL,hGap], by linarith only [he₀,hU,hGap]⟩

namespace CubeRootLowMarkCertificate

variable {d : ℕ} (s : CubeRootLowMarkCertificate d)
variable (p : CubeRootParameters .saving31Over200)
/-- Intersection of the total-sum strip and all marked-subset strips of the refined grid. -/
private def subsetNeighborhood (g : CubeRootFineMarkGrid d) :
    Set (Fin (s.geometry.row.marks (d+1)).card → ℝ) :=
  sumNeighborhood univ s.sumLower s.sumUpper ∩
  ⋂ i : Fin g.ranges.length, let b := g.ranges.get i
    sumNeighborhood (b.subset _) (-b.lowerDual.bound s.geometry.row) (b.upperDual.bound s.geometry.row)
/-- The simultaneous neighborhood of the certified marked sums is open. -/
private theorem subsetNeighborhood_open (g : CubeRootFineMarkGrid d) : IsOpen (s.subsetNeighborhood g) :=
  (sumNeighborhood_open _ _ _).inter (isOpen_iInter_of_finite (fun _ => sumNeighborhood_open _ _ _))
/-- The marked projection obeys the dual range bounds for each checked coordinate subset. -/
private theorem projection_range (hGeo : s.geometry.valid = true) (J : Finset (Fin (s.geometry.row.marks (d+1)).card))
    (lo hi : CubeRootCellDual d) (hc : CubeRootLowMarkRange.check s.geometry.label s.geometry.row J lo hi = true)
    {a : Fin (s.geometry.row.marks (d+1)).card → ℝ}
    (ha : a ∈ cubeRootMarkProjection (s.geometry.row.marks (d+1)) '' s.geometry.row.cell d p 0) :
    roughBlockScale a J ∈ Set.Icc (-(lo.bound s.geometry.row : ℝ)) (hi.bound s.geometry.row : ℝ) := by
  obtain ⟨θ,hθ,rfl⟩ := ha
  simp only [CubeRootProjectedHullCertificate.valid, Bool.and_eq_true, decide_eq_true_eq] at hGeo
  have hLabel := Finset.orderEmbOfFin_unique rfl hGeo.1.1.1.1.1 (show StrictMono s.geometry.label from hGeo.1.1.1.1.2)
  have h := CubeRootLowMarkRange.mem_of_check s.geometry.label J lo hi hc p hθ
  rw [hLabel] at h
  exact h
/-- The refined grid bounds the cofactor density at the residual sum throughout the stated neighborhood. -/
private theorem refined_cofactor_le (g : CubeRootFineMarkGrid d) (hFine : s.fineValid g = true)
    {a : Fin (s.geometry.row.marks (d+1)).card → ℝ} {scale : ℝ}
    (hPos : ∀ i, 0 ≤ a i) (hDil : |scale-1| ≤ p.gap/8) (hGap : p.gap ≤ 1/10^30)
    (hSupp : scale • a ∈ s.subsetNeighborhood g) (n : ℕ) :
    cubeRootCofactorDensity (cubeRootProjectedCofactorSet p a) n (1-∑ i, a i) ≤
      (g.table.cap : ℝ)/350000000 + 1/10^25 := by
  simp only [fineValid, Bool.and_eq_true, decide_eq_true_eq] at hFine
  obtain ⟨⟨⟨_, hRange⟩, hGrid⟩, hTable⟩ := hFine
  let v := 1-∑ i, a i
  have hUpper : p.upper = 69/200 := by norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
  have hLower : p.lower = 31/100 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  by_cases hLong : p.upper < v
  swap
  · have he : cubeRootProjectedCofactorSet p a = ∅ := ite_eq_right hLong
    rw [he]
    unfold cubeRootCofactorDensity cubeRootCofactorPowerDensity cubeRootCofactorHarmonic
    simp
    positivity
  have hWhole : ∑ i, a i ≤ 1 := by dsimp [v] at hLong; linarith only [hLong,hUpper]
  have hNorm := normalized_sum_mem univ hDil hGap hPos hWhole hSupp.1
  change (s.sumLower : ℝ)-_ ≤ ∑ i, a i ∧ ∑ i, a i ≤ (s.sumUpper : ℝ)+_ at hNorm
  obtain ⟨hLow,hHigh⟩ := hRange
  have hLo := (Rat.cast_le (K := ℝ)).mpr hLow
  have hHi := (Rat.cast_lt (K := ℝ)).mpr hHigh
  push_cast at hLo hHi
  have hVR : (7/25600:ℝ)*g.table.left ≤ v ∧ v < (7/25600:ℝ)*g.table.right := by
    refine ⟨hLo.trans (max_le (hUpper ▸ hLong.le) ?_), ?_⟩ <;> dsimp [v] <;> linarith only [hNorm.1,hNorm.2,hHi]
  have hAll (b : CubeRootLowMarkRange d) (hb : b ∈ g.ranges) :
      roughBlockScale a (b.subset _) ∈ Set.Icc (-(b.lowerDual.bound s.geometry.row : ℝ)-1/10^16)
        ((b.upperDual.bound s.geometry.row : ℝ)+1/10^16) := by
    obtain ⟨i,rfl⟩ := List.mem_iff_get.mp hb
    have hh := normalized_sum_mem _ hDil hGap hPos hWhole (Set.mem_iInter.mp hSupp.2 i)
    simpa only [Rat.cast_neg] using hh
  let w := p.compensationRoughExponent - p.gap/8
  have hw : w = 7/200 - 3*p.gap/8 := by
    have hWidth : p.width = 7/200 := by norm_num [CubeRootParameters.width,hLower,hUpper]
    dsimp [w, CubeRootParameters.compensationRoughExponent]
    rw [hWidth]
    ring
  have hSet {z : ℝ} (hz : z ∈ cubeRootProjectedCofactorSet p a) :
      z ∈ Set.Icc w v \ (Set.Icc p.lower p.upper ∪ Set.Icc (v-p.upper) (v-p.lower) ∪
        ⋃ J : Finset _, Set.Icc (p.lower-roughBlockScale a J) (p.upper-roughBlockScale a J) ∪
          Set.Icc (1-roughBlockScale a J-p.upper) (1-roughBlockScale a J-p.lower)) := by
    rw [cubeRootProjectedCofactorSet, if_pos hLong] at hz
    exact hz
  have h := g.table.density_le_of_cuts (s.cuts g) hTable hGrid (measurableSet_cubeRootProjectedCofactorSet p a)
    (by rw [hw]; constructor <;> linarith only [p.gap_lt, p.gap_pos] : w ∈ Set.Icc (7/400) (7/200))
    (cubeRootProjectedCofactorSet_subset_floor p a) (by linarith only [hLong,hUpper] : 7/200 ≤ v) hVR
    (fun z hz => (hSet hz).1.2) (fun z hz q hq => by
      have hNo := (hSet hz).2
      simp only [Set.mem_union, not_or, Set.mem_iUnion, not_exists] at hNo
      simp only [cuts, List.mem_cons, List.mem_flatMap] at hq
      rcases hq with rfl | rfl | ⟨b,hb,hq⟩
      · simpa only [hLower,hUpper,Rat.cast_div,Rat.cast_ofNat] using hNo.1.1
      · intro hBad
        apply hNo.1.2
        change v-p.upper ≤ z ∧ z ≤ v-p.lower
        rw [hUpper,hLower]
        obtain ⟨hL,hU⟩ := hBad
        push_cast at hL hU
        constructor <;> linarith only [hVR.1,hVR.2,hL,hU]
      · have hB := hAll b hb
        have hBad := hNo.2 (b.subset _)
        rw [hLower,hUpper] at hBad
        simp only [CubeRootLowMarkRange.intervals, List.mem_cons, List.not_mem_nil, or_false] at hq
        rcases hq with rfl | rfl
        · intro hh
          apply hBad.1
          obtain ⟨hL,hU⟩ := hh
          push_cast at hL hU
          constructor <;> linarith only [hB.1,hB.2,hL,hU]
        · intro hh
          apply hBad.2
          obtain ⟨hL,hU⟩ := hh
          push_cast at hL hU
          constructor <;> linarith only [hB.1,hB.2,hL,hU]) n
  rw [hw,sub_sub_cancel] at h
  exact h.trans (add_le_add le_rfl (by linarith only [hGap]))
/-- Constructs a paid marked neighborhood from the checked low-arity hull and cofactor bounds. -/
theorem exists_paidNeighborhood (h : s.valid = true) (hd : d+1 < 29)
    (hr : s.geometry.row ∈ cubeRoot31MarkRows (d+1)) (hCells : CubeRoot31ClosedCellsCover p)
    (hGap : p.gap ≤ 1/10^30)
    (hBuckets : ∀ j ∈ Icc 157 422, cubeRoot31CofactorBucketUnits j ≤ cubeRootBasicCofactorCapUnits j) :
    Nonempty (CubeRoot31PaidNeighborhood p d s.geometry.row) := by
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨hGeo,hSum⟩,hCard⟩,hFine⟩,hRational⟩ := h
  have hPrice := (Rat.cast_le (K := ℝ)).mpr hRational
  push_cast at hPrice
  have hMass := s.geometry.projection_harmonic_le hGeo p
  have hClosed a (ha : a ∈ cubeRootMarkProjection (s.geometry.row.marks (d+1)) '' s.geometry.row.cell d p 0) :
      roughBlockScale a univ ∈ Set.Icc (s.sumLower : ℝ) (s.sumUpper : ℝ) := by
    simpa only [sumLower, sumUpper, Rat.cast_neg] using s.projection_range p hGeo univ _ _ hSum ha
  cases he : s.refinement with
  | none =>
    simp only [cofactorCap,he,Rat.cast_add,Rat.cast_div,Rat.cast_one,Rat.cast_pow,Rat.cast_ofNat] at hPrice
    exact cubeRoot31_exists_paidNeighborhood_of_interval s.geometry.row p hd hr hCells hGap hCard
      s.sumLower s.sumUpper hMass hClosed hPrice hBuckets
  | some g =>
    have hCheck : s.fineValid g = true := by simpa only [he, Option.map_some, Option.getD_some] using hFine
    simp only [cofactorCap,he,Rat.cast_add,Rat.cast_div,Rat.cast_natCast,Rat.cast_one,Rat.cast_pow,Rat.cast_ofNat] at hPrice
    refine cubeRoot31_exists_paidNeighborhood_of_open_cap s.geometry.row p hd hr hCells (by omega) (by positivity)
      hMass hPrice (s.subsetNeighborhood_open g) ?_ ?_
    · intro a ha
      refine ⟨mem_sumNeighborhood (hClosed a ha), Set.mem_iInter.mpr (fun i => ?_)⟩
      let b := g.ranges.get i
      have hRanges : g.ranges.all (fun b => CubeRootLowMarkRange.check s.geometry.label s.geometry.row
          (b.subset _) b.lowerDual b.upperDual) = true := by
        simp only [fineValid, Bool.and_eq_true] at hCheck
        exact hCheck.1.1.1
      have hR := s.projection_range p hGeo (b.subset _) _ _ (List.all_eq_true.mp hRanges b (g.ranges.get_mem i)) ha
      exact mem_sumNeighborhood (by simpa only [Rat.cast_neg] using hR)
    · intro L hL hLarge hLT w A hSm hA hW hS x u hu hScale
      rw [cubeRootMarkedDensity_projected_eq_sum]
      apply cubeRootProjectedMarkedTupleDensity_sum_le_residualCap x p w hSm (by omega) _ hu hScale hA hW hL
        (fun a ha i => (by norm_num : (0:ℝ)<1/32).trans (hLarge a ha i)) hS
      intro a ha
      have hs : 0 < Real.log u / Real.log x.X := div_pos (Real.log_pos hu) (Real.log_pos (by linarith only [x.two_le]))
      apply s.refined_cofactor_le p g hCheck _ hScale hGap (hLT ha)
      intro i
      have h := (by norm_num : (0:ℝ)<1/32).trans (hLarge _ ha i)
      exact (pos_of_mul_pos_right h hs.le).le

end CubeRootLowMarkCertificate
end LeanGoldbach
