/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkRegions
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-! The continuous four-factor lower bound in (DLV-E54) and (DLV-E58). -/

noncomputable section

open Finset MeasureTheory
open scoped ENNReal Matrix

namespace LeanGoldbach
/-- Coordinate simplex of nonnegative vectors with sum at most r. -/
private def coordinateSimplex (n : ℕ) (r : ℝ) : Set (Fin n → ℝ) :=
  {y | (∀ i, 0 ≤ y i) ∧ ∑ i, y i ≤ r}
/-- The coordinate simplex is closed. -/
private theorem isClosed_coordinateSimplex (n : ℕ) (r : ℝ) : IsClosed (coordinateSimplex n r) := by
  have hCoord : IsClosed (⋂ i : Fin n, {y : Fin n → ℝ | 0 ≤ y i}) :=
    isClosed_iInter fun i => isClosed_le continuous_const (continuous_apply i)
  have hSum : IsClosed {y : Fin n → ℝ | ∑ i, y i ≤ r} :=
    isClosed_le (continuous_finsetSum univ (fun i _ => continuous_apply i)) continuous_const
  convert hCoord.inter hSum using 1
  ext y
  simp [coordinateSimplex]
/-- The n-dimensional coordinate simplex has volume r to the nth power divided by n factorial. -/
private theorem volume_coordinateSimplex (n : ℕ) (r : ℝ) (hr : 0 ≤ r) :
    volume (coordinateSimplex n r) = ENNReal.ofReal (r ^ n / (n.factorial : ℝ)) := by
  induction n generalizing r with
  | zero =>
      have hSet : coordinateSimplex 0 r = Set.univ := by
        ext y
        simp [coordinateSimplex, Finset.univ_eq_empty, hr]
      rw [hSet, Measure.volume_pi_eq_dirac]
      simp
  | succ n ih =>
      let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) 0
      let U := e.symm ⁻¹' coordinateSimplex (n + 1) r
      have hMeas := (isClosed_coordinateSimplex (n + 1) r).measurableSet
      have hU : MeasurableSet U := hMeas.preimage e.symm.measurable
      have he : MeasurePreserving e.symm volume volume :=
        (volume_preserving_piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) 0).symm
      have hProd : volume (coordinateSimplex (n + 1) r) =
          ((volume : Measure ℝ).prod (volume : Measure (Fin n → ℝ))) U := by
        have h := Measure.map_apply (μ := (volume : Measure (ℝ × (Fin n → ℝ)))) he.measurable hMeas
        rw [he.map_eq] at h
        exact h
      have hMem (t : ℝ) (y : Fin n → ℝ) :
          y ∈ (Prod.mk t) ⁻¹' U ↔ 0 ≤ t ∧ (∀ i, 0 ≤ y i) ∧ ∑ i, y i ≤ r - t := by
        change e.symm (t, y) ∈ coordinateSimplex (n + 1) r ↔ _
        simp only [e, MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv_apply, Fin.insertNth_zero',
          coordinateSimplex, Set.mem_ofPred_eq, Fin.forall_fin_succ, Fin.cons_zero, Fin.cons_succ,
          Fin.sum_univ_succ, and_assoc]
        rw [add_comm t, ← le_sub_iff_add_le]
      have hSection (t : ℝ) :
          volume ((Prod.mk t) ⁻¹' U) = (Set.Icc 0 r).indicator
            (fun s => ENNReal.ofReal ((r - s) ^ n / (n.factorial : ℝ))) t := by
        by_cases ht : t ∈ Set.Icc 0 r
        · rw [Set.indicator_of_mem ht]
          have hSet : (Prod.mk t) ⁻¹' U = coordinateSimplex n (r - t) := by
            ext y
            rw [hMem]
            simp [coordinateSimplex, ht.1]
          rw [hSet, ih _ (sub_nonneg.mpr ht.2)]
        · rw [Set.indicator_of_notMem ht]
          have hSet : (Prod.mk t) ⁻¹' U = ∅ := by
            ext y
            simp only [Set.mem_empty_iff_false, iff_false]
            intro hy
            obtain ⟨ht₀, hy₀, hSum⟩ := (hMem t y).mp hy
            have hNonneg : 0 ≤ ∑ i, y i := Finset.sum_nonneg (fun i _ => hy₀ i)
            exact ht ⟨ht₀, by linarith only [hSum, hNonneg]⟩
          rw [hSet, measure_empty]
      rw [hProd, Measure.prod_apply hU]
      simp_rw [hSection]
      rw [lintegral_indicator measurableSet_Icc]
      have hInt : IntegrableOn (fun t : ℝ => (r - t) ^ n / (n.factorial : ℝ)) (Set.Icc 0 r) :=
        (show Continuous (fun t : ℝ => (r - t) ^ n / (n.factorial : ℝ)) by fun_prop).integrableOn_Icc
      have hNonneg : ∀ᵐ t ∂volume.restrict (Set.Icc 0 r), 0 ≤ (r - t) ^ n / (n.factorial : ℝ) :=
        (ae_restrict_mem measurableSet_Icc).mono fun t ht =>
          div_nonneg (pow_nonneg (sub_nonneg.mpr ht.2) _) (Nat.cast_nonneg _)
      rw [← ofReal_integral_eq_lintegral_ofReal hInt hNonneg]
      congr 1
      rw [MeasureTheory.integral_div, ← setIntegral_congr_set Ioc_ae_eq_Icc, ← intervalIntegral.integral_of_le hr,
        intervalIntegral.integral_comp_sub_left (fun u : ℝ => u ^ n) r, sub_self, sub_zero, integral_pow,
        zero_pow (Nat.succ_ne_zero n), sub_zero, div_div, Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ]

/-- After subtracting a common lower bound, the first `r+1` ordered coordinates
leave room for the remaining `k-(r+1)` coordinates. -/
def cubeRootPrefixSimplex (k r : ℕ) (s : ℝ) : Set (Fin (r + 1) → ℝ) :=
  {y | 0 ≤ y 0 ∧ Monotone y ∧
    (∑ i, y i) + ((k : ℝ) - (r + 1)) * y (Fin.last r) ≤ s}
/-- Lower bidiagonal map from ordered prefix coordinates to their weighted successive gaps. -/
private def prefixGapMatrix (k r : ℕ) : Matrix (Fin (r + 1)) (Fin (r + 1)) ℝ :=
  Matrix.diagonal (fun i : Fin (r + 1) => (k : ℝ) - (i : ℕ)) -
    Matrix.of (fun (i j : Fin (r + 1)) => if (j : ℕ) + 1 = (i : ℕ) then (k : ℝ) - (i : ℕ) else 0)
/-- Evaluates each entry of the prefix gap vector as a weighted coordinate difference. -/
private theorem prefixGapMatrix_mulVec (k r : ℕ) (y : Fin (r + 1) → ℝ) (i : Fin (r + 1)) :
    (prefixGapMatrix k r *ᵥ y) i = ((k : ℝ) - (i : ℕ)) *
      (y i - if h : 0 < (i : ℕ) then y ⟨(i : ℕ) - 1, by omega⟩ else 0) := by
  rw [prefixGapMatrix, Matrix.sub_mulVec, Pi.sub_apply, Matrix.mulVec_diagonal]
  change ((k : ℝ) - (i : ℕ)) * y i - (∑ j : Fin (r + 1),
    (if (j : ℕ) + 1 = (i : ℕ) then (k : ℝ) - (i : ℕ) else 0) * y j) = _
  by_cases hi : 0 < (i : ℕ)
  · let j₀ : Fin (r + 1) := ⟨(i : ℕ) - 1, by omega⟩
    have hiff (j : Fin (r + 1)) : (j : ℕ) + 1 = (i : ℕ) ↔ j = j₀ := by
      rw [Fin.ext_iff]
      dsimp only [j₀]
      omega
    simp_rw [hiff, ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true, dite_eq_left hi]
    rw [mul_sub]
  · have hImpossible (j : Fin (r + 1)) : ¬(j : ℕ) + 1 = (i : ℕ) := by omega
    simp [hImpossible, hi]
/-- The sum of weighted gaps equals the prefix sum with the last coordinate counted for the remaining positions. -/
private theorem sum_prefixGaps (k r : ℕ) (y : ℕ → ℝ) :
    (∑ i ∈ Finset.range (r + 1), ((k : ℝ) - (i : ℝ)) *
      (y i - if i = 0 then 0 else y (i - 1))) =
      (∑ i ∈ Finset.range r, y i) + ((k : ℝ) - (r : ℝ)) * y r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Finset.sum_range_succ (n := r + 1), ih, Finset.sum_range_succ (n := r)]
    simp only [Nat.succ_ne_zero, ite_false, Nat.add_sub_cancel, Nat.cast_succ]
    ring
