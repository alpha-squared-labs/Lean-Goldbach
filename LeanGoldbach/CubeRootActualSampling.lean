/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMangoldtReplacement
import LeanGoldbach.CubeRootMarkedCoverage

/-! The sample-average inputs for the actual comparison and its compensations. -/

noncomputable section

open Finset

namespace LeanGoldbach

variable {c : CubeRootCase}
/-- Exponentiating a block of normalized logarithms recovers the product of its positive coordinates. -/
theorem roughBlockScale_rpow_eq_product (x : Scale) {k : ℕ} (t : Fin k → ℝ) (S : Finset (Fin k))
    (ht : ∀ i ∈ S, 0 < t i) : x.X ^ roughBlockScale (fun i => roughAtomScale x (t i)) S = ∏ i ∈ S, t i := by
  have hX : 1 < x.X := by linarith [x.two_le]
  have hP : 0 < ∏ i ∈ S, t i := Finset.prod_pos ht
  unfold roughBlockScale roughAtomScale
  rw [← Finset.sum_div, ← Real.log_prod (fun i hi => (ht i hi).ne'),
    Real.rpow_def_of_pos (zero_lt_one.trans hX), mul_div_cancel₀ _ (Real.log_pos hX).ne', Real.exp_log hP]

/-- A nonzero long block in the first telescoping expansion has product
strictly above the lower endpoint of the target factor window. -/
theorem cubeRootLongBlockOmission_support (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} (t : Fin k → ℝ) (S : Finset (Fin k)) (ht : ∀ i ∈ S, 0 < t i)
    (hNonzero : 1 - cubeRootBlockWindow p (roughBlockScale (fun i => roughAtomScale x (t i)) S) ≠ 0) :
    x.X ^ p.lower < ∏ i ∈ S, t i := by
  have hScale : p.lower + p.width / 3 < roughBlockScale (fun i => roughAtomScale x (t i)) S := by
    apply lt_of_not_ge
    intro h
    exact hNonzero (by rw [cubeRootBlockWindow_eq_one p h, sub_self])
  rw [← roughBlockScale_rpow_eq_product x t S ht]
  exact Real.rpow_lt_rpow_of_exponent_lt (by linarith [x.two_le]) (by linarith [p.width_bounds.1])
/-- A nonzero deletion factor confines the selected subproduct to the enlarged bilinear window. -/
theorem cubeRootDeletionFactor_support_product (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} (t : Fin k → ℝ) (S : Finset (Fin k)) (ht : ∀ i ∈ S, 0 < t i)
    (hNonzero : groupedInterval p.gap p.lower p.upper
      (roughBlockScale (fun i => roughAtomScale x (t i)) S) ≠ 0) :
    x.X ^ (p.lower - p.gap / 4) < ∏ i ∈ S, t i ∧ ∏ i ∈ S, t i < x.X ^ (p.upper + p.gap / 4) := by
  obtain ⟨hLo, hHi⟩ := cubeRootDeletionFactor_support p hNonzero
  have hX : 1 < x.X := by linarith [x.two_le]
  rw [← roughBlockScale_rpow_eq_product x t S ht]
  exact ⟨Real.rpow_lt_rpow_of_exponent_lt hX hLo, Real.rpow_lt_rpow_of_exponent_lt hX hHi⟩

/-- The long cofactor window in a genuine marked term imposes the same lower
length used in the short quotient and Type I split. -/
theorem cubeRootMarkedMultiplier_support (x : Scale) (p : CubeRootParameters c)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    {k : ℕ} (I : Finset (Fin k)) (j : Fin k → ℕ) (t : Fin k → ℝ)
    (ht : ∀ i ∈ (univ : Finset (Fin k)) \ I, 0 < t i)
    (hNonzero : cubeRootMarkedMultiplier p mark I j (fun i => roughAtomScale x (t i)) ≠ 0) :
    x.X ^ p.lower < ∏ i ∈ (univ : Finset (Fin k)) \ I, t i := by
  unfold cubeRootMarkedMultiplier at hNonzero
  split_ifs at hNonzero with hMarked
  · have hScale := groupedLowerCut_lt_of_ne_zero p.gap_pos (mul_ne_zero_iff.mp hNonzero).2
    rw [← roughBlockScale_rpow_eq_product x t ((univ : Finset (Fin k)) \ I) ht]
    have hW : p.width = p.upper - p.lower := rfl
    exact Real.rpow_lt_rpow_of_exponent_lt (by linarith [x.two_le])
      (by linarith only [hScale, hW, p.width_bounds.1, p.gap_lt])
  · exact (hNonzero rfl).elim
/-- At sufficiently large scales the rough cutoffs and dyadic factors of two fit inside the dual-height window. -/
theorem CubeRootParameters.eventually_roughPrefix_margins (p : CubeRootParameters c)
    (q : DualHeightParameters) (hδ : q.delta = p.delta) (hσ : q.sigma = p.sigma) :
    let z := p.width - p.gap / 8
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      q.lower ≤ p.lower ∧ p.lower + z ≤ q.upper ∧ 2 * x.X ^ q.lower ≤ x.X ^ p.lower ∧
        2 * x.X ^ p.roughExponent ≤ x.X ^ z ∧ 2 * x.X ^ p.compensationRoughExponent ≤ x.X ^ z := by
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp
    ((tendsto_rpow_atTop (div_pos p.gap_pos (by norm_num : (0 : ℝ) < 8))).eventually_ge_atTop 2)
  refine ⟨max Y 2, le_max_right _ _, fun x hx => ?_⟩
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hTwo := hY x.X ((le_max_left Y 2).trans hx)
  have hLo : q.lower < p.lower - p.gap / 4 := by
    simpa only [DualHeightParameters.lower, hδ, hσ] using p.expandedWindow_inside_bilinear.1
  have hHi : p.upper + p.gap / 4 < q.upper := by
    simpa only [DualHeightParameters.upper, hδ, hσ] using p.expandedWindow_inside_bilinear.2
  have hWidth : p.width = p.upper - p.lower := rfl
  refine ⟨by linarith only [hLo, p.gap_pos], by linarith only [hHi, hWidth, p.gap_pos], ?_, ?_, ?_⟩
  · calc
      _ ≤ x.X ^ (p.gap / 8) * x.X ^ q.lower := mul_le_mul_of_nonneg_right hTwo (Real.rpow_nonneg hX.le _)
      _ = x.X ^ (p.gap / 8 + q.lower) := (Real.rpow_add hX _ _).symm
      _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hLo, p.gap_pos])
  · calc
      _ ≤ x.X ^ (p.gap / 8) * x.X ^ p.compensationRoughExponent :=
        mul_le_mul hTwo (Real.rpow_le_rpow_of_exponent_le hX₁ p.compensationRoughExponent_bounds.1.le)
          (Real.rpow_nonneg hX.le _) (Real.rpow_nonneg hX.le _)
      _ = _ := by rw [← Real.rpow_add hX]; congr 1; unfold CubeRootParameters.compensationRoughExponent; ring
  · calc
      _ ≤ x.X ^ (p.gap / 8) * x.X ^ p.compensationRoughExponent :=
        mul_le_mul_of_nonneg_right hTwo (Real.rpow_nonneg hX.le _)
      _ = _ := by rw [← Real.rpow_add hX]; congr 1; unfold CubeRootParameters.compensationRoughExponent; ring
