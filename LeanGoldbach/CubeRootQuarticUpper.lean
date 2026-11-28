/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootQuarticDensity
import LeanGoldbach.CubeRootExponentDensity
import LeanGoldbach.CubeRootMarkedCoverage
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

/-! The continuous four-factor upper bound in (DLV-E58). -/

noncomputable section
open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach
/-- Evaluates the integral of an integer beta monomial on an interval by factorials. -/
private theorem integral_pow_mul_sub_pow (a b : ℕ) {L : ℝ} :
    (∫ x in 0..L, x ^ a * (L - x) ^ b) =
      ((a.factorial : ℝ) * b.factorial) * L ^ (a + b + 1) / (a + b + 1).factorial := by
  induction b generalizing a with
  | zero =>
      simp only [pow_zero, mul_one, Nat.factorial_zero, Nat.cast_one, Nat.add_zero]
      rw [integral_pow, zero_pow (Nat.succ_ne_zero a), sub_zero, Nat.factorial_succ, Nat.cast_mul,
        Nat.cast_succ]
      field_simp [Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero a), show (a : ℝ) + 1 ≠ 0 by positivity]
  | succ b ih =>
      let u (x : ℝ) := x ^ (a + 1)
      let v (x : ℝ) := (L - x) ^ (b + 1)
      have hU (x : ℝ) : HasDerivAt u (((a : ℝ) + 1) * x ^ a) x := by
        simpa only [u, Nat.cast_add, Nat.cast_one, Nat.add_sub_cancel] using hasDerivAt_pow (a + 1) x
      have hV (x : ℝ) : HasDerivAt v (-((b : ℝ) + 1) * (L - x) ^ b) x := by
        have hLinear : HasDerivAt (fun t : ℝ => L - t) (-1) x := by
          change HasDerivAt ((fun _ : ℝ => L) - id) _ x
          simpa only [zero_sub] using (hasDerivAt_const x L).sub (hasDerivAt_id x)
        change HasDerivAt ((fun t : ℝ => L - t) ^ (b + 1)) _ x
        simpa only [Nat.cast_add, Nat.cast_one, Nat.add_sub_cancel, mul_neg_one, neg_mul] using hLinear.pow (b + 1)
      have huInt : IntervalIntegrable (fun x : ℝ => ((a : ℝ) + 1) * x ^ a) volume 0 L :=
        (show Continuous (fun x : ℝ => ((a : ℝ) + 1) * x ^ a) by fun_prop).intervalIntegrable _ _
      have hvInt : IntervalIntegrable (fun x : ℝ => -((b : ℝ) + 1) * (L - x) ^ b) volume 0 L :=
        (show Continuous (fun x : ℝ => -((b : ℝ) + 1) * (L - x) ^ b) by fun_prop).intervalIntegrable _ _
      have hIB := intervalIntegral.integral_deriv_mul_eq_sub (fun x _ => hU x) (fun x _ => hV x) huInt hvInt
      have h1 : IntervalIntegrable (fun x : ℝ => ((a : ℝ) + 1) * (x ^ a * (L - x) ^ (b + 1))) volume 0 L :=
        (show Continuous (fun x : ℝ => ((a : ℝ) + 1) * (x ^ a * (L - x) ^ (b + 1))) by fun_prop).intervalIntegrable _ _
      have h2 : IntervalIntegrable (fun x : ℝ => -((b : ℝ) + 1) * (x ^ (a + 1) * (L - x) ^ b)) volume 0 L :=
        (show Continuous (fun x : ℝ => -((b : ℝ) + 1) * (x ^ (a + 1) * (L - x) ^ b)) by fun_prop).intervalIntegrable _ _
      have hSimp (x : ℝ) : ((a : ℝ) + 1) * x ^ a * v x + u x * (-((b : ℝ) + 1) * (L - x) ^ b) =
          ((a : ℝ) + 1) * (x ^ a * (L - x) ^ (b + 1)) + -((b : ℝ) + 1) * (x ^ (a + 1) * (L - x) ^ b) := by
        simp only [u, v]; ring
      simp_rw [hSimp] at hIB
      rw [intervalIntegral.integral_add h1 h2, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul] at hIB
      simp only [u, v, sub_self, zero_pow (Nat.succ_ne_zero a), zero_pow (Nat.succ_ne_zero b),
        mul_zero, zero_mul, sub_zero] at hIB
      have ha : 0 < ((a : ℝ) + 1) := by positivity
      calc
        _ = (((a : ℝ) + 1) * ∫ x in 0..L, x ^ a * (L - x) ^ (b + 1)) / ((a : ℝ) + 1) := by
          field_simp [ha.ne']
        _ = (((b : ℝ) + 1) * ∫ x in 0..L, x ^ (a + 1) * (L - x) ^ b) / ((a : ℝ) + 1) := by
          congr 1
          linarith only [hIB]
        _ = _ := by
          rw [ih (a + 1), show (a + 1) + b + 1 = a + (b + 1) + 1 by omega,
            Nat.factorial_succ a, Nat.factorial_succ b, Nat.cast_mul, Nat.cast_mul, Nat.cast_succ, Nat.cast_succ]
          field_simp [ha.ne']

/-- The coordinate simplex used with one eliminated deficit. -/
def cubeRootDeficitSimplex (n : ℕ) (L : ℝ) : Set (Fin n → ℝ) :=
  {y | (∀ i, 0 ≤ y i) ∧ ∑ i, y i ≤ L}
/-- The simplex of nonnegative deficits with bounded total is closed. -/
private theorem isClosed_cubeRootDeficitSimplex (n : ℕ) (L : ℝ) : IsClosed (cubeRootDeficitSimplex n L) := by
  have hCoord : IsClosed (⋂ i : Fin n, {y : Fin n → ℝ | 0 ≤ y i}) :=
    isClosed_iInter fun i => isClosed_le continuous_const (continuous_apply i)
  have hSum : IsClosed {y : Fin n → ℝ | ∑ i, y i ≤ L} :=
    isClosed_le (continuous_finsetSum univ (fun i _ => continuous_apply i)) continuous_const
  convert hCoord.inter hSum using 1
  ext y
  simp [cubeRootDeficitSimplex]
/-- The deficit simplex is compact. -/
theorem isCompact_cubeRootDeficitSimplex (n : ℕ) (L : ℝ) : IsCompact (cubeRootDeficitSimplex n L) := by
  refine (isCompact_Icc (a := fun _ : Fin n => (0 : ℝ)) (b := fun _ => L)).of_isClosed_subset
    (isClosed_cubeRootDeficitSimplex n L) ?_
  intro y hy
  refine ⟨hy.1, fun i => ?_⟩
  have h := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ ({i} : Finset (Fin n)))
    (f := y) (fun j _ _ => hy.1 j)
  simpa only [Finset.sum_singleton] using h.trans hy.2

/-- A monomial on the simplex with the final coordinate reconstructed. -/
def cubeRootDeficitMonomial {n : ℕ} (powers : Fin (n + 1) → ℕ) (L : ℝ) (y : Fin n → ℝ) : ℝ :=
  (∏ i : Fin n, y i ^ powers i.castSucc) * (L - ∑ i, y i) ^ powers (Fin.last n)
/-- The product monomial in the completed deficit coordinates is continuous. -/
private theorem continuous_cubeRootDeficitMonomial {n : ℕ} (powers : Fin (n + 1) → ℕ) (L : ℝ) :
    Continuous (cubeRootDeficitMonomial powers L) := by
  unfold cubeRootDeficitMonomial
  exact (continuous_finsetProd _ (fun i _ => (continuous_apply i).pow _)).mul
    ((continuous_const.sub (continuous_finsetSum _ (fun i _ => continuous_apply i))).pow _)

/-- The exact Dirichlet moment of a simplex monomial, including the reconstructed coordinate. -/
theorem cubeRootDeficitSimplex_integral_monomial {n : ℕ} (powers : Fin (n + 1) → ℕ) {L : ℝ} (hL : 0 ≤ L) :
    (∫ y in cubeRootDeficitSimplex n L, cubeRootDeficitMonomial powers L y) =
      (∏ i, ((powers i).factorial : ℝ)) * L ^ ((∑ i, powers i) + n) / ((∑ i, powers i) + n).factorial := by
  induction n generalizing L with
  | zero =>
      have hSet : cubeRootDeficitSimplex 0 L = Set.univ := by
        ext y
        simp [cubeRootDeficitSimplex, Finset.univ_eq_empty, hL]
      rw [hSet, Measure.restrict_univ, Measure.volume_pi_eq_dirac, integral_dirac]
      simp only [cubeRootDeficitMonomial, Finset.univ_eq_empty, Finset.sum_empty, Finset.prod_empty, sub_zero,
        one_mul, Nat.add_zero]
      change L ^ powers 0 = (∏ i : Fin 1, ((powers i).factorial : ℝ)) * L ^ (∑ i : Fin 1, powers i) /
        (∑ i : Fin 1, powers i).factorial
      rw [Fin.prod_univ_one, Fin.sum_univ_one, mul_div_cancel_left₀ _ (by positivity)]
  | succ n ih =>
      let E := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) 0
      let C := cubeRootDeficitSimplex (n + 1) L
      let W := cubeRootDeficitMonomial powers L
      let V := C.indicator W
      let powers' (i : Fin (n + 1)) := powers i.succ
      let G (t : ℝ) (y : Fin n → ℝ) := V (E.symm (t, y))
      have hC : MeasurableSet C := (isClosed_cubeRootDeficitSimplex _ _).measurableSet
      have hV : Integrable V := (integrable_indicator_iff hC).mpr
        ((continuous_cubeRootDeficitMonomial _ _).continuousOn.integrableOn_compact (isCompact_cubeRootDeficitSimplex _ _))
      have hPres : MeasurePreserving E.symm ((volume : Measure ℝ).prod (volume : Measure (Fin n → ℝ))) volume :=
        (volume_preserving_piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) 0).symm
      have hGInt : Integrable (fun z : ℝ × (Fin n → ℝ) => G z.1 z.2)
          ((volume : Measure ℝ).prod (volume : Measure (Fin n → ℝ))) :=
        (hPres.integrable_comp_emb E.symm.measurableEmbedding).mpr hV
      have hComp (t : ℝ) (y : Fin n → ℝ) : E.symm (t, y) = Fin.cons t y := by
        simp [E, MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv]
      have hSlice (t : ℝ) (y : Fin n → ℝ) : E.symm (t, y) ∈ C ↔ 0 ≤ t ∧ y ∈ cubeRootDeficitSimplex n (L - t) := by
        rw [hComp]
        simp only [C, cubeRootDeficitSimplex, Set.mem_ofPred_eq, Fin.forall_fin_succ, Fin.cons_zero,
          Fin.cons_succ, Fin.sum_univ_succ, and_assoc]
        rw [add_comm t, ← le_sub_iff_add_le]
      have hW (t : ℝ) (y : Fin n → ℝ) : W (E.symm (t, y)) = t ^ powers 0 * cubeRootDeficitMonomial powers' (L - t) y := by
        rw [hComp]
        unfold W cubeRootDeficitMonomial
        rw [Fin.prod_univ_succ, Fin.sum_univ_succ]
        simp only [Fin.cons_zero, Fin.cons_succ, Fin.castSucc_zero, powers', Fin.castSucc_succ, Fin.succ_last, mul_assoc]
        rw [sub_add_eq_sub_sub]
      have hInner (t : ℝ) : (∫ y : Fin n → ℝ, G t y) = (Set.Icc 0 L).indicator
          (fun x => x ^ powers 0 * ((∏ i, ((powers' i).factorial : ℝ)) * (L - x) ^ ((∑ i, powers' i) + n) /
            ((∑ i, powers' i) + n).factorial)) t := by
        by_cases ht : t ∈ Set.Icc 0 L
        · rw [Set.indicator_of_mem ht]
          have hG (y : Fin n → ℝ) : G t y = (cubeRootDeficitSimplex n (L - t)).indicator
              (fun y => t ^ powers 0 * cubeRootDeficitMonomial powers' (L - t) y) y := by
            unfold G V
            by_cases hy : y ∈ cubeRootDeficitSimplex n (L - t)
            · rw [Set.indicator_of_mem ((hSlice t y).mpr ⟨ht.1, hy⟩), Set.indicator_of_mem hy, hW]
            · rw [Set.indicator_of_notMem (fun h => hy ((hSlice t y).mp h).2), Set.indicator_of_notMem hy]
          simp_rw [hG]
          rw [integral_indicator (isClosed_cubeRootDeficitSimplex _ _).measurableSet, integral_const_mul,
            ih powers' (sub_nonneg.mpr ht.2)]
        · rw [Set.indicator_of_notMem ht]
          have hG (y : Fin n → ℝ) : G t y = 0 := by
            unfold G V
            apply Set.indicator_of_notMem
            intro hy
            obtain ⟨ht₀, hy⟩ := (hSlice t y).mp hy
            have hNonneg : 0 ≤ ∑ i, y i := Finset.sum_nonneg (fun i _ => hy.1 i)
            exact ht ⟨ht₀, by linarith only [hNonneg, hy.2]⟩
          simp_rw [hG, integral_zero]
      have hI : (∫ y in C, W y) = ∫ t : ℝ, ∫ y : Fin n → ℝ, G t y := by
        rw [← integral_indicator hC, ← (hPres.integral_comp E.symm.measurableEmbedding V),
          integral_prod (fun z => G z.1 z.2) hGInt]
      change (∫ y in C, W y) = _
      rw [hI]
      simp_rw [hInner]
      rw [integral_indicator measurableSet_Icc, ← setIntegral_congr_set Ioc_ae_eq_Icc, ← intervalIntegral.integral_of_le hL]
      have hFactor (t : ℝ) : t ^ powers 0 * ((∏ i, ((powers' i).factorial : ℝ)) *
          (L - t) ^ ((∑ i, powers' i) + n) / ((∑ i, powers' i) + n).factorial) =
          ((∏ i, ((powers' i).factorial : ℝ)) / ((∑ i, powers' i) + n).factorial) *
            (t ^ powers 0 * (L - t) ^ ((∑ i, powers' i) + n)) := by ring
      simp_rw [hFactor]
      rw [intervalIntegral.integral_const_mul, integral_pow_mul_sub_pow]
      have hDeg : powers 0 + ((∑ i, powers' i) + n) + 1 = (∑ i, powers i) + (n + 1) := by
        rw [Fin.sum_univ_succ powers]
        dsimp only [powers']
        omega
      rw [hDeg, Fin.prod_univ_succ (fun i => ((powers i).factorial : ℝ))]
      change _ = ((powers 0).factorial : ℝ) * (∏ i, ((powers' i).factorial : ℝ)) * L ^ ((∑ i, powers i) + (n + 1)) /
        ((∑ i, powers i) + (n + 1)).factorial
      field_simp [Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)]
/-- Completes the deficit vector with its remaining mass. -/
private def cubeRootDeficitCoordinates {n : ℕ} (L : ℝ) (y : Fin n → ℝ) : Fin (n + 1) → ℝ :=
  Fin.snoc y (L - ∑ i, y i)
/-- The completed deficit coordinates have total sum L. -/
private theorem sum_cubeRootDeficitCoordinates {n : ℕ} (L : ℝ) (y : Fin n → ℝ) :
    (∑ i, cubeRootDeficitCoordinates L y i) = L := by
  rw [Fin.sum_univ_castSucc]
  simp only [cubeRootDeficitCoordinates, Fin.snoc_castSucc, Fin.snoc_last, add_sub_cancel]
/-- All completed coordinates of a point in the deficit simplex are nonnegative. -/
private theorem cubeRootDeficitCoordinates_nonneg {n : ℕ} {L : ℝ} {y : Fin n → ℝ}
    (hy : y ∈ cubeRootDeficitSimplex n L) (i : Fin (n + 1)) : 0 ≤ cubeRootDeficitCoordinates L y i := by
  refine Fin.lastCases ?_ (fun j => ?_) i
  · simpa only [cubeRootDeficitCoordinates, Fin.snoc_last] using sub_nonneg.mpr hy.2
  · simpa only [cubeRootDeficitCoordinates, Fin.snoc_castSucc] using hy.1 j
/-- Each completed deficit coordinate depends continuously on the free coordinates. -/
private theorem continuous_cubeRootDeficitCoordinate {n : ℕ} (L : ℝ) (i : Fin (n + 1)) :
    Continuous (fun y : Fin n → ℝ => cubeRootDeficitCoordinates L y i) := by
  refine Fin.lastCases ?_ (fun j => ?_) i
  · simp only [cubeRootDeficitCoordinates, Fin.snoc_last]
    exact continuous_const.sub (continuous_finsetSum _ (fun j _ => continuous_apply j))
  · simp only [cubeRootDeficitCoordinates, Fin.snoc_castSucc]
    exact continuous_apply j
/-- Evaluates the integral of a scaled monomial on the completed deficit simplex. -/
private theorem integral_scaled_deficit_monomial {n : ℕ} (powers : Fin (n + 1) → ℕ) (A : ℝ) {L : ℝ} (hL : 0 ≤ L) :
    (∫ y in cubeRootDeficitSimplex n L, ∏ i, (cubeRootDeficitCoordinates L y i / A) ^ powers i) =
      ((∏ i, ((powers i).factorial : ℝ)) * L ^ ((∑ i, powers i) + n) / ((∑ i, powers i) + n).factorial) /
        A ^ (∑ i, powers i) := by
  have hProd (y : Fin n → ℝ) : (∏ i, (cubeRootDeficitCoordinates L y i / A) ^ powers i) =
      cubeRootDeficitMonomial powers L y / A ^ (∑ i, powers i) := by
    simp_rw [div_pow, Finset.prod_div_distrib, Finset.prod_pow_eq_pow_sum]
    rw [Fin.prod_univ_castSucc (fun i => cubeRootDeficitCoordinates L y i ^ powers i)]
    simp only [cubeRootDeficitCoordinates, Fin.snoc_castSucc, Fin.snoc_last, cubeRootDeficitMonomial]
  simp_rw [hProd, MeasureTheory.integral_div, cubeRootDeficitSimplex_integral_monomial powers hL]
/-- For the indicated unit-interval factors the complementary product dominates one minus their sum. -/
private theorem one_sub_sum_le_prod_one_sub {ι : Type*} (s : Finset ι) (z : ι → ℝ)
    (hz : ∀ i ∈ s, z i ∈ Set.Icc 0 1) :
    1 - ∑ i ∈ s, z i ≤ ∏ i ∈ s, (1 - z i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
      have hiZ := hz i (mem_insert_self _ _)
      have hsZ (j) (hj : j ∈ s) := hz j (Finset.mem_insert_of_mem hj)
      rw [Finset.sum_insert hi, Finset.prod_insert hi]
      calc
        _ ≤ (1 - z i) * (1 - ∑ j ∈ s, z j) := by
          have ht : 0 ≤ z i * (∑ j ∈ s, z j) := mul_nonneg hiZ.1 (Finset.sum_nonneg (fun j hj => (hsZ j hj).1))
          nlinarith only [ht]
        _ ≤ _ := mul_le_mul_of_nonneg_left (ih hsZ) (sub_nonneg.mpr hiZ.2)
/-- Bounds the four reciprocal factors by a truncated multivariate geometric sum with a sixth-order remainder. -/
private theorem cubeRootInvProduct_le_geometric_sum (z : Fin 4 → ℝ) {r : ℝ}
    (hz : ∀ i, 0 ≤ z i) (hr : ∑ i, z i = r) (hr₁ : r < 1) :
    (∏ i, (1 - z i)⁻¹) ≤
      (∑ p : Fin 4 → Fin 6, ∏ i, z i ^ (p i : ℕ)) + (1 - r)⁻¹ * ∑ i, z i ^ 6 := by
  let F := ∏ i, (1 - z i)⁻¹
  let E := ∏ i, (1 - z i ^ 6)
  let G := ∑ p : Fin 4 → Fin 6, ∏ i, z i ^ (p i : ℕ)
  have hzi (i) : z i < 1 := by
    have h : z i ≤ ∑ j, z j := Finset.single_le_sum (f := z) (fun j _ => hz j) (Finset.mem_univ i)
    exact (h.trans_eq hr).trans_lt hr₁
  have hSix (i) : 0 ≤ z i ^ 6 ∧ z i ^ 6 ≤ 1 :=
    ⟨pow_nonneg (hz i) _, pow_le_one₀ (hz i) (hzi i).le⟩
  have hF : F ≤ (1 - r)⁻¹ := by
    dsimp only [F]
    rw [Finset.prod_inv_distrib]
    apply inv_anti₀ (sub_pos.mpr hr₁)
    rw [← hr]
    exact one_sub_sum_le_prod_one_sub _ _ (fun i _ => ⟨hz i, (hzi i).le⟩)
  have hE : 1 - E ≤ ∑ i, z i ^ 6 := by
    have h := one_sub_sum_le_prod_one_sub Finset.univ (fun i => z i ^ 6) (fun i _ => hSix i)
    dsimp only [E]
    linarith only [h]
  have hE₀ : 0 ≤ 1 - E := by
    apply sub_nonneg.mpr
    exact Finset.prod_le_one₀ (fun i _ => sub_nonneg.mpr (hSix i).2) (fun i _ => sub_le_self _ (hSix i).1)
  have hGeo (i : Fin 4) : (∑ j : Fin 6, z i ^ (j : ℕ)) = (1 - z i ^ 6) * (1 - z i)⁻¹ := by
    rw [Fin.sum_univ_eq_sum_range (fun j : ℕ => z i ^ j) 6, geom_sum_eq (hzi i).ne, ← div_eq_mul_inv]
    field_simp [(hzi i).ne, (ne_of_gt (sub_pos.mpr (hzi i))), (sub_ne_zero.mpr (hzi i).ne)]
    ring
  have hG : G = F * E := by
    unfold G F E
    rw [← Fintype.prod_sum (fun (i : Fin 4) (j : Fin 6) => z i ^ (j : ℕ))]
    simp_rw [hGeo, Finset.prod_mul_distrib]
    exact mul_comm _ _
  change F ≤ G + (1 - r)⁻¹ * ∑ i, z i ^ 6
  calc
    F = G + F * (1 - E) := by rw [hG]; ring
    _ ≤ _ := add_le_add le_rfl (mul_le_mul hF hE hE₀ (inv_nonneg.mpr (sub_nonneg.mpr hr₁.le)))
/-- Rational upper cutoff 31/100 on the four coordinates. -/
private def quarticA31 : ℚ := 31 / 100
/-- Total quartic deficit 6/25 from four copies of the upper cutoff. -/ private def quarticL31 : ℚ := 6 / 25
/-- Exact moment of one normalized monomial on the three-dimensional deficit simplex. -/
private def quarticDeficitMoment31 (p : Fin 4 → ℕ) : ℚ :=
  ((∏ i, ((p i).factorial : ℚ)) * quarticL31 ^ ((∑ i, p i) + 3) / ((∑ i, p i) + 3).factorial) /
    quarticA31 ^ (∑ i, p i)
/-- Sum of the exact quartic monomial integrals with the sixth-order remainder budget. -/
private def quarticPolynomialIntegral31 : ℚ :=
  (∑ p : Fin 4 → Fin 6, quarticDeficitMoment31 (fun i => (p i : ℕ))) +
    (1 - quarticL31 / quarticA31)⁻¹ * ∑ i : Fin 4, quarticDeficitMoment31 (Pi.single i 6)
/-- Rational upper budget for one quarter of the unordered quartic harmonic integral. -/
private def quarticUnorderedUpper31 : ℚ := 1 / 4 * (quarticA31⁻¹ ^ 4 * quarticPolynomialIntegral31)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
/-- The rational quartic upper budget is at most 323/2000. -/ private theorem quarticUnorderedUpper31_le : quarticUnorderedUpper31 ≤ 323 / 2000 := by
  decide +kernel
/-- The ith quartic deficit normalized by the upper cutoff. -/
private def quarticZ31 (y : Fin 3 → ℝ) (i : Fin 4) : ℝ :=
  cubeRootDeficitCoordinates (quarticL31 : ℝ) y i / (quarticA31 : ℝ)
/-- Polynomial majorant for the product of the normalized reciprocal quartic factors. -/
private def quarticPolynomial31 (y : Fin 3 → ℝ) : ℝ :=
  (∑ p : Fin 4 → Fin 6, ∏ i, quarticZ31 y i ^ (p i : ℕ)) +
    (1 - (quarticL31 : ℝ) / (quarticA31 : ℝ))⁻¹ * ∑ i, quarticZ31 y i ^ 6
/-- Each normalized deficit is continuous in the free coordinates. -/
private theorem continuous_quarticZ31 (i : Fin 4) : Continuous (fun y => quarticZ31 y i) :=
  (continuous_cubeRootDeficitCoordinate _ i).div_const _
/-- The quartic polynomial majorant is continuous. -/
private theorem continuous_quarticPolynomial31 : Continuous quarticPolynomial31 := by
  unfold quarticPolynomial31
  exact (continuous_finsetSum _ (fun p _ => continuous_finsetProd _ (fun i _ => (continuous_quarticZ31 i).pow _))).add
    (continuous_const.mul (continuous_finsetSum _ (fun i _ => (continuous_quarticZ31 i).pow _)))
/-- Identifies the integral of the polynomial majorant with its exact rational moment sum. -/
private theorem integral_quarticPolynomial31 :
    (∫ y in cubeRootDeficitSimplex 3 (quarticL31 : ℝ), quarticPolynomial31 y) =
      (quarticPolynomialIntegral31 : ℝ) := by
  let C := cubeRootDeficitSimplex 3 (quarticL31 : ℝ)
  have hC := isCompact_cubeRootDeficitSimplex 3 (quarticL31 : ℝ)
  have hL : (0 : ℝ) ≤ quarticL31 := by norm_num [quarticL31]
  have hMoment (p : Fin 4 → ℕ) :
      (∫ y in C, ∏ i, quarticZ31 y i ^ p i) = (quarticDeficitMoment31 p : ℝ) := by
    unfold quarticDeficitMoment31
    push_cast
    exact integral_scaled_deficit_monomial p (quarticA31 : ℝ) hL
  have hMonomialCont (p : Fin 4 → ℕ) : Continuous (fun y => ∏ i, quarticZ31 y i ^ p i) :=
    continuous_finsetProd _ (fun i _ => (continuous_quarticZ31 i).pow _)
  have hPure (i : Fin 4) (y : Fin 3 → ℝ) : (∏ j, quarticZ31 y j ^ Pi.single i (6 : ℕ) j) = quarticZ31 y i ^ 6 := by
    rw [Finset.prod_eq_single i (fun j _ hj => by rw [Pi.single_eq_of_ne hj, pow_zero])
      (fun h => (h (Finset.mem_univ i)).elim), Pi.single_eq_same]
  have hPow (i : Fin 4) : (∫ y in C, quarticZ31 y i ^ 6) = (quarticDeficitMoment31 (Pi.single i 6) : ℝ) := by
    simpa only [hPure] using hMoment (Pi.single i 6)
  let G (y : Fin 3 → ℝ) := ∑ p : Fin 4 → Fin 6, ∏ i, quarticZ31 y i ^ (p i : ℕ)
  let B (y : Fin 3 → ℝ) := (1 - (quarticL31 : ℝ) / (quarticA31 : ℝ))⁻¹ * ∑ i, quarticZ31 y i ^ 6
  have hG : IntegrableOn G C :=
    (continuous_finsetSum _ (fun p (_ : p ∈ (Finset.univ : Finset (Fin 4 → Fin 6))) =>
      hMonomialCont (fun i => (p i : ℕ)))).continuousOn.integrableOn_compact hC
  have hB : IntegrableOn B C := by
    dsimp only [B]
    have hCC : Continuous (fun y : Fin 3 → ℝ => ∑ i : Fin 4, quarticZ31 y i ^ 6) :=
      continuous_finsetSum _ (fun i _ => (continuous_quarticZ31 i).pow _)
    exact (continuous_const.mul hCC).continuousOn.integrableOn_compact hC
  change (∫ y in C, G y + B y) = _
  unfold quarticPolynomialIntegral31
  push_cast
  rw [integral_add hG hB]
  unfold G B
  rw [integral_const_mul, integral_finsetSum _ (fun p _ => (hMonomialCont fun i => (p i : ℕ)).continuousOn.integrableOn_compact hC)]
  have hTerm (i : Fin 4) : IntegrableOn (fun y => quarticZ31 y i ^ 6) C :=
    ((continuous_quarticZ31 i).pow _).continuousOn.integrableOn_compact hC
  rw [integral_finsetSum _ (fun i _ => hTerm i)]
  congr 1
  · exact Finset.sum_congr rfl (fun p _ => hMoment (fun i => (p i : ℕ)))
  · congr 1
    exact Finset.sum_congr rfl (fun i _ => hPow i)

/-- The labelled four-factor region in the three free exponent coordinates. -/
def cubeRootQuarticUnorderedRegion (A : ℝ) : Set (Fin 3 → ℝ) :=
  {v | (∀ i, v i ≤ A) ∧ cubeRootQuarticLast v ≤ A}
/-- The unordered quartic region defined by the upper cutoff is closed. -/
private theorem isClosed_cubeRootQuarticUnorderedRegion (A : ℝ) : IsClosed (cubeRootQuarticUnorderedRegion A) := by
  have hCoords : IsClosed (⋂ i : Fin 3, {v : Fin 3 → ℝ | v i ≤ A}) :=
    isClosed_iInter (fun i => isClosed_le (continuous_apply i) continuous_const)
  have hLast : Continuous cubeRootQuarticLast := by
    unfold cubeRootQuarticLast
    fun_prop
  convert hCoords.inter (isClosed_le hLast (continuous_const (y := A))) using 1
  ext v
  simp [cubeRootQuarticUnorderedRegion]
/-- At cutoff 31/100 the quartic weight is integrable and its normalized integral obeys the rational upper bound. -/
private theorem cubeRootQuartic31_integrable_and_upper :
    IntegrableOn cubeRootQuarticHarmonicWeight (cubeRootQuarticUnorderedRegion (31 / 100)) ∧
      (1 / 4 : ℝ) * (∫ v in cubeRootQuarticUnorderedRegion (31 / 100), cubeRootQuarticHarmonicWeight v) ≤
        323 / 2000 := by
  let A : ℝ := quarticA31
  let L : ℝ := quarticL31
  let Ω := cubeRootQuarticUnorderedRegion A
  let C := cubeRootDeficitSimplex 3 L
  let e := MeasurableEquiv.subLeft (fun _ : Fin 3 => A)
  have hA : 0 < A := by norm_num [A, quarticA31]
  have hA_eq : A = 31 / 100 := by norm_num [A, quarticA31]
  have hL : L = 4 * A - 1 := by norm_num [L, A, quarticL31, quarticA31]
  have hRatio : L / A < 1 := by norm_num [L, A, quarticL31, quarticA31]
  have he (y : Fin 3 → ℝ) (i : Fin 3) : e y i = A - y i := rfl
  have hLast (y : Fin 3 → ℝ) : cubeRootQuarticLast (e y) = A - (L - ∑ i, y i) := by
    simp only [cubeRootQuarticLast, he, Fin.sum_univ_three, hL]
    ring
  have hSet : e ⁻¹' Ω = C := by
    ext y
    change ((∀ i, e y i ≤ A) ∧ cubeRootQuarticLast (e y) ≤ A) ↔ (∀ i, 0 ≤ y i) ∧ ∑ i, y i ≤ L
    simp only [he, hLast]
    constructor
    · rintro ⟨hCoords, hLast'⟩
      exact ⟨fun i => by linarith only [hCoords i], by linarith only [hLast']⟩
    · rintro ⟨hCoords, hSum⟩
      exact ⟨fun i => by linarith only [hCoords i], by linarith only [hSum]⟩
  have hPres : MeasurePreserving e volume volume := Measure.measurePreserving_sub_left volume _
  have hMeasΩ := (isClosed_cubeRootQuarticUnorderedRegion A).measurableSet
  have hMeasC := (isClosed_cubeRootDeficitSimplex 3 L).measurableSet
  have hComp (y : Fin 3 → ℝ) : (Ω.indicator cubeRootQuarticHarmonicWeight) (e y) =
      C.indicator (fun y => cubeRootQuarticHarmonicWeight (e y)) y := by
    rw [← hSet]
    rfl
  have hChange : (∫ v in Ω, cubeRootQuarticHarmonicWeight v) = ∫ y in C, cubeRootQuarticHarmonicWeight (e y) := by
    rw [← integral_indicator hMeasΩ, ← hPres.integral_comp e.measurableEmbedding (Ω.indicator cubeRootQuarticHarmonicWeight)]
    simp_rw [hComp]
    rw [integral_indicator hMeasC]
  have hHarmonic (y : Fin 3 → ℝ) :
      cubeRootQuarticHarmonicWeight (e y) = A⁻¹ ^ 4 * ∏ i, (1 - quarticZ31 y i)⁻¹ := by
    have hFactor (i : Fin 4) : A - cubeRootDeficitCoordinates L y i = A * (1 - quarticZ31 y i) := by
      change A - cubeRootDeficitCoordinates L y i = A * (1 - cubeRootDeficitCoordinates L y i / A)
      field_simp [hA.ne']
    calc
      _ = (∏ i, (A - cubeRootDeficitCoordinates L y i))⁻¹ := by
        rw [Fin.prod_univ_castSucc (fun i => A - cubeRootDeficitCoordinates L y i)]
        simp only [cubeRootQuarticHarmonicWeight, he, hLast,
          cubeRootDeficitCoordinates, Fin.snoc_castSucc, Fin.snoc_last, Fin.prod_univ_three]
      _ = _ := by
        simp only [hFactor, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
          mul_inv, inv_pow, Finset.prod_inv_distrib]
  have hz₀ {y : Fin 3 → ℝ} (hy : y ∈ C) (i : Fin 4) : 0 ≤ quarticZ31 y i :=
    div_nonneg (cubeRootDeficitCoordinates_nonneg hy i) hA.le
  have hzSum (y : Fin 3 → ℝ) : (∑ i, quarticZ31 y i) = L / A := by
    unfold quarticZ31
    rw [← Finset.sum_div, sum_cubeRootDeficitCoordinates]
  have hz₁ {y : Fin 3 → ℝ} (hy : y ∈ C) (i : Fin 4) : quarticZ31 y i < 1 := by
    calc
      _ ≤ ∑ j, quarticZ31 y j := Finset.single_le_sum (fun j _ => hz₀ hy j) (Finset.mem_univ i)
      _ = L / A := hzSum y
      _ < 1 := hRatio
  have hContinuous : ContinuousOn (fun y => cubeRootQuarticHarmonicWeight (e y)) C := by
    simp_rw [hHarmonic]
    have h : Continuous (fun y => ∏ i, (1 - quarticZ31 y i)) :=
      continuous_finsetProd Finset.univ (fun i _ => continuous_const.sub (continuous_quarticZ31 i))
    have hNe (y : Fin 3 → ℝ) (hy : y ∈ C) : (∏ i, (1 - quarticZ31 y i)) ≠ 0 :=
      Finset.prod_ne_zero_iff.mpr (fun i _ => (sub_pos.mpr (hz₁ hy i)).ne')
    simp_rw [Finset.prod_inv_distrib]
    exact continuousOn_const.mul (h.continuousOn.inv₀ hNe)
  have hC := isCompact_cubeRootDeficitSimplex 3 L
  rw [← hA_eq]
  constructor
  · change IntegrableOn cubeRootQuarticHarmonicWeight Ω
    apply (integrable_indicator_iff hMeasΩ).mp
    apply (hPres.integrable_comp_emb e.measurableEmbedding).mp
    change Integrable (fun y => (Ω.indicator cubeRootQuarticHarmonicWeight) (e y))
    simp_rw [hComp]
    exact (integrable_indicator_iff hMeasC).mpr (hContinuous.integrableOn_compact hC)
  have hInt : (∫ y in C, cubeRootQuarticHarmonicWeight (e y)) ≤ ∫ y in C, A⁻¹ ^ 4 * quarticPolynomial31 y := by
    refine setIntegral_mono_on (hContinuous.integrableOn_compact hC)
      ((continuous_const.mul continuous_quarticPolynomial31).continuousOn.integrableOn_compact hC) hMeasC ?_
    intro y hy
    simp only [hHarmonic]
    exact mul_le_mul_of_nonneg_left (cubeRootInvProduct_le_geometric_sum (quarticZ31 y) (hz₀ hy) (hzSum y) hRatio)
      (pow_nonneg (inv_nonneg.mpr hA.le) _)
  change (1 / 4 : ℝ) * (∫ v in Ω, cubeRootQuarticHarmonicWeight v) ≤ _
  rw [hChange]
  calc
    _ ≤ (1 / 4 : ℝ) * ∫ y in C, A⁻¹ ^ 4 * quarticPolynomial31 y :=
      mul_le_mul_of_nonneg_left hInt (by norm_num)
    _ = (quarticUnorderedUpper31 : ℝ) := by
      unfold quarticUnorderedUpper31
      rw [integral_const_mul, show (∫ y in C, quarticPolynomial31 y) = (quarticPolynomialIntegral31 : ℝ) from
        integral_quarticPolynomial31]
      push_cast
      rfl
    _ ≤ _ := by
      have h : (quarticUnorderedUpper31 : ℝ) ≤ ((323 / 2000 : ℚ) : ℝ) :=
        Rat.cast_le.mpr quarticUnorderedUpper31_le
      simpa only [Rat.cast_div, Rat.cast_ofNat] using h
/-- The quartic reciprocal product is integrable on the unordered region at cutoff 31/100. -/
theorem integrableOn_cubeRootQuartic31_unordered :
    IntegrableOn cubeRootQuarticHarmonicWeight (cubeRootQuarticUnorderedRegion (31 / 100)) :=
  cubeRootQuartic31_integrable_and_upper.1

/-- The negative four-factor density is bounded by a finite geometric polynomial
integrated on the deficit simplex. The factor `1/4` is `6/4!` on labelled tuples. -/
theorem cubeRootQuartic31_unordered_direct_upper :
    (1 / 4 : ℝ) * (∫ v in cubeRootQuarticUnorderedRegion (31 / 100), cubeRootQuarticHarmonicWeight v) ≤
      323 / 2000 :=
  cubeRootQuartic31_integrable_and_upper.2

/-- A smooth subwindow of the four-factor negative signal obeys the same direct bound. -/
theorem cubeRootQuartic31_window_direct_upper (x : Scale)
    (p : CubeRootParameters .saving31Over200)
    (window : ∀ m : ℕ, (Fin m → ℕ) → (Fin m → ℝ) → ℝ)
    (hWin : ContDiff ℝ ∞ (window 4 (fun _ => 1))) (hRange : ∀ θ, window 4 (fun _ => 1) θ ∈ Set.Icc 0 1)
    {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootContinuousTupleDensity x (k := 3) (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p .negative window (fun _ => 1)) u ≤
      (323 / 2000) * (x.damping u * roughProductWindow x u) := by
  let t (v : Fin 3 → ℝ) : Fin 4 → ℝ := (0 : Fin 4).insertNth (1 - ∑ i, v i) v
  let a (v : Fin 3 → ℝ) (i : Fin 4) := (Real.log u / Real.log x.X) * t v i
  let C (v : Fin 3 → ℝ) (i : Fin 4) := cubeRootExponentCoordinateWeight x (x.X ^ p.roughExponent) u (t v i)
  let W := cubeRootPartLogWindow p .negative (window 4 (fun _ => 1))
  let G (v : Fin 3 → ℝ) := W (a v) * ∏ i, C v i
  let Ω := cubeRootQuarticUnorderedRegion (31 / 100)
  let B := Ω.indicator (fun v => (1 / 4 : ℝ) * cubeRootQuarticHarmonicWeight v)
  rw [cubeRootWindowTupleDensity_eq_exponentIntegral x p .negative window hWin hu]
  change x.damping u * roughProductWindow x u * (∫ v, G v) ≤ _
  have ht (v) : t v = Fin.cons (cubeRootQuarticLast v) v := by
    simp only [t, Fin.insertNth_zero', Fin.sum_univ_three, cubeRootQuarticLast]
  have hSum (v) : ∑ i, t v i = 1 := by
    rw [Fin.sum_univ_succ]
    simp only [ht, Fin.cons_zero, Fin.cons_succ, Fin.sum_univ_three, cubeRootQuarticLast]
    ring
  have hHarm (v) : cubeRootQuarticHarmonicWeight v = ∏ i, (t v i)⁻¹ := by
    rw [Fin.prod_univ_succ]
    simp only [ht, Fin.cons_zero, Fin.cons_succ, Fin.prod_univ_three, cubeRootQuarticHarmonicWeight,
      mul_inv, mul_assoc, mul_comm]
  have hFormula (v) : G v = (cubeRootDeletionProduct p (a v) *
      RoughLogPart.negative.multiplier (roughPartitionMultiplier (a v) (cubeRootBlockWindow p)) *
      window 4 (fun _ => 1) (a v) /
      ((4 : ℕ).factorial : ℝ)) * ∏ i, C v i := by
    unfold G W cubeRootPartLogWindow
    rw [← cubeRootPartition_weight_eq_smooth]
  have hG₀ (v) : 0 ≤ G v := by
    rw [hFormula]
    exact mul_nonneg (div_nonneg (mul_nonneg (mul_nonneg (cubeRootDeletionProduct_mem_unitInterval p _).1
      (RoughLogPart.negative.multiplier_nonneg _)) (hRange _).1) (Nat.cast_nonneg _))
        (Finset.prod_nonneg fun i _ => (cubeRootExponentCoordinateWeight_mem_Icc x _ hu).1)
  have hx : 1 < x.X := by linarith only [x.two_le]
  have hCutoff : 1 < x.X ^ p.roughExponent := Real.one_lt_rpow hx p.roughExponent_pos
  have hBound (v) : G v ≤ B v := by
    by_cases hv₀ : G v = 0
    · rw [hv₀]
      by_cases hv : v ∈ Ω
      · simp only [B, Set.indicator_of_mem hv]
        have hlast : 1 - (v 0 + v 1 + v 2) ≤ 31 / 100 := hv.2
        have h₀ : 0 ≤ v 0 := by linarith only [hlast, hv.1 1, hv.1 2]
        have h₁ : 0 ≤ v 1 := by linarith only [hlast, hv.1 0, hv.1 2]
        have h₂ : 0 ≤ v 2 := by linarith only [hlast, hv.1 0, hv.1 1]
        have h₃ : 0 ≤ cubeRootQuarticLast v := by
          unfold cubeRootQuarticLast
          linarith only [hv.1 0, hv.1 1, hv.1 2]
        unfold cubeRootQuarticHarmonicWeight
        positivity
      · simp only [B, Set.indicator_of_notMem hv, le_refl]
    have hP : cubeRootDeletionProduct p (a v) ≠ 0 := fun h => hv₀ (by simp [hFormula, h])
    have hPart : roughPartitionMultiplier (a v) (cubeRootBlockWindow p) ≠ 0 := fun h =>
      hv₀ (by simp [hFormula, h, RoughLogPart.multiplier])
    have hNorm (i) : 0 ≤ t v i := by
      by_contra hn
      have hPower : u ^ t v i ≤ 1 := by
        simpa only [Real.rpow_zero] using
          (Real.strictMono_rpow_of_base_gt_one hu).monotone (lt_of_not_ge hn).le
      have hC : C v i = 0 := cubeRootExponentCoordinateWeight_eq_zero_of_le_cutoff x
        (zero_lt_one.trans hCutoff) (hPower.trans hCutoff.le)
      exact hv₀ (by rw [hFormula, Finset.prod_eq_zero (Finset.mem_univ i) hC, mul_zero])
    have hClose (S : Finset (Fin 4)) (_ : S.Nonempty) :
        |roughBlockScale (a v) S - roughBlockScale (t v) S| ≤ p.gap / 8 := by
      have h₀ : 0 ≤ roughBlockScale (t v) S := Finset.sum_nonneg (fun i _ => hNorm i)
      have h₁ : roughBlockScale (t v) S ≤ 1 :=
        (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ S) (fun i _ _ => hNorm i)).trans_eq (hSum v)
      have hS : roughBlockScale (a v) S = (Real.log u / Real.log x.X) * roughBlockScale (t v) S := by
        simp only [roughBlockScale, a, Finset.mul_sum]
      rw [hS, ← sub_one_mul, abs_mul, abs_of_nonneg h₀]
      exact (mul_le_of_le_one_right (abs_nonneg _) h₁).trans hScale
    have hCoordinates := cubeRootSurvivingCoords_mem_Ioo p (a v) (t v) hP hPart hClose hNorm (hSum v)
    have hLower : p.lower = 31 / 100 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
    have hv : v ∈ Ω := by
      change (∀ i : Fin 3, v i ≤ 31 / 100) ∧ cubeRootQuarticLast v ≤ 31 / 100
      refine ⟨fun i => ?_, ?_⟩
      · simpa only [hLower, ht, Fin.cons_succ] using (hCoordinates i.succ).2.le
      · simpa only [hLower, ht, Fin.cons_zero] using (hCoordinates 0).2.le
    have hProd : (∏ i, C v i) ≤ ∏ i, (t v i)⁻¹ := by
      refine Finset.prod_le_prod₀ (fun i _ => (cubeRootExponentCoordinateWeight_mem_Icc x _ hu).1) (fun i _ => ?_)
      simpa only [C, max_eq_right (inv_nonneg.mpr (hNorm i))] using
        (cubeRootExponentCoordinateWeight_mem_Icc x (x.X ^ p.roughExponent) (θ := t v i) hu).2
    have hCoefficient : (cubeRootDeletionProduct p (a v) *
        RoughLogPart.negative.multiplier (roughPartitionMultiplier (a v) (cubeRootBlockWindow p)) /
        ((4 : ℕ).factorial : ℝ)) ≤ 1 / 4 := by
      rw [cubeRootQuarticMultiplier_eq_neg_six p hP (hSum v) hClose hCoordinates]
      norm_num [RoughLogPart.multiplier, Nat.factorial_succ]
      linarith only [(cubeRootDeletionProduct_mem_unitInterval p (a v)).2]
    have hSubwindow : cubeRootDeletionProduct p (a v) *
        RoughLogPart.negative.multiplier (roughPartitionMultiplier (a v) (cubeRootBlockWindow p)) *
        window 4 (fun _ => 1) (a v) / ((4 : ℕ).factorial : ℝ) ≤ 1 / 4 :=
      (div_le_div_of_nonneg_right (mul_le_of_le_one_right
        (mul_nonneg (cubeRootDeletionProduct_mem_unitInterval p _).1 (RoughLogPart.negative.multiplier_nonneg _))
        (hRange _).2) (Nat.cast_nonneg _)).trans hCoefficient
    simp only [hFormula, B, Set.indicator_of_mem hv, hHarm]
    exact (mul_le_mul_of_nonneg_right hSubwindow
      (Finset.prod_nonneg fun i _ => (cubeRootExponentCoordinateWeight_mem_Icc x _ hu).1)).trans
        (mul_le_mul_of_nonneg_left hProd (by norm_num))
  have hMeasG : Measurable G := by
    have htCont : ∀ i : Fin 4, Continuous (fun v => t v i) := by
      refine Fin.cases ?_ (fun j => ?_)
      · simp only [ht, Fin.cons_zero, cubeRootQuarticLast]
        fun_prop
      · simpa only [ht, Fin.cons_succ] using (continuous_apply j : Continuous (fun v : Fin 3 → ℝ => v j))
    have ha : Continuous a := continuous_pi (fun i => (htCont i).const_mul _)
    have hExp : Continuous (fun s : ℝ => u ^ s) := by
      rw [continuous_iff_continuousAt]
      exact fun _ => Real.continuousAt_const_rpow (zero_lt_one.trans hu).ne'
    have hFunction : Measurable (fun s : ℝ => cubeRootExponentCoordinateWeight x (x.X ^ p.roughExponent) u s) := by
      unfold cubeRootExponentCoordinateWeight
      have hPrime : Continuous (groupedPrimeWindow (x.X ^ p.roughExponent)) := by
        unfold groupedPrimeWindow
        fun_prop
      exact ((hPrime.measurable.indicator measurableSet_Icc).comp hExp.measurable).div measurable_id
    exact ((contDiff_cubeRootPartLogWindow p .negative _ hWin).continuous.measurable.comp ha.measurable).mul
      (Finset.measurable_fun_prod _ (fun i _ => hFunction.comp (htCont i).measurable))
  have hMeasΩ : MeasurableSet Ω := (isClosed_cubeRootQuarticUnorderedRegion _).measurableSet
  have hB : Integrable B := (integrable_indicator_iff hMeasΩ).mpr
    (integrableOn_cubeRootQuartic31_unordered.const_mul (1 / 4))
  have hG : Integrable G := hB.mono' hMeasG.aestronglyMeasurable
    (Filter.Eventually.of_forall fun v => by simpa only [Real.norm_eq_abs, abs_of_nonneg (hG₀ v)] using hBound v)
  have hIntegral := integral_mono hG hB hBound
  change (∫ v, G v) ≤ ∫ v, Ω.indicator _ v at hIntegral
  rw [integral_indicator hMeasΩ, integral_const_mul] at hIntegral
  rw [mul_comm (323 / 2000 : ℝ)]
  exact mul_le_mul_of_nonneg_left (hIntegral.trans cubeRootQuartic31_unordered_direct_upper)
    (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _))

/-- The negative four-factor direct density on the central frequency range. -/
theorem cubeRootQuartic31_actual_direct_upper (x : Scale)
    (p : CubeRootParameters .saving31Over200) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootContinuousTupleDensity x (k := 3) (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p .negative cubeRootQuarticWindow (fun _ => 1)) u ≤
      (323 / 2000) * (x.damping u * roughProductWindow x u) := by
  apply cubeRootQuartic31_window_direct_upper x p cubeRootQuarticWindow _ _ hu hScale
  · exact (contDiff_const (c := (1 : ℝ)) : ContDiff ℝ ∞ (fun _ : Fin 4 → ℝ => (1 : ℝ)))
  · simp [cubeRootQuarticWindow]

end LeanGoldbach