/-- The product of the prefix diagonal entries is the factorial ratio for the ordered coordinates. -/
private theorem prod_prefixDiagonal (k r : ℕ) (hr : r ≤ k) :
    (∏ i ∈ Finset.range r, ((k : ℝ) - (i : ℝ))) * ((k - r).factorial : ℝ) = k.factorial := by
  induction r with
  | zero => simp
  | succ r ih =>
    have hSub : k - r = k - (r + 1) + 1 := by omega
    have hCast : (k : ℝ) - (r : ℝ) = ((k - r : ℕ) : ℝ) := (Nat.cast_sub (by omega : r ≤ k)).symm
    have hProd : (k - r) * (k - (r + 1)).factorial = (k - r).factorial := calc
      _ = (k - (r + 1) + 1) * (k - (r + 1)).factorial := congrArg (· * (k - (r + 1)).factorial) hSub
      _ = (k - (r + 1) + 1).factorial := (Nat.factorial_succ _).symm
      _ = _ := congrArg Nat.factorial hSub.symm
    rw [Finset.prod_range_succ, hCast, mul_assoc, ← Nat.cast_mul, hProd]
    exact ih (by omega)

/-- The ordered prefix volume bound used for the marked harmonic projections. -/
theorem volume_cubeRootPrefixSimplex_le (k r : ℕ) (hkr : r + 1 ≤ k) {s : ℝ} (hs : 0 ≤ s) :
    volume (cubeRootPrefixSimplex k r s) ≤
      ENNReal.ofReal (s ^ (r + 1) * ((k - (r + 1)).factorial : ℝ) / ((r + 1).factorial * k.factorial)) := by
  let M := prefixGapMatrix k r
  let L := Matrix.toLin' M
  have hTriangular : M.IsLowerTriangular := by
    intro i j hij
    have hne : i ≠ j := ne_of_lt hij
    have hstep : ¬(j : ℕ) + 1 = (i : ℕ) := by
      have : (i : ℕ) < (j : ℕ) := hij
      omega
    simp [M, prefixGapMatrix, Matrix.diagonal_apply_ne _ hne, hstep]
  have hDet : M.det * ((k - (r + 1)).factorial : ℝ) = k.factorial := by
    rw [Matrix.det_of_isLowerTriangular M hTriangular]
    have hDiag (i : Fin (r + 1)) : M i i = (k : ℝ) - (i : ℕ) := by
      simp [M, prefixGapMatrix]
    simp_rw [hDiag]
    rw [Fin.prod_univ_eq_prod_range (fun i : ℕ => (k : ℝ) - (i : ℝ)) (r + 1)]
    exact prod_prefixDiagonal k (r + 1) hkr
  have hFactor : (0 : ℝ) < (k - (r + 1)).factorial := Nat.cast_pos.mpr (Nat.factorial_pos _)
  have hFactor' : (0 : ℝ) < k.factorial := Nat.cast_pos.mpr (Nat.factorial_pos _)
  have hDetPos : 0 < M.det := pos_of_mul_pos_left (hDet ▸ hFactor') hFactor.le
  have hDiv : |M.det⁻¹| = ((k - (r + 1)).factorial : ℝ) / k.factorial := by
    rw [abs_of_pos (inv_pos.mpr hDetPos), ← hDet]
    field_simp [hDetPos.ne', hFactor.ne']
  have hSub : cubeRootPrefixSimplex k r s ⊆ L ⁻¹' coordinateSimplex (r + 1) s := by
    intro y hy
    obtain ⟨hFirst, hMono, hSum⟩ := hy
    have hForm (i : Fin (r + 1)) : L y i = ((k : ℝ) - (i : ℕ)) *
        (y i - if h : 0 < (i : ℕ) then y ⟨(i : ℕ) - 1, by omega⟩ else 0) :=
      prefixGapMatrix_mulVec k r y i
    refine ⟨fun i => ?_, ?_⟩
    · rw [hForm]
      have hDiag : 0 ≤ (k : ℝ) - (i : ℕ) := sub_nonneg.mpr (Nat.cast_le.mpr (i.isLt.le.trans hkr))
      refine mul_nonneg hDiag (sub_nonneg.mpr ?_)
      split_ifs
      · apply hMono
        exact Nat.sub_le _ _
      · exact hFirst.trans (hMono (Fin.zero_le _))
    · let f (i : ℕ) : ℝ := if h : i < r + 1 then y ⟨i, h⟩ else 0
      have hf (i : Fin (r + 1)) : f i = y i := dite_eq_left i.isLt
      have hTerm (i : Fin (r + 1)) : L y i =
          ((k : ℝ) - (i : ℕ)) * (f i - if (i : ℕ) = 0 then 0 else f ((i : ℕ) - 1)) := by
        rw [hForm, hf]
        by_cases hi : 0 < (i : ℕ)
        · simp [hi, Nat.ne_of_gt hi, f]
        · simp [show (i : ℕ) = 0 by omega]
      have hSumTerm := Finset.sum_congr (Eq.refl (Finset.univ : Finset (Fin (r + 1)))) (fun i _ => hTerm i)
      have hSumPrefix : (∑ i ∈ Finset.range (r + 1), f i) = ∑ i : Fin (r + 1), y i := by
        rw [← Fin.sum_univ_eq_sum_range f (r + 1)]
        exact Finset.sum_congr rfl (fun i _ => hf i)
      have hLast : f r = y (Fin.last r) := hf (Fin.last r)
      rw [hSumTerm, Fin.sum_univ_eq_sum_range
        (fun i : ℕ => ((k : ℝ) - (i : ℝ)) * (f i - if i = 0 then 0 else f (i - 1))) (r + 1), sum_prefixGaps]
      rw [show ((k : ℝ) - (r : ℝ)) = 1 + ((k : ℝ) - (r + 1)) by ring, add_mul, one_mul, ← add_assoc,
        ← Finset.sum_range_succ (f := f) (n := r), hSumPrefix, hLast]
      exact hSum
  have hMap : Measure.map L volume = ENNReal.ofReal |M.det⁻¹| • (volume : Measure (Fin (r + 1) → ℝ)) :=
    Real.map_matrix_volume_pi_eq_smul_volume_pi hDetPos.ne'
  calc
    _ ≤ volume (L ⁻¹' coordinateSimplex (r + 1) s) := measure_mono hSub
    _ = Measure.map L volume (coordinateSimplex (r + 1) s) :=
      (Measure.map_apply L.continuous_of_finiteDimensional.measurable (isClosed_coordinateSimplex _ _).measurableSet).symm
    _ = _ := by
      rw [hMap, Measure.smul_apply, smul_eq_mul, volume_coordinateSimplex _ _ hs, hDiv,
        ← ENNReal.ofReal_mul (div_nonneg hFactor.le hFactor'.le)]
      congr 1
      field_simp [hFactor'.ne', show (0 : ℝ) ≠ (r + 1).factorial from
        (Nat.cast_pos.mpr (Nat.factorial_pos _)).ne]
/-- The ordered prefix simplex is closed. -/
private theorem isClosed_cubeRootPrefixSimplex (k r : ℕ) (s : ℝ) :
    IsClosed (cubeRootPrefixSimplex k r s) := by
  have hFirst : IsClosed {y : Fin (r + 1) → ℝ | 0 ≤ y 0} :=
    isClosed_le continuous_const (continuous_apply 0)
  have hSum : IsClosed {y : Fin (r + 1) → ℝ |
      (∑ i, y i) + ((k : ℝ) - (r + 1)) * y (Fin.last r) ≤ s} :=
    isClosed_le ((continuous_finsetSum _ (fun i _ => continuous_apply i)).add
      (continuous_const.mul (continuous_apply (Fin.last r)))) continuous_const
  exact hFirst.inter (isClosed_monotone.inter hSum)
/-- Subtracting the common lower floor places the initial coordinates of an ordered tuple in the prefix simplex. -/
private theorem cubeRootShiftedPrefix_mem {k r : ℕ} (hkr : r + 1 ≤ k) {θ : Fin k → ℝ}
    {w : ℝ} (hMin : ∀ i, w ≤ θ i) (hMono : Monotone θ) (hSum : (∑ i, θ i) = 1) :
    (fun i : Fin (r + 1) => θ (Fin.castLE hkr i) - w) ∈
      cubeRootPrefixSimplex k r (1 - k * w) := by
  classical
  let marks := (univ : Finset (Fin (r + 1))).map (Fin.castLEEmb hkr)
  let rest := (univ : Finset (Fin k)) \ marks
  let last := Fin.castLE hkr (Fin.last r)
  have hRestCard : rest.card = k - (r + 1) := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ marks)]
    simp [marks]
  have hTail : ((k : ℝ) - (r + 1)) * (θ last - w) ≤ ∑ i ∈ rest, (θ i - w) := by
    have hLast (j : Fin k) (hj : j ∈ rest) : last ≤ j := by
      apply Fin.le_iff_val_le_val.mpr
      change r ≤ (j : ℕ)
      by_contra! h
      have hj' : j ∈ marks := by
        refine Finset.mem_map.mpr ⟨⟨(j : ℕ), by omega⟩, mem_univ _, ?_⟩
        apply Fin.ext
        rfl
      exact (mem_sdiff.mp hj).2 hj'
    have hCast : ((rest.card : ℕ) : ℝ) = (k : ℝ) - (r + 1) := by
      rw [hRestCard, Nat.cast_sub hkr, Nat.cast_add, Nat.cast_one]
    rw [← hCast, ← nsmul_eq_mul, ← Finset.sum_const]
    exact Finset.sum_le_sum fun j hj => sub_le_sub_right (hMono (hLast j hj)) w
  have hAll : (∑ i ∈ marks, (θ i - w)) + ∑ i ∈ rest, (θ i - w) = 1 - k * w := by
    rw [add_comm, Finset.sum_sdiff (Finset.subset_univ marks),
      Finset.sum_sub_distrib, hSum, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  refine ⟨sub_nonneg.mpr (hMin _), fun i j hij => sub_le_sub_right (hMono hij) w, ?_⟩
  change (∑ i : Fin (r + 1), (θ (Fin.castLE hkr i) - w)) + ((k : ℝ) - (r + 1)) * (θ last - w) ≤ _
  rw [← hAll, show (∑ i ∈ marks, (θ i - w)) = ∑ i : Fin (r + 1), (θ (Fin.castLE hkr i) - w) from
    Finset.sum_map _ _ _]
  exact add_le_add le_rfl hTail

/-- The marked harmonic mass of a closed region is bounded using only its
ordered prefix and the common lower bound on every coordinate. -/
theorem cubeRootPrefixProjection_harmonic_le {c : CubeRootCase} (p : CubeRootParameters c)
    {k r : ℕ} (hkr : r + 1 ≤ k) (short : Finset (Finset (Fin k)))
    (hTotal : 0 ≤ 1 - (k : ℝ) * p.width) :
    (∫ y in (fun θ (i : Fin (r + 1)) => θ (Fin.castLE hkr i)) '' cubeRootClosedRegion p short,
      ∏ i, (y i)⁻¹) ≤
      (p.width⁻¹) ^ (r + 1) *
        ((1 - (k : ℝ) * p.width) ^ (r + 1) * ((k - (r + 1)).factorial : ℝ) /
          ((r + 1).factorial * k.factorial)) := by
  let π (θ : Fin k → ℝ) (i : Fin (r + 1)) := θ (Fin.castLE hkr i)
  let P := π '' cubeRootClosedRegion p short
  let w := p.width
  let s := 1 - (k : ℝ) * w
  let C := w⁻¹ ^ (r + 1)
  let V := s ^ (r + 1) * ((k - (r + 1)).factorial : ℝ) / ((r + 1).factorial * k.factorial)
  let shift (y : Fin (r + 1) → ℝ) := y + fun _ => -w
  have hw : 0 < w := by linarith only [p.width_bounds.1]
  have hC : 0 ≤ C := by dsimp only [C]; positivity
  have hV : 0 ≤ V := by dsimp only [V]; positivity
  have hP : MeasurableSet P :=
    ((isCompact_cubeRootClosedRegion p short).image (continuous_pi fun i => continuous_apply (Fin.castLE hkr i))).measurableSet
  have hPres : MeasurePreserving shift volume volume := measurePreserving_add_right volume (fun _ => -w)
  have hShift : P ⊆ shift ⁻¹' cubeRootPrefixSimplex k r s := by
    rintro _ ⟨θ, hθ, rfl⟩
    change shift (π θ) ∈ cubeRootPrefixSimplex k r s
    have hEq : shift (π θ) = fun i => θ (Fin.castLE hkr i) - w := by
      funext i
      simp only [shift, π, Pi.add_apply, sub_eq_add_neg]
    rw [hEq]
    exact cubeRootShiftedPrefix_mem hkr (fun i => (hθ.1 i).1) hθ.2.1 hθ.2.2.1
  have hVol : volume P ≤ ENNReal.ofReal V := calc
    _ ≤ volume (shift ⁻¹' cubeRootPrefixSimplex k r s) := measure_mono hShift
    _ = volume (cubeRootPrefixSimplex k r s) :=
      hPres.measure_preimage (isClosed_cubeRootPrefixSimplex k r s).measurableSet.nullMeasurableSet
    _ ≤ _ := volume_cubeRootPrefixSimplex_le k r hkr hTotal
  have hFinite : volume P ≠ ⊤ := ne_top_of_le_ne_top ENNReal.ofReal_ne_top hVol
  let weight (y : Fin (r + 1) → ℝ) := ∏ i, (y i)⁻¹
  have hWeight : Measurable weight := Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).inv)
  have hBound : ∀ᵐ y ∂volume.restrict P, ‖weight y‖ ≤ C := by
    refine (ae_restrict_mem hP).mono ?_
    rintro _ ⟨θ, hθ, rfl⟩
    have hPos (i : Fin (r + 1)) : 0 < π θ i := hw.trans_le (hθ.1 _).1
    rw [Real.norm_of_nonneg (Finset.prod_nonneg fun i _ => (inv_pos.mpr (hPos i)).le)]
    calc
      _ ≤ ∏ _ : Fin (r + 1), w⁻¹ :=
        Finset.prod_le_prod₀ (fun i _ => (inv_pos.mpr (hPos i)).le)
          (fun i _ => inv_anti₀ hw (hθ.1 _).1)
      _ = C := by simp [C]
  change (∫ y in P, weight y) ≤ C * V
  have hConst : IntegrableOn (fun _ : Fin (r + 1) → ℝ => C) P := integrableOn_const hFinite
  have hWeightInt : IntegrableOn weight P := hConst.mono' hWeight.aestronglyMeasurable hBound
  calc
    _ ≤ ∫ _ in P, C :=
      integral_mono_ae hWeightInt hConst (hBound.mono fun _ hy => (le_abs_self _).trans hy)
    _ = (volume P).toReal * C := by rw [setIntegral_const, smul_eq_mul, measureReal_def]
    _ ≤ V * C := mul_le_mul_of_nonneg_right
      ((ENNReal.toReal_mono ENNReal.ofReal_ne_top hVol).trans_eq (ENNReal.toReal_ofReal hV)) hC
    _ = _ := mul_comm _ _

/-- A smooth prefix plateau can be supported in a prescribed neighborhood
with arbitrarily small extra harmonic mass. -/
theorem exists_cubeRootPrefixPlateau_integral_le (p : CubeRootParameters .saving31Over200) {k : ℕ}
    (short : Finset (Finset (Fin k))) {U : Set (Fin (cubeRootPrefixMarkCount k) → ℝ)}
    (hU : IsOpen U) (hInside : ∀ θ ∈ cubeRootClosedRegion p short, cubeRootPrefixProjection θ ∈ U)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ weight : (Fin (cubeRootPrefixMarkCount k) → ℝ) → ℝ, ContDiff ℝ (WithTop.some (⊤ : ENat)) weight ∧
      (∀ a, weight a ∈ Set.Icc 0 1) ∧
      (∀ θ ∈ cubeRootClosedRegion p short, weight (cubeRootPrefixProjection θ) = 1) ∧
      (∀ a, weight a ≠ 0 → a ∈ U ∧ (∑ i, a i) < 1 - p.lower) ∧
      (∫ a, weight a * ∏ i, (a i)⁻¹) ≤
        (∫ a in cubeRootPrefixProjection '' cubeRootClosedRegion p short, ∏ i, (a i)⁻¹) + ε := by
  let d := cubeRootPrefixMarkCount k
  let P := cubeRootPrefixProjection '' cubeRootClosedRegion p short
  let a₀ := p.width / 2
  let V : Set (Fin d → ℝ) := ⋂ i : Fin d, {a | a₀ < a i}
  let H (a : Fin d → ℝ) : ℝ := ∏ i, (a i)⁻¹
  let C := a₀⁻¹ ^ d
  have ha₀ : 0 < a₀ := by dsimp only [a₀]; linarith [p.width_bounds.1]
  have hC : 0 < C := pow_pos (inv_pos.mpr ha₀) _
  have hProj : Continuous (cubeRootPrefixProjection (k := k)) := by
    unfold cubeRootPrefixProjection
    exact continuous_pi fun _ => continuous_apply _
  have hComp : IsCompact P := (isCompact_cubeRootClosedRegion p short).image hProj
  have hP := hComp.measurableSet
  have hPF : volume P ≠ ⊤ := hComp.measure_lt_top.ne
  have hV : IsOpen V :=
    isOpen_iInter_of_finite fun i => isOpen_lt continuous_const (continuous_apply i)
  have hPV : P ⊆ V := by
    rintro _ ⟨θ, hθ, rfl⟩
    refine Set.mem_iInter.mpr fun i => ?_
    have hdk : d ≤ k := by unfold d cubeRootPrefixMarkCount; omega
    have h : p.width ≤ cubeRootPrefixProjection θ i := (hθ.1 (Fin.castLE hdk i)).1
    change a₀ < cubeRootPrefixProjection θ i
    exact (show a₀ < p.width by dsimp only [a₀]; linarith only [p.width_bounds.1]).trans_le h
  obtain ⟨O, hPO, hO, hOFinite, hExtra⟩ :=
    hP.exists_isOpen_sdiff_lt hPF (ENNReal.ofReal_pos.mpr (div_pos hε hC)).ne'
  have hOP : MeasurableSet (O \ P) := hO.measurableSet.diff hP
  obtain ⟨w, hwSmooth, hwRange, hwOne, hwSupport⟩ :=
    exists_cubeRootPrefixPlateau p short (U ∩ (V ∩ O)) (hU.inter (hV.inter hO))
      (fun θ hθ => ⟨hInside θ hθ, hPV ⟨θ, hθ, rfl⟩, hPO ⟨θ, hθ, rfl⟩⟩)
  refine ⟨w, hwSmooth, hwRange, hwOne, fun a ha => ⟨(hwSupport a ha).1.1, (hwSupport a ha).2⟩, ?_⟩
  have hH : Measurable H := Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).inv)
  have hBounds (a) (ha : a ∈ V) : 0 ≤ H a ∧ H a ≤ C := by
    have hCoordinate (i : Fin d) : a₀ < a i := Set.mem_iInter.mp ha i
    have hPos (i : Fin d) : 0 < (a i)⁻¹ := inv_pos.mpr (ha₀.trans (hCoordinate i))
    refine ⟨Finset.prod_nonneg (fun i _ => (hPos i).le), ?_⟩
    calc
      _ ≤ ∏ _ : Fin d, a₀⁻¹ :=
        Finset.prod_le_prod₀ (fun i _ => (hPos i).le) (fun i _ => inv_anti₀ ha₀ (hCoordinate i).le)
      _ = _ := by simp [C]
  have hHI : IntegrableOn H P := by
    refine (integrableOn_const (C := C) hPF).mono' hH.aestronglyMeasurable ?_
    exact (ae_restrict_mem hP).mono fun a ha => by
      simpa only [Real.norm_of_nonneg (hBounds a (hPV ha)).1] using (hBounds a (hPV ha)).2
  have hFinite : volume (O \ P) ≠ ⊤ := ne_top_of_le_ne_top hOFinite.ne (measure_mono Set.sdiff_subset)
  have hOI : IntegrableOn (fun _ : Fin d → ℝ => C) (O \ P) := integrableOn_const hFinite
  have hW (a : Fin d → ℝ) : 0 ≤ w a * H a ∧
      w a * H a ≤ P.indicator H a + (O \ P).indicator (fun _ => C) a := by
    by_cases ha : a ∈ P
    · obtain ⟨θ, hθ, rfl⟩ := ha
      have hmem : cubeRootPrefixProjection θ ∈ P := ⟨θ, hθ, rfl⟩
      simp [hwOne θ hθ, hmem, (hBounds _ (hPV hmem)).1]
    · by_cases hw : w a = 0
      · simp only [hw, zero_mul, Set.indicator_of_notMem ha, zero_add]
        exact ⟨le_rfl, Set.indicator_nonneg (fun _ _ => hC.le) _⟩
      · obtain ⟨⟨_, haV, haO⟩, _⟩ := hwSupport a hw
        have h := hBounds a haV
        rw [Set.indicator_of_notMem ha, zero_add, Set.indicator_of_mem (show a ∈ O \ P from ⟨haO, ha⟩)]
        exact ⟨mul_nonneg (hwRange a).1 h.1, (mul_le_of_le_one_left h.1 (hwRange a).2).trans h.2⟩
  have hDom := (hHI.integrable_indicator hP).add (hOI.integrable_indicator hOP)
  have hWI : Integrable (fun a => w a * H a) := hDom.mono'
    (hwSmooth.continuous.measurable.mul hH).aestronglyMeasurable
    (Filter.Eventually.of_forall fun a => by
      rw [Real.norm_of_nonneg (hW a).1]
      exact (hW a).2)
  change (∫ a, w a * H a) ≤ (∫ a in P, H a) + ε
  calc
    _ ≤ ∫ a, P.indicator H a + (O \ P).indicator (fun _ => C) a :=
      integral_mono_ae hWI hDom (Filter.Eventually.of_forall fun a => (hW a).2)
    _ = (∫ a in P, H a) + (volume (O \ P)).toReal * C := by
      rw [integral_add (hHI.integrable_indicator hP) (hOI.integrable_indicator hOP),
        integral_indicator hP, integral_indicator hOP,
        setIntegral_const, smul_eq_mul, measureReal_def]
    _ ≤ _ := by
      refine add_le_add le_rfl ?_
      have hSmall := (ENNReal.toReal_mono ENNReal.ofReal_ne_top hExtra.le).trans_eq
        (ENNReal.toReal_ofReal (div_nonneg hε.le hC.le))
      exact (le_div_iff₀ hC).mp hSmall