/-- Split the rough divisor weight across ordered factors on either side of the distinguished prime. -/
theorem cubeRootRoughDivisorWeight_of_ordered_factors (y : ℝ) {d₁ q d₂ : ℕ}
    (hd₁ : 0 < d₁) (hq : q.Prime) (hd₂ : 0 < d₂)
    (hLo : ∀ p ∈ d₁.primeFactors, p < q) (hHi : ∀ p ∈ d₂.primeFactors, q < p) :
    cubeRootRoughDivisorWeight y (d₁ * q * d₂) =
      cubeRootRoughDivisorWeight y d₁ * cubeRootRoughDivisorWeight y q * cubeRootRoughDivisorWeight y d₂ := by
  have hC₁ : d₁.Coprime q := (Nat.disjoint_primeFactors hd₁.ne' hq.ne_zero).mp (by
    rw [hq.primeFactors, Finset.disjoint_singleton_right]
    exact fun h => (lt_irrefl q) (hLo q h))
  have hC₂ : (d₁ * q).Coprime d₂ := (Nat.disjoint_primeFactors (Nat.mul_pos hd₁ hq.pos).ne' hd₂.ne').mp (by
    rw [Nat.primeFactors_mul hd₁.ne' hq.ne_zero, hq.primeFactors, Finset.disjoint_union_left,
      Finset.disjoint_singleton_left]
    exact ⟨Finset.disjoint_left.mpr (fun p hp hp' => (lt_asymm (hLo p hp)) (hHi p hp')),
      fun h => (lt_irrefl q) (hHi q h)⟩)
  have hMul := cubeRootRoughDivisorWeight_isMultiplicative y
  rw [hMul.map_mul_of_coprime hC₂, hMul.map_mul_of_coprime hC₁]

/-- A cofactor that enters only through its product can be collected before
applying the free-quotient split. The retained atom degree is sufficient for
both the omitted logarithm blocks and the marked rough cofactor. -/
theorem cubeRootExpandedRoughSum_eq_long_add_short (x : Scale) {y : ℝ} (hy : 1 ≤ y) (K L a : ℕ)
    (hCut : (x.H0 : ℝ) < y ^ (K + 1)) (weight : ℕ → ℂ) (θ : Circle) :
    (∑ r ∈ Icc 1 (x.H0 / a), ((∑ k ∈ range (K + 1), ((k.factorial : ℝ)⁻¹) *
      ∑ j ∈ roughExponents k K, ∑ b ∈ roughAtomTuples x j r, ∏ i,
        cubeRootEulerPrimePowerWeight y (b i) (j i) : ℝ) : ℂ) * weight r *
      (x.damping (a * r : ℕ) : ℂ) * frequency (↑(a * r : ℕ)) θ) =
    cubeRootLongRoughSum x y L a weight θ + cubeRootShortRoughSum x y L a weight θ := by
  rw [← cubeRootRoughSum_eq_long_add_short]
  unfold cubeRootRoughSum
  refine Finset.sum_congr rfl fun r hr => ?_
  have hrH := (mem_Icc.mp hr).2.trans (Nat.div_le_self x.H0 a)
  rw [← cubeRootRoughWeight_eq_atomTupleExp x hy K r hrH ((Nat.cast_le.mpr hrH).trans_lt hCut)]