/-- The fourth exponent after imposing that the exponents sum to one. -/
def cubeRootQuarticLast (v : Fin 3 → ℝ) : ℝ := 1 - (v 0 + v 1 + v 2)

/-- The ordered four-factor region in the three free coordinates. -/
def cubeRootQuarticOrderedRegion (A : ℝ) : Set (Fin 3 → ℝ) :=
  {v | v 0 ≤ v 1 ∧ v 1 ≤ v 2 ∧ v 2 ≤ cubeRootQuarticLast v ∧ cubeRootQuarticLast v ≤ A}
/-- Reciprocal product of the four quartic coordinates, with the last determined by their sum. -/
def cubeRootQuarticHarmonicWeight (v : Fin 3 → ℝ) : ℝ :=
  (v 0 * v 1 * v 2 * cubeRootQuarticLast v)⁻¹
/-- Linear part of the change from quartic coordinates to the three weighted gaps. -/
private def quarticGapMatrix : Matrix (Fin 3) (Fin 3) ℝ :=
  !![-1, 1, 0; 0, -2, 2; -3, -3, -6]

/-- For reflected coordinates (y_i=A-x_i), use the scaled adjacent gaps
(y_0-y_1), (2(y_1-y_2)) and (3(y_2-y_3)). -/
private def quarticGaps (v : Fin 3 → ℝ) : Fin 3 → ℝ :=
  Matrix.toLin' quarticGapMatrix v + ![0, 0, 3]