/-- Split the actual ordered factors at a specified set of marked labels.
Both orders are retained, including the order chosen by a projected mark. -/
theorem sum_orderedDivisorTuples_split_marks {R : Type*} [AddCommMonoid R] {k r s n : ℕ}
    (I : Finset (Fin k)) (marked : Fin r ≃ ↥I) (cofactor : Fin s ≃ ↥((univ : Finset (Fin k)) \ I))
    (W : (Fin r → ℕ) → (Fin s → ℕ) → R) :
    (∑ t ∈ orderedDivisorTuples k n, W (fun i => t (marked i)) (fun i => t (cofactor i))) =
      ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1,
        ∑ b ∈ orderedDivisorTuples s q.2, W a b := by
  let other : ↥((univ : Finset (Fin k)) \ I) ≃ {i : Fin k // i ∉ I} :=
    Equiv.subtypeEquivRight (fun i => by simp)
  let labels : Fin (r + s) ≃ Fin k :=
    (finSumFinEquiv.symm.trans (Equiv.sumCongr marked (cofactor.trans other))).trans
      (Equiv.sumCompl (fun i : Fin k => i ∈ I))
  have hMarked (i : Fin r) : labels (Fin.castAdd s i) = (marked i : Fin k) := by
    simp [labels, finSumFinEquiv_symm_apply_castAdd]
  have hCofactor (i : Fin s) : labels (Fin.natAdd r i) = (cofactor i : Fin k) := by
    simp [labels, other, finSumFinEquiv_symm_apply_natAdd]
  rw [sum_orderedDivisorTuples_reindex labels (fun t => W (fun i => t (marked i)) (fun i => t (cofactor i))),
    sum_orderedDivisorTuples_add r s n]
  refine Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  change W (fun i => Fin.append a b (labels.symm (marked i)))
    (fun i => Fin.append a b (labels.symm (cofactor i))) = W a b
  have hLeft (i : Fin r) : labels.symm (marked i) = Fin.castAdd s i := by rw [← hMarked i, Equiv.symm_apply_apply]
  have hRight (i : Fin s) : labels.symm (cofactor i) = Fin.natAdd r i := by rw [← hCofactor i, Equiv.symm_apply_apply]
  simp_rw [hLeft, hRight, Fin.append_left, Fin.append_right]

/-- Summing over all marked label sets and over every order of the marked labels leaves just the factorial of the cofactor. -/
theorem sum_orderedDivisorTuples_mark_factorial (r s n : ℕ)
    (W : (Fin r → ℕ) → ℕ → ℝ) (U : ℕ → ℝ) :
    (((r + s).factorial : ℝ)⁻¹) *
      (∑ I ∈ (univ : Finset (Fin (r + s))).powersetCard r, ∑ e : Fin r ≃ ↥I,
        ∑ t ∈ orderedDivisorTuples (r + s) n,
          W (fun i => t (e i)) (∏ j ∈ (univ : Finset (Fin (r + s))) \ I, t j) *
            ∏ j ∈ (univ : Finset (Fin (r + s))) \ I, U (t j)) =
    ((s.factorial : ℝ)⁻¹) * ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1,
      ∑ b ∈ orderedDivisorTuples s q.2, W a q.2 * ∏ j, U (b j) := by
  let K := r + s
  let H := ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1,
    ∑ b ∈ orderedDivisorTuples s q.2, W a q.2 * ∏ j, U (b j)
  let M := (univ : Finset (Fin K)).powersetCard r
  have hInner (I : Finset (Fin K)) (hI : I ∈ M) (e : Fin r ≃ ↥I) :
      (∑ t ∈ orderedDivisorTuples K n, W (fun i => t (e i)) (∏ j ∈ (univ : Finset (Fin K)) \ I, t j) *
        ∏ j ∈ (univ : Finset (Fin K)) \ I, U (t j)) = H := by
    let J := (univ : Finset (Fin K)) \ I
    have hIcard : I.card = r := (Finset.mem_powersetCard.mp hI).2
    have hCard : J.card = s := by
      have h := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ I)
      change J.card + I.card = (univ : Finset (Fin K)).card at h
      simp only [hIcard, Finset.card_univ, Fintype.card_fin, K] at h
      omega
    let f : Fin s ≃ ↥J := (finCongr hCard.symm).trans J.equivFin.symm
    have hProd {R : Type} [CommMonoid R] (h : Fin K → R) :
        (∏ j : Fin s, h (f j)) = ∏ j ∈ J, h j :=
      (f.prod_comp (fun j : ↥J => h j)).trans (Finset.prod_coe_sort J h)
    change (∑ t ∈ orderedDivisorTuples K n, W (fun i => t (e i)) (∏ j ∈ J, t j) * ∏ j ∈ J, U (t j)) = H
    have hSum : (∑ t ∈ orderedDivisorTuples K n, W (fun i => t (e i)) (∏ j ∈ J, t j) *
        ∏ j ∈ J, U (t j)) = ∑ t ∈ orderedDivisorTuples K n,
          W (fun i => t (e i)) (∏ j : Fin s, t (f j)) * ∏ j : Fin s, U (t (f j)) := by
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [hProd t, hProd (fun j => U (t j))]
    rw [hSum]
    rw [sum_orderedDivisorTuples_split_marks I e f (fun a b => W a (∏ j, b j) * ∏ j, U (b j))]
    refine Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun a _ =>
      Finset.sum_congr rfl fun b hb => ?_
    rw [(mem_orderedDivisorTuples.mp hb).2]
  have hTotal (I : Finset (Fin K)) (hI : I ∈ M) :
      (∑ e : Fin r ≃ ↥I, ∑ t ∈ orderedDivisorTuples K n,
        W (fun i => t (e i)) (∏ j ∈ (univ : Finset (Fin K)) \ I, t j) *
          ∏ j ∈ (univ : Finset (Fin K)) \ I, U (t j)) = (r.factorial : ℝ) * H := by
    have hIcard : I.card = r := (Finset.mem_powersetCard.mp hI).2
    let e : Fin r ≃ ↥I := (finCongr hIcard.symm).trans I.equivFin.symm
    have hCount : Fintype.card (Fin r ≃ ↥I) = r.factorial := by
      simpa only [Fintype.card_fin] using Fintype.card_equiv e
    simp only [hInner I hI, Finset.sum_const, Finset.card_univ, hCount, nsmul_eq_mul]
  have hCard : M.card = K.choose r := by simp [M]
  change ((K.factorial : ℝ)⁻¹) * (∑ I ∈ M, _) = (s.factorial : ℝ)⁻¹ * H
  calc
    _ = ((K.factorial : ℝ)⁻¹) * ((K.choose r : ℝ) * ((r.factorial : ℝ) * H)) := by
      congr 1
      calc
        _ = ∑ _I ∈ M, (r.factorial : ℝ) * H := Finset.sum_congr rfl hTotal
        _ = _ := by rw [Finset.sum_const, hCard, nsmul_eq_mul]
    _ = _ := by
      have hChoose : K.choose r * r.factorial * s.factorial = K.factorial := by
        have h := Nat.choose_mul_factorial_mul_factorial (n := K) (k := r) (by dsimp [K]; omega)
        have hSub : K - r = s := by dsimp [K]; omega
        simpa only [hSub] using h
      have hChooseR : (K.choose r : ℝ) * (r.factorial : ℝ) * (s.factorial : ℝ) = (K.factorial : ℝ) := by
        exact_mod_cast hChoose
      have hS : (s.factorial : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
      have hK : (K.factorial : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
      field_simp
      rw [← hChooseR]
      ring

/-- Collect the cofactor of the projected marked weight after summing over
all selections and orders of the marked labels. -/
theorem sum_markedLabels_collect_roughCofactor {y : ℝ} (hy : 1 ≤ y) (r K n : ℕ)
    (hCut : (n : ℝ) < y ^ (K + 1)) (W : (Fin r → ℕ) → ℕ → ℝ) :
    (∑ s ∈ range (K + 1), (((r + s).factorial : ℝ)⁻¹) *
      (∑ I ∈ (univ : Finset (Fin (r + s))).powersetCard r, ∑ e : Fin r ≃ ↥I,
        ∑ t ∈ orderedDivisorTuples (r + s) n,
          W (fun i => t (e i)) (∏ j ∈ (univ : Finset (Fin (r + s))) \ I, t j) *
            ∏ j ∈ (univ : Finset (Fin (r + s))) \ I, cubeRootEulerAtom y (t j))) =
    ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1, W a q.2 * cubeRootRoughWeight y q.2 := by
  rw [← sum_orderedDivisorTuples_collect_roughCofactor hy r K n hCut W]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [sum_orderedDivisorTuples_mark_factorial]
  congr 1
  rw [sum_orderedDivisorTuples_add r s n]
  refine Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b hb => ?_
  simp only [Fin.append_left, Fin.append_right, (mem_orderedDivisorTuples.mp hb).2]

/-- Combine the Euler cutoff error and the two actual omitted terms of the
comparison logarithm on the same set of sampling points. -/
theorem cubeRootLogDifference_hasDualHeightMeanSaving (p : DualHeightParameters) (r : CubeRootParameters c)
    (hBlocks : HasDualHeightMeanSaving p (fun x θ => cubeRootLogSumOfMultiplier x r
      (fun _ t => cubeRootLongBlockOmissionMultiplier r t) θ))
    (hDeletion : HasDualHeightMeanSaving p (fun x θ => cubeRootLogSumOfMultiplier x r
      (fun _ t => cubeRootDeletionOmissionMultiplier r t) θ)) :
    HasDualHeightMeanSaving p (mangoldtSignal.sub (cubeRootLogSignal r)).value := by
  obtain ⟨Y, _, hOmitted⟩ := eventually_cubeRootUncutLogSum_sub_eq_omissions r
  have hEuler := hasDualHeightMeanSaving_mangoldt_sub_cubeRootUncutLog r p
  refine (hEuler.add (hBlocks.add hDeletion)).congr_eventually ⟨Y, fun x hx θ => ?_⟩
  rw [← hOmitted x hx θ]
  change (smoothedMangoldt x θ - cubeRootUncutLogSum x r θ) +
      (cubeRootUncutLogSum x r θ - cubeRootLogSum x r θ) = smoothedMangoldt x θ - cubeRootLogSum x r θ
  abel
/-- Marked arithmetic coefficient with an independently specified deletion weight on the whole tuple. -/
def cubeRootMarkedCoefficientOfDeletion (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    (deletion : ∀ k : ℕ, (Fin k → ℝ) → ℝ) (n : ℕ) : ℝ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ roughAtomTuples x j n,
    ∑ I ∈ groupedMarkSets k .compensation,
      let t (i : Fin k) : ℝ := (a i ^ j i : ℕ)
      let θ (i : Fin k) := roughAtomScale x (t i)
      let m := ∏ i, t i
      Real.log m * x.damping m * roughProductWindow x m * deletion k θ / (k.factorial : ℝ) *
        cubeRootMarkedMultiplier p mark I j θ *
          ∏ i, cubeRootEulerPrimePowerWeight (cubeRootMarkedCutoff x p z I i) (a i) (j i)
/-- Total omitted weight from the selected deletion blocks, including their interval cutoffs. -/
def cubeRootDeletionOmissionWeight (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) : ℝ :=
  (((deletionOmissionWeights p θ).map (fun t =>
    groupedInterval p.gap p.lower p.upper (roughBlockScale θ t.1) * t.2)).sum)
/-- Recover the marked coefficient by subtracting the omitted deletion contribution from the unrestricted marked sum. -/
theorem cubeRootMarkedCoefficient_eq_raw_sub_omissions (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) (n : ℕ) :
    cubeRootMarkedCoefficient x p z mark n = cubeRootMarkedCoefficientOfDeletion x p z mark (fun _ _ => 1) n -
      cubeRootMarkedCoefficientOfDeletion x p z mark (fun _ θ => cubeRootDeletionOmissionWeight p θ) n := by
  unfold cubeRootMarkedCoefficient cubeRootMarkedCoefficientOfDeletion
  simp only [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun a _ =>
    Finset.sum_congr rfl fun I _ => ?_
  let t (i : Fin k) : ℝ := (a i ^ j i : ℕ)
  let θ (i : Fin k) := roughAtomScale x (t i)
  let m := ∏ i, t i
  let f := Real.log m * x.damping m * roughProductWindow x m
  have hDelete : cubeRootDeletionOmissionWeight p θ = 1 - cubeRootDeletionProduct p θ :=
    deletionOmissionWeights_sum_eq_one_sub p θ
  unfold cubeRootMarkedTupleWeight cubeRootTupleBaseWeight
  change f * cubeRootDeletionProduct p θ / (k.factorial : ℝ) *
      cubeRootMarkedMultiplier p mark I j θ * _ = _
  rw [hDelete]
  ring
/-- Finite exponential sum with the marked coefficient and a specified deletion weight. -/
def cubeRootMarkedSumOfDeletion (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    (deletion : ∀ k : ℕ, (Fin k → ℝ) → ℝ) (θ : Circle) : ℂ :=
  ∑ n ∈ Icc 1 x.H0, (cubeRootMarkedCoefficientOfDeletion x p z mark deletion n : ℂ) * frequency n θ

/-- Apply the same sample average to the marked rough sum and the subset
products removed by its deletion window. -/
theorem cubeRootMarked_hasDualHeightMeanSaving_of_raw_and_omissions
    (p : DualHeightParameters) (r : CubeRootParameters c) (z : ℝ)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    (hRaw : HasDualHeightMeanSaving p (fun x θ => cubeRootMarkedSumOfDeletion x r z mark (fun _ _ => 1) θ))
    (hOmit : HasDualHeightMeanSaving p (fun x θ => cubeRootMarkedSumOfDeletion x r z mark
      (fun _ t => cubeRootDeletionOmissionWeight r t) θ)) :
    HasDualHeightMeanSaving p (fun x θ => ∑ n ∈ Icc 1 x.H0,
      (cubeRootMarkedCoefficient x r z mark n : ℂ) * frequency n θ) := by
  refine (hRaw.sub hOmit).congr (fun x θ => ?_)
  unfold cubeRootMarkedSumOfDeletion
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [← sub_mul, ← Complex.ofReal_sub, cubeRootMarkedCoefficient_eq_raw_sub_omissions]

namespace CubeRootComparison

variable {ι κ : Type*}
/-- Mean savings for the long-block and deletion omissions imply two-height exclusion for the sum and difference signals. -/
theorem mainExclusion_of_logOmissions (m : CubeRootComparison ι κ) (p : DualHeightParameters)
    (r : CubeRootParameters c) (hValue : ∀ x θ, m.comparisonSignal.value x θ = cubeRootLogSum x r θ)
    (hBlocks : HasDualHeightMeanSaving p (fun x θ => cubeRootLogSumOfMultiplier x r
      (fun _ t => cubeRootLongBlockOmissionMultiplier r t) θ))
    (hDeletion : HasDualHeightMeanSaving p (fun x θ => cubeRootLogSumOfMultiplier x r
      (fun _ t => cubeRootDeletionOmissionMultiplier r t) θ)) :
    HasDualHeightExclusion p (mangoldtSignal.sub m.comparisonSignal) (mangoldtSignal.add m.comparisonSignal) := by
  have hMain := cubeRootLogDifference_hasDualHeightMeanSaving p r hBlocks hDeletion
  exact (hMain.congr (fun x θ => by simp [ArcSignal.sub, cubeRootLogSignal, hValue])).excludes _

/-- Mean savings for the positive and negative compensation signals give two-height
exclusion for every selected cross pair, including the two boundary pairs. -/
theorem crossExclusion_of_compensation (m : CubeRootComparison ι κ) (p : DualHeightParameters)
    (hPos : ∀ i ∈ m.positiveModes, HasDualHeightMeanSaving p (m.positiveCompensation i).value)
    (hNeg : ∀ j ∈ m.negativeModes, HasDualHeightMeanSaving p (m.negativeCompensation j).value) :
    ∀ k ∈ m.crossIndices, HasDualHeightExclusion p (m.crossFactors k).1 (m.crossFactors k).2 := by
  classical
  intro k hk
  rcases k with ⟨i, j⟩ | b
  · have hij : (i, j) ∈ m.positiveModes ×ˢ m.negativeModes := by
      simpa only [crossIndices, inl_mem_disjSum] using hk
    obtain ⟨hi, hj⟩ := mem_product.mp hij
    simp only [crossFactors, crossPair]
    split_ifs
    · exact (hPos i hi).excludes _
    · exact (hNeg j hj).excludes _
  · cases b
    · exact (HasDualHeightMeanSaving.finsetSum m.positiveModes (fun i => (m.positiveCompensation i).value) hPos).excludes _
    · exact (HasDualHeightMeanSaving.finsetSum m.negativeModes (fun j => (m.negativeCompensation j).value) hNeg).excludes _

end CubeRootComparison

end LeanGoldbach