/-- Computes the three quartic gap coordinates explicitly. -/
private theorem quarticGaps_eq (v : Fin 3 → ℝ) :
    quarticGaps v = ![v 1 - v 0, 2 * (v 2 - v 1), 3 * (cubeRootQuarticLast v - v 2)] := by
  funext i
  change (quarticGapMatrix.mulVec v) i + ![0, 0, 3] i = _
  fin_cases i <;> norm_num [quarticGapMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
    cubeRootQuarticLast] <;> ring
/-- The ordered quartic region is the preimage of an ordinary three-dimensional simplex under the gap map. -/
private theorem quarticGaps_preimage (A : ℝ) :
    quarticGaps ⁻¹' coordinateSimplex 3 (4 * A - 1) = cubeRootQuarticOrderedRegion A := by
  ext v
  change ((∀ i, 0 ≤ quarticGaps v i) ∧ ∑ i, quarticGaps v i ≤ 4 * A - 1) ↔
    v 0 ≤ v 1 ∧ v 1 ≤ v 2 ∧ v 2 ≤ cubeRootQuarticLast v ∧ cubeRootQuarticLast v ≤ A
  have hCoord : (∀ i, 0 ≤ quarticGaps v i) ↔
      v 0 ≤ v 1 ∧ v 1 ≤ v 2 ∧ v 2 ≤ cubeRootQuarticLast v := by
    rw [quarticGaps_eq]
    constructor
    · intro h
      have h₀ : 0 ≤ v 1 - v 0 := h 0
      have h₁ : 0 ≤ 2 * (v 2 - v 1) := h 1
      have h₂ : 0 ≤ 3 * (cubeRootQuarticLast v - v 2) := h 2
      exact ⟨by linarith only [h₀], by linarith only [h₁], by linarith only [h₂]⟩
    · intro h i
      fin_cases i
      · simpa using sub_nonneg.mpr h.1
      · simpa using mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) (sub_nonneg.mpr h.2.1)
      · simpa using mul_nonneg (by norm_num : (0 : ℝ) ≤ 3) (sub_nonneg.mpr h.2.2)
  have hSum : (∑ i, quarticGaps v i) = 4 * cubeRootQuarticLast v - 1 := by
    have h₀ : quarticGaps v 0 = v 1 - v 0 := congrFun (quarticGaps_eq v) 0
    have h₁ : quarticGaps v 1 = 2 * (v 2 - v 1) := congrFun (quarticGaps_eq v) 1
    have h₂ : quarticGaps v 2 = 3 * (cubeRootQuarticLast v - v 2) := congrFun (quarticGaps_eq v) 2
    rw [Fin.sum_univ_three, h₀, h₁, h₂, cubeRootQuarticLast]
    ring
  rw [hCoord, hSum, show 4 * cubeRootQuarticLast v - 1 ≤ 4 * A - 1 ↔ cubeRootQuarticLast v ≤ A by
    constructor <;> intro h <;> linarith only [h]]
  tauto
/-- The change to quartic gap coordinates is continuous. -/
private theorem continuous_quarticGaps : Continuous quarticGaps :=
  (Matrix.toLin' quarticGapMatrix).continuous_of_finiteDimensional.add continuous_const
/-- The ordered quartic region with the indicated upper cutoff is closed. -/
theorem isClosed_cubeRootQuarticOrderedRegion (A : ℝ) : IsClosed (cubeRootQuarticOrderedRegion A) := by
  rw [← quarticGaps_preimage]
  exact (isClosed_coordinateSimplex 3 (4 * A - 1)).preimage continuous_quarticGaps

/-- The scaled adjacent gaps of the reflected exponents are nonnegative and
sum to at most (4A-1). The determinant is (24) in absolute value. -/
theorem volume_cubeRootQuarticOrderedRegion {A : ℝ} (hA : 1 / 4 ≤ A) :
    volume (cubeRootQuarticOrderedRegion A) = ENNReal.ofReal ((4 * A - 1) ^ 3 / 144) := by
  have hDet : quarticGapMatrix.det = -24 := by
    norm_num [quarticGapMatrix, Matrix.det_fin_three]
  have hDet₀ : quarticGapMatrix.det ≠ 0 := by rw [hDet]; norm_num
  let L := Matrix.toLin' quarticGapMatrix
  let b : Fin 3 → ℝ := ![0, 0, 3]
  have hL : Measurable L := L.continuous_of_finiteDimensional.measurable
  have hb : Measurable (fun v : Fin 3 → ℝ => v + b) := measurable_id.add measurable_const
  have hMap : Measure.map quarticGaps volume =
      ENNReal.ofReal (1 / 24) • (volume : Measure (Fin 3 → ℝ)) := by
    calc
      _ = Measure.map (fun v => v + b) (Measure.map L volume) :=
        (Measure.map_map hb hL).symm
      _ = _ := by
        rw [show Measure.map L volume = ENNReal.ofReal |quarticGapMatrix.det⁻¹| • volume from
          Real.map_matrix_volume_pi_eq_smul_volume_pi hDet₀, Measure.map_smul _ hb.aemeasurable,
          map_add_right_eq_self, hDet]
        norm_num
  have hV := congrArg (fun μ : Measure (Fin 3 → ℝ) => μ (coordinateSimplex 3 (4 * A - 1))) hMap
  rw [Measure.map_apply continuous_quarticGaps.measurable (isClosed_coordinateSimplex _ _).measurableSet,
    quarticGaps_preimage, Measure.smul_apply, smul_eq_mul,
    volume_coordinateSimplex _ _ (by linarith only [hA])] at hV
  exact hV.trans (by
    rw [← ENNReal.ofReal_mul (by norm_num : (0 : ℝ) ≤ 1 / 24)]
    congr 1
    norm_num [Nat.factorial]
    ring)
/-- The first coordinate is at least one minus three times the upper cutoff. -/
private theorem orderedQuartic_left_lower {A : ℝ} {v : Fin 3 → ℝ} (hv : v ∈ cubeRootQuarticOrderedRegion A) :
    1 - 3 * A ≤ v 0 := by
  have h₁ : v 1 ≤ A := hv.2.1.trans (hv.2.2.1.trans hv.2.2.2)
  have h₂ : v 2 ≤ A := hv.2.2.1.trans hv.2.2.2
  have h₃ : cubeRootQuarticLast v ≤ A := hv.2.2.2
  unfold cubeRootQuarticLast at h₃
  linarith only [h₁, h₂, h₃]
/-- All four coordinates are positive on the ordered quartic region for the indicated cutoff. -/
private theorem orderedQuartic_pos {A : ℝ} (hA : A < 1 / 3) {v : Fin 3 → ℝ}
    (hv : v ∈ cubeRootQuarticOrderedRegion A) :
    0 < v 0 ∧ 0 < v 1 ∧ 0 < v 2 ∧ 0 < cubeRootQuarticLast v := by
  have h₀ : 0 < v 0 := (by linarith only [hA] : 0 < 1 - 3 * A).trans_le (orderedQuartic_left_lower hv)
  have h₁ := h₀.trans_le hv.1
  have h₂ := h₁.trans_le hv.2.1
  exact ⟨h₀, h₁, h₂, h₂.trans_le hv.2.2.1⟩
/-- The ordered quartic region is compact. -/
theorem isCompact_cubeRootQuarticOrderedRegion (A : ℝ) : IsCompact (cubeRootQuarticOrderedRegion A) := by
  have hBox : IsCompact (Set.Icc (fun _ : Fin 3 => 1 - 3 * A) (fun _ => A)) := isCompact_Icc
  refine hBox.of_isClosed_subset (isClosed_cubeRootQuarticOrderedRegion A) ?_
  intro v hv
  have hLo := orderedQuartic_left_lower hv
  have hHi := hv.2.2.1.trans hv.2.2.2
  constructor
  · intro i
    fin_cases i
    · exact hLo
    · exact hLo.trans hv.1
    · exact hLo.trans (hv.1.trans hv.2.1)
  · intro i
    fin_cases i
    · exact (hv.1.trans hv.2.1).trans hHi
    · exact hv.2.1.trans hHi
    · exact hHi
/-- The harmonic density on the normalized quartic region is at least 256. -/
private theorem orderedQuartic_harmonicWeight_lower {A : ℝ} (hA : A < 1 / 3)
    {v : Fin 3 → ℝ} (hv : v ∈ cubeRootQuarticOrderedRegion A) :
    256 ≤ cubeRootQuarticHarmonicWeight v := by
  let a := v 0
  let b := v 1
  let c := v 2
  let d := cubeRootQuarticLast v
  obtain ⟨ha, hb, hc, hd⟩ := orderedQuartic_pos hA hv
  change 0 < a at ha
  change 0 < b at hb
  change 0 < c at hc
  change 0 < d at hd
  have hab : a * b ≤ ((a + b) / 2) ^ 2 := by nlinarith only [sq_nonneg (a - b)]
  have hcd : c * d ≤ ((c + d) / 2) ^ 2 := by nlinarith only [sq_nonneg (c - d)]
  have hSum : a + b + (c + d) = 1 := by
    dsimp only [a, b, c, d, cubeRootQuarticLast]
    ring
  have hSq : (a + b + (c + d)) ^ 2 = 1 := by rw [hSum, one_pow]
  have hHalf : (a + b) * (c + d) ≤ 1 / 4 := by
    nlinarith only [sq_nonneg ((a + b) - (c + d)), hSq]
  have hProduct : a * b * c * d ≤ (1 / 4 : ℝ) ^ 4 := calc
    _ = (a * b) * (c * d) := by ring
    _ ≤ ((a + b) / 2) ^ 2 * ((c + d) / 2) ^ 2 := mul_le_mul hab hcd (by positivity) (by positivity)
    _ = (((a + b) * (c + d)) / 4) ^ 2 := by ring
    _ ≤ (1 / 16 : ℝ) ^ 2 := pow_le_pow_left₀ (by positivity) (by linarith only [hHalf]) 2
    _ = _ := by norm_num
  change _ ≤ (a * b * c * d)⁻¹
  calc
    _ = ((1 / 4 : ℝ) ^ 4)⁻¹ := by norm_num
    _ ≤ _ := inv_anti₀ (by positivity) hProduct
/-- The harmonic density is integrable on the ordered region bounded away from the coordinate planes. -/
theorem integrableOn_cubeRootQuarticHarmonicWeight {A : ℝ} (hA : A < 1 / 3) :
    IntegrableOn cubeRootQuarticHarmonicWeight (cubeRootQuarticOrderedRegion A) := by
  have hC : Continuous (fun v : Fin 3 → ℝ => v 0 * v 1 * v 2 * cubeRootQuarticLast v) := by
    unfold cubeRootQuarticLast
    fun_prop
  have hNe (v : Fin 3 → ℝ) (hv : v ∈ cubeRootQuarticOrderedRegion A) :
      v 0 * v 1 * v 2 * cubeRootQuarticLast v ≠ 0 := by
    obtain ⟨h₀, h₁, h₂, h₃⟩ := orderedQuartic_pos hA hv
    positivity
  exact (hC.continuousOn.inv₀ hNe).integrableOn_compact (isCompact_cubeRootQuarticOrderedRegion A)

/-- Six times the ordered harmonic integral gives the quartic negative density.
The parameter permits an arbitrarily small inward shift of the upper face. -/
theorem cubeRootQuartic_harmonic_integral_lower {A : ℝ} (hA : 1 / 4 ≤ A) (hA' : A < 1 / 3) :
    4 ^ (4 : ℕ) * (4 * A - 1) ^ 3 / 24 ≤
      6 * ∫ v in cubeRootQuarticOrderedRegion A, cubeRootQuarticHarmonicWeight v := by
  have hVolume := volume_cubeRootQuarticOrderedRegion hA
  have hR : 0 ≤ 4 * A - 1 := by linarith only [hA]
  have hVolumeReal : volume.real (cubeRootQuarticOrderedRegion A) = (4 * A - 1) ^ 3 / 144 := by
    rw [measureReal_def, hVolume, ENNReal.toReal_ofReal (by positivity)]
  have hIntConst : IntegrableOn (fun _ : Fin 3 → ℝ => (256 : ℝ)) (cubeRootQuarticOrderedRegion A) :=
    integrableOn_const (hVolume ▸ ENNReal.ofReal_ne_top)
  have hIntegral := setIntegral_mono_on hIntConst (integrableOn_cubeRootQuarticHarmonicWeight hA')
    (isClosed_cubeRootQuarticOrderedRegion A).measurableSet (fun _ hv => orderedQuartic_harmonicWeight_lower hA' hv)
  rw [setIntegral_const, smul_eq_mul] at hIntegral
  calc
    _ = 6 * (volume.real (cubeRootQuarticOrderedRegion A) * 256) := by rw [hVolumeReal]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hIntegral (by norm_num)
/-- The quartic lower constant is bounded by six times the harmonic integral at the 31/100 cutoff. -/
theorem cubeRootQuartic31_harmonic_integral_lower :
    (cubeRootQuarticLower31 : ℝ) ≤
      6 * ∫ v in cubeRootQuarticOrderedRegion (31 / 100), cubeRootQuarticHarmonicWeight v := by
  rw [cubeRootQuarticLower31_eq]
  convert cubeRootQuartic_harmonic_integral_lower (A := 31 / 100) (by norm_num) (by norm_num) using 1
  norm_num

/-- An inward shift of the upper face can preserve the quartic coefficient
up to any prescribed positive loss. -/
theorem exists_cubeRootQuartic31_trimmed_lower {ε : ℝ} (hε : 0 < ε) :
    ∃ A : ℝ, 1 / 4 < A ∧ A < 31 / 100 ∧
      (cubeRootQuarticLower31 : ℝ) - ε ≤ 4 ^ (4 : ℕ) * (4 * A - 1) ^ 3 / 24 := by
  let τ := min (ε / 8) (3 / 100)
  let A := 31 / 100 - τ
  let R : ℝ := 6 / 25
  let r := 4 * A - 1
  have hτ : 0 < τ := lt_min (by positivity) (by norm_num)
  have hτ₁ : τ ≤ ε / 8 := min_le_left _ _
  have hτ₂ : τ ≤ 3 / 100 := min_le_right _ _
  have hA₀ : 1 / 4 < A := by dsimp only [A]; linarith only [hτ₂]
  have hA₁ : A < 31 / 100 := by dsimp only [A]; linarith only [hτ]
  have hr : 0 ≤ r := by dsimp only [r]; linarith only [hA₀]
  have hrR : r ≤ R := by dsimp only [r, R]; linarith only [hA₁]
  have hR : 0 ≤ R := by norm_num [R]
  have hBracket : R ^ 2 + R * r + r ^ 2 ≤ 3 * R ^ 2 := by
    nlinarith only [mul_le_mul_of_nonneg_left hrR hR, pow_le_pow_left₀ hr hrR 2]
  have hLoss : (cubeRootQuarticLower31 : ℝ) - 4 ^ (4 : ℕ) * r ^ 3 / 24 ≤ ε := calc
    _ = (256 / 24) * (4 * τ) * (R ^ 2 + R * r + r ^ 2) := by
      norm_num [cubeRootQuarticLower31_eq, r, A, R]
      ring
    _ ≤ (256 / 24) * (4 * τ) * (3 * R ^ 2) :=
      mul_le_mul_of_nonneg_left hBracket (by positivity)
    _ ≤ 8 * τ := by norm_num [R]; linarith only [hτ]
    _ ≤ ε := by linarith only [hτ₁]
  exact ⟨A, hA₀, hA₁, by dsimp only [r] at hLoss; linarith only [hLoss]⟩

/-- The integral bound applies inside a density after a nonnegative common
factor has been extracted from its integrand. -/
theorem cubeRootQuartic_harmonic_integral_scaled_lower {A K : ℝ}
    (hA : 1 / 4 ≤ A) (hA' : A < 1 / 3) (hK : 0 ≤ K) {F : (Fin 3 → ℝ) → ℝ}
    (hF : IntegrableOn F (cubeRootQuarticOrderedRegion A))
    (hLower : ∀ᵐ v ∂volume.restrict (cubeRootQuarticOrderedRegion A),
      K * cubeRootQuarticHarmonicWeight v ≤ F v) :
    (4 ^ (4 : ℕ) * (4 * A - 1) ^ 3 / 24) * K ≤ 6 * ∫ v in cubeRootQuarticOrderedRegion A, F v := by
  have hI := integral_mono_ae ((integrableOn_cubeRootQuarticHarmonicWeight hA').const_mul K) hF hLower
  rw [integral_const_mul] at hI
  calc
    _ ≤ (6 * ∫ v in cubeRootQuarticOrderedRegion A, cubeRootQuarticHarmonicWeight v) * K :=
      mul_le_mul_of_nonneg_right (cubeRootQuartic_harmonic_integral_lower hA hA') hK
    _ = 6 * (K * ∫ v in cubeRootQuarticOrderedRegion A, cubeRootQuarticHarmonicWeight v) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hI (by norm_num)

end LeanGoldbach
