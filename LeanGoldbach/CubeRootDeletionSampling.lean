/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootTupleSampling

/-! The subset products omitted by the deletion window. -/

noncomputable section

open Finset

namespace LeanGoldbach

variable {c : CubeRootCase}
/-- Nonempty collections of nonempty coordinate subsets used in deletion inclusion–exclusion. -/
def cubeRootDeletionCollections (k : ℕ) : Finset (Finset (Finset (Fin k))) :=
  (((univ : Finset (Fin k)).powerset.erase ∅).powerset.erase ∅)
/-- Expand the weight omitted by deletion as a signed finite sum of products of interval cutoffs. -/
theorem cubeRootDeletionOmissionWeight_eq_finiteProducts (p : CubeRootParameters c)
    {k : ℕ} (t : Fin k → ℝ) :
    cubeRootDeletionOmissionWeight p t = ∑ J ∈ cubeRootDeletionCollections k,
      -((-1 : ℝ) ^ J.card) * ∏ S ∈ J, groupedInterval p.gap p.lower p.upper (roughBlockScale t S) := by
  rw [cubeRootDeletionOmissionWeight, deletionOmissionWeights_sum_eq_one_sub, cubeRootDeletionProduct,
    one_sub_prod_one_sub_eq_sum_nonempty_powerset]
  rfl
/-- A block of normalized logarithms of positive natural coordinates equals the normalized log of the block product. -/
theorem roughBlockScale_eq_natProduct (x : Scale) {k : ℕ} (t : Fin k → ℕ) (S : Finset (Fin k))
    (ht : ∀ i, 0 < t i) :
    roughBlockScale (fun i => roughAtomScale x (t i)) S = roughAtomScale x ((∏ i ∈ S, t i : ℕ) : ℝ) := by
  unfold roughBlockScale roughAtomScale
  rw [← Finset.sum_div, Nat.cast_prod, Real.log_prod (fun i _ => Nat.cast_ne_zero.mpr (ht i).ne')]
/-- The normalized logarithmic scale is nondecreasing on the natural numbers, including zero. -/
theorem monotone_roughAtomScale_nat (x : Scale) : Monotone (fun n : ℕ => roughAtomScale x n) := by
  intro m n h
  unfold roughAtomScale
  apply div_le_div_of_nonneg_right _ (Real.log_nonneg (one_le_two.trans x.two_le))
  by_cases hm : m = 0
  · simpa only [hm, Nat.cast_zero, Real.log_zero] using Real.log_natCast_nonneg n
  · exact Real.log_le_log (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hm)) (Nat.cast_le.mpr h)
/-- The smoothed lower transition is monotone in its log-coordinate argument. -/
theorem monotone_groupedLowerCut (p : CubeRootParameters c) (b : ℝ) :
    Monotone (groupedLowerCut p.gap b) := by
  intro u v huv
  have hGap : 0 ≤ p.gap / 8 := by linarith only [p.gap_pos]
  exact Real.smoothTransition.monotone (div_le_div_of_nonneg_right (sub_le_sub_right huv _) hGap)
/-- At large scales a nonzero deletion factor places the block product in the window required for dual-height sampling. -/
private theorem eventually_window_support_of_deletion (s : DualHeightParameters) (p : CubeRootParameters c)
    (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ {k : ℕ} (t : Fin k → ℕ) (S : Finset (Fin k)),
      (∀ i, 0 < t i) →
      groupedInterval p.gap p.lower p.upper (roughBlockScale (fun i => roughAtomScale x (t i)) S) ≠ 0 →
      2 * x.X ^ s.lower ≤ ((∏ i ∈ S, t i : ℕ) : ℝ) ∧
        ((∏ i ∈ S, t i : ℕ) : ℝ) ≤ x.X ^ s.upper := by
  have hGap : 0 < p.gap / 8 := div_pos p.gap_pos (by norm_num)
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp ((tendsto_rpow_atTop hGap).eventually_ge_atTop 2)
  refine ⟨max Y 2, le_max_right _ _, fun x hx k t S hPos hNZ => ?_⟩
  have hX₁ : 1 ≤ x.X := one_le_two.trans x.two_le
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hLo : p.gap / 8 + s.lower ≤ p.lower - p.gap / 4 := by
    unfold DualHeightParameters.lower
    rw [hδ, hσ]
    unfold CubeRootParameters.delta CubeRootParameters.sigma CubeRootParameters.lower
    linarith only [p.gap_pos]
  have hHi : p.upper + p.gap / 4 ≤ s.upper := by
    simpa only [DualHeightParameters.upper, hδ, hσ] using p.expandedWindow_inside_bilinear.2.le
  obtain ⟨hA, hB⟩ := cubeRootDeletionFactor_support_product x p (fun i => (t i : ℝ)) S
    (fun i _ => Nat.cast_pos.mpr (hPos i)) hNZ
  simp only [← Nat.cast_prod] at hA hB
  refine ⟨?_, hB.le.trans (Real.rpow_le_rpow_of_exponent_le hX₁ hHi)⟩
  calc
    _ ≤ x.X ^ (p.gap / 8) * x.X ^ s.lower := mul_le_mul_of_nonneg_right
      (hY x.X ((le_max_left Y 2).trans hx)) (Real.rpow_nonneg hX.le _)
    _ = x.X ^ (p.gap / 8 + s.lower) := (Real.rpow_add hX _ _).symm
    _ ≤ x.X ^ (p.lower - p.gap / 4) := Real.rpow_le_rpow_of_exponent_le hX₁ hLo
    _ ≤ _ := hA.le
/-- One of the two monotone gates at the lower or upper end of a deletion interval. -/
private def deletionMonomialGate (p : CubeRootParameters c) (x : Scale) (lower : Bool) (n : ℕ) : ℝ :=
  if lower then groupedLowerCut p.gap p.lower (roughAtomScale x n)
    else groupedLowerCut p.gap (-p.upper) (-roughAtomScale x n)

set_option maxHeartbeats 650000 in
/-- A deletion monomial controls the bilinear split even with an additional
separated weight and fixed monotone gates. -/
theorem hasDualHeightMeanSaving_deletionMonomial_of_separated {k : ℕ} {ι : Type} (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) (J : Finset (Finset (Fin k))) (hJ : J.Nonempty)
    (I : Finset ι) (block : ι → Finset (Fin k)) (a : Scale → Fin k → ℕ → ℂ) (W : Scale → ι → ℕ → ℝ)
    (hA : ∀ x i n, ‖a x i n‖ ≤ 1)
    (hMono : ∀ x i, i ∈ I → Monotone (W x i) ∨ Antitone (W x i))
    (hW : ∀ x i, i ∈ I → ∀ n, W x i n ∈ Set.Icc 0 1)
    (extra : Scale → (Fin k → ℕ) → ℂ) {A : ℝ}
    (hExtra : ∀ S ∈ J, ∀ x, ∃ E : FiniteBilinearWeight (oneSideAtomTuples x.H0 S)
      (oneSideAtomTuples x.H0 (univ \ S)) (fun l r => extra x (fun i => l i * r i)), E.amplitudeSum ≤ A) :
    HasDualHeightMeanSaving s (fun x θ => sampledAtomWindowSum x (a x) (fun t =>
      (∏ S ∈ J, (groupedInterval p.gap p.lower p.upper
        (roughBlockScale (fun i => roughAtomScale x (t i)) S) : ℂ)) *
      (∏ j ∈ I, (W x j (∏ i ∈ block j, t i) : ℂ)) * extra x t) θ) := by
  classical
  obtain ⟨S, hS⟩ := hJ
  let K := (J ×ˢ (univ : Finset Bool)).disjSum I
  let B : ((Finset (Fin k) × Bool) ⊕ ι) → Finset (Fin k) := Sum.elim Prod.fst block
  let G (x : Scale) : ((Finset (Fin k) × Bool) ⊕ ι) → ℕ → ℝ :=
    Sum.elim (fun j => deletionMonomialGate p x j.2) (W x)
  have hGateMono (x : Scale) (i : (Finset (Fin k) × Bool) ⊕ ι) (hi : i ∈ K) :
      Monotone (G x i) ∨ Antitone (G x i) := by
    rcases i with ⟨T, ⟨⟩⟩ | i
    · exact Or.inr ((monotone_groupedLowerCut p (-p.upper)).comp_antitone (monotone_roughAtomScale_nat x).neg)
    · exact Or.inl ((monotone_groupedLowerCut p p.lower).comp (monotone_roughAtomScale_nat x))
    · exact hMono x i (inr_mem_disjSum.mp hi)
  have hGateRange (x : Scale) (i : (Finset (Fin k) × Bool) ⊕ ι) (hi : i ∈ K) (n : ℕ) :
      G x i n ∈ Set.Icc 0 1 := by
    rcases i with ⟨T, ⟨⟩⟩ | i
    · exact ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩
    · exact ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩
    · exact hW x i (inr_mem_disjSum.mp hi) n
  have hEq (x : Scale) (t : Fin k → ℕ) (ht : ∀ i, 0 < t i) :
      (∏ j ∈ K, (G x j (∏ i ∈ B j, t i) : ℂ)) =
        (∏ T ∈ J, (groupedInterval p.gap p.lower p.upper
          (roughBlockScale (fun i => roughAtomScale x (t i)) T) : ℂ)) *
        ∏ j ∈ I, (W x j (∏ i ∈ block j, t i) : ℂ) := by
    rw [Finset.prod_disjSum, Finset.prod_product]
    congr 1
    refine Finset.prod_congr rfl fun T _ => ?_
    rw [Fintype.prod_bool, groupedInterval, Complex.ofReal_mul, roughBlockScale_eq_natProduct x t T ht]
    simp only [B, G, Sum.elim_inl, deletionMonomialGate, Bool.false_eq_true, ite_false, ite_true]
  have hWindow : ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ t : Fin k → ℕ,
      (∀ i, 0 < t i) → (∏ i, t i) ≤ x.H0 →
      (∏ j ∈ K, (G x j (∏ i ∈ B j, t i) : ℂ)) ≠ 0 →
      2 * x.X ^ s.lower ≤ ((∏ i ∈ S, t i : ℕ) : ℝ) ∧ ((∏ i ∈ S, t i : ℕ) : ℝ) ≤ x.X ^ s.upper := by
    obtain ⟨Y, hY, hBounds⟩ := eventually_window_support_of_deletion s p hδ hσ
    refine ⟨Y, hY, fun x hx t hPos _ hNZ => hBounds x hx t S hPos ?_⟩
    intro h
    exact hNZ (by rw [hEq x t hPos, Finset.prod_eq_zero hS (by rw [h, Complex.ofReal_zero]), zero_mul])
  have hMean := hasDualHeightMeanSaving_sampledAtomWindows_of_separated s hBilinear S K B a G hA hGateMono
    hGateRange extra (hExtra S hS) hWindow
  exact hMean.congr fun x θ => Finset.sum_congr rfl fun t ht => by
    have hPos (i : Fin k) : 0 < t i := (mem_Icc.mp (Fintype.mem_piFinset.mp (mem_filter.mp ht).1 i)).1
    dsimp only
    rw [hEq x t hPos]

/-- The deletion monomial estimate with only monotone subproduct gates. -/
theorem hasDualHeightMeanSaving_deletionMonomial {k : ℕ} {ι : Type} (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) (J : Finset (Finset (Fin k))) (hJ : J.Nonempty)
    (I : Finset ι) (block : ι → Finset (Fin k)) (a : Scale → Fin k → ℕ → ℂ) (W : Scale → ι → ℕ → ℝ)
    (hA : ∀ x i n, ‖a x i n‖ ≤ 1)
    (hMono : ∀ x i, i ∈ I → Monotone (W x i) ∨ Antitone (W x i))
    (hW : ∀ x i, i ∈ I → ∀ n, W x i n ∈ Set.Icc 0 1) :
    HasDualHeightMeanSaving s (fun x θ => sampledAtomWindowSum x (a x) (fun t =>
      (∏ S ∈ J, (groupedInterval p.gap p.lower p.upper
        (roughBlockScale (fun i => roughAtomScale x (t i)) S) : ℂ)) *
      ∏ j ∈ I, (W x j (∏ i ∈ block j, t i) : ℂ)) θ) := by
  simpa only [mul_one] using
    (hasDualHeightMeanSaving_deletionMonomial_of_separated s p hδ hσ hBilinear J hJ I block a W hA hMono hW
      (fun _ _ => 1) (A := 1) (fun _ _ _ => ⟨FiniteBilinearWeight.one _ _, by simp⟩))
/-- The complex norm of a rough Euler atom is at most one. -/
theorem norm_cubeRootEulerAtom_le_one (y : ℝ) (n : ℕ) : ‖(cubeRootEulerAtom y n : ℂ)‖ ≤ 1 := by
  by_cases h : IsPrimePow n
  · obtain ⟨p, j, hp, hj, rfl⟩ := (isPrimePow_nat_iff _).mp h
    rw [cubeRootEulerAtom_prime_pow y hp hj, Complex.norm_real,
      Real.norm_of_nonneg (cubeRootEulerPrimePowerWeight_nonneg _ _ _)]
    exact cubeRootEulerPrimePowerWeight_le_one y p hj
  · simp [cubeRootEulerAtom, h]

set_option maxHeartbeats 650000 in
/-- Read the actual tuple multiplier as a product-coordinate weight before
the finite sample expansion, with the same real atom and factorial factors. -/
theorem cubeRootLogSumOfMultiplier_eq_sampledAtomWindowSums (x : Scale) (p : CubeRootParameters c)
    (multiplier : ∀ k : ℕ, (Fin k → ℝ) → ℝ)
    (hCut : (x.H0 : ℝ) < (x.X ^ p.roughExponent) ^ (groupedMaxAtoms + 1)) (θ : Circle) :
    cubeRootLogSumOfMultiplier x p multiplier θ = ∑ k ∈ Icc 1 groupedMaxAtoms,
      (k.factorial : ℂ)⁻¹ * sampledAtomWindowSum x (fun _ n => cubeRootEulerAtom (x.X ^ p.roughExponent) n)
        (fun t => multiplier k (fun i => roughAtomScale x (t i))) θ := by
  let A (n : ℕ) := cubeRootEulerAtom (x.X ^ p.roughExponent) n
  let W (k n : ℕ) (t : Fin k → ℕ) := Real.log n * x.damping n * roughProductWindow x n *
    multiplier k (fun i => roughAtomScale x (t i)) / (k.factorial : ℝ)
  let F (k : ℕ) (t : Fin k → ℕ) :=
    let n := ∏ i, t i
    (((W k n t * ∏ i, A (t i)) : ℝ) : ℂ) * frequency n θ
  have hY : 1 ≤ x.X ^ p.roughExponent := Real.one_le_rpow (one_le_two.trans x.two_le) p.roughExponent_pos.le
  unfold cubeRootLogSumOfMultiplier cubeRootLogCoefficientOfMultiplier
  calc
    _ = ∑ n ∈ Icc 1 x.H0, ∑ k ∈ Icc 1 groupedMaxAtoms,
        ((∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ roughAtomTuples x j n,
          W k n (fun i => a i ^ j i) * ∏ i,
            cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i) : ℝ) : ℂ) * frequency n θ := by
      refine Finset.sum_congr rfl fun n _ => ?_
      rw [Complex.ofReal_sum, Finset.sum_mul]
    _ = ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ n ∈ Icc 1 x.H0,
        ((∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ roughAtomTuples x j n,
          W k n (fun i => a i ^ j i) * ∏ i,
            cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i) : ℝ) : ℂ) * frequency n θ := Finset.sum_comm
    _ = ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ n ∈ Icc 1 x.H0, ∑ t ∈ orderedDivisorTuples k n, F k t := by
      refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun n hn => ?_
      have hN := (mem_Icc.mp hn).2
      rw [← sum_orderedDivisorTuples_eq_roughAtomTuples x hY groupedMaxAtoms k n hN
        ((Nat.cast_le.mpr hN).trans_lt hCut) (fun _ => x.X ^ p.roughExponent) (fun _ => le_rfl) (W k n),
        Complex.ofReal_sum, Finset.sum_mul]
      exact Finset.sum_congr rfl fun t ht => by simp only [F, A, (mem_orderedDivisorTuples.mp ht).2]
    _ = ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ t ∈ sampledAtomTuples k x.H0, F k t :=
      Finset.sum_congr rfl fun k _ => sum_orderedDivisorTuples_eq_sampledAtomTuples k x.H0 (F k)
    _ = _ := by
      refine Finset.sum_congr rfl fun k _ => ?_
      unfold sampledAtomWindowSum
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun t _ => ?_
      simp only [F, W, A, div_eq_mul_inv, Complex.ofReal_mul, Complex.ofReal_inv, Complex.ofReal_natCast,
        Complex.ofReal_prod]
      ring
/-- The block window evaluated at the normalized logarithm is nonincreasing on the natural numbers. -/
theorem antitone_cubeRootBlockWindow_nat (x : Scale) (p : CubeRootParameters c) :
    Antitone (fun n : ℕ => cubeRootBlockWindow p (roughAtomScale x n)) := by
  intro m n hmn
  unfold cubeRootBlockWindow
  exact Real.smoothTransition.monotone (div_le_div_of_nonneg_right
    (sub_le_sub_left (monotone_roughAtomScale_nat x hmn) _) (by linarith [p.width_bounds.1]))
/-- Product of the deletion interval factors and partition-block windows in one sampled monomial. -/
private def deletionSampledWeight (x : Scale) (p : CubeRootParameters c) {k : ℕ}
    (P : Finpartition (univ : Finset (Fin k))) (J : Finset (Finset (Fin k))) (t : Fin k → ℕ) : ℂ :=
  (∏ S ∈ J, (groupedInterval p.gap p.lower p.upper (roughBlockScale (fun i => roughAtomScale x (t i)) S) : ℂ)) *
    ∏ B ∈ P.parts, (cubeRootBlockWindow p (roughAtomScale x ((∏ i ∈ B, t i : ℕ) : ℝ)) : ℂ)

set_option maxHeartbeats 650000 in
/-- The actual deletion-window part of the comparison logarithm has small
sample mean, uniformly for each allowed endpoint case. -/
theorem hasDualHeightMeanSaving_cubeRootLogDeletionOmission (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) :
    HasDualHeightMeanSaving s (fun x θ => cubeRootLogSumOfMultiplier x p
      (fun _ t => cubeRootDeletionOmissionMultiplier p t) θ) := by
  classical
  let A (x : Scale) (k : ℕ) (_ : Fin k) (n : ℕ) : ℂ := cubeRootEulerAtom (x.X ^ p.roughExponent) n
  let C (k : ℕ) (P : Finpartition (univ : Finset (Fin k))) (J : Finset (Finset (Fin k))) : ℂ :=
    ((-1 : ℝ) ^ (P.parts.card - 1) * ((P.parts.card - 1).factorial : ℝ)) * (-((-1 : ℝ) ^ J.card))
  have hMonomial (k : ℕ) (P : Finpartition (univ : Finset (Fin k))) (J : Finset (Finset (Fin k)))
      (hJ : J ∈ cubeRootDeletionCollections k) : HasDualHeightMeanSaving s
        (fun x θ => sampledAtomWindowSum x (A x k) (deletionSampledWeight x p P J) θ) := by
    have hJ₀ : J.Nonempty := Finset.nonempty_iff_ne_empty.mpr (mem_erase.mp hJ).1
    exact hasDualHeightMeanSaving_deletionMonomial s p hδ hσ hBilinear J hJ₀ P.parts id (fun x => A x k)
      (fun x _ n => cubeRootBlockWindow p (roughAtomScale x n))
      (fun x _ n => norm_cubeRootEulerAtom_le_one _ n) (fun x _ _ => Or.inr (antitone_cubeRootBlockWindow_nat x p))
      (fun _ _ _ _ => ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩)
  have hShell (k : ℕ) : HasDualHeightMeanSaving s (fun x θ =>
      ∑ P : Finpartition (univ : Finset (Fin k)), ∑ J ∈ cubeRootDeletionCollections k,
        C k P J * sampledAtomWindowSum x (A x k) (deletionSampledWeight x p P J) θ) := by
    apply HasDualHeightMeanSaving.finsetSum
    intro P _
    apply HasDualHeightMeanSaving.finsetSum
    intro J hJ
    exact (hMonomial k P J hJ).const_mul (C k P J)
  have hSums := HasDualHeightMeanSaving.finsetSum (Icc 1 groupedMaxAtoms)
    (fun k x θ => (k.factorial : ℂ)⁻¹ * ∑ P : Finpartition (univ : Finset (Fin k)),
      ∑ J ∈ cubeRootDeletionCollections k,
        C k P J * sampledAtomWindowSum x (A x k) (deletionSampledWeight x p P J) θ)
    (fun k _ => (hShell k).const_mul _)
  obtain ⟨Y, _, hCut⟩ := p.eventually_H0_lt_roughPower le_rfl
  refine hSums.congr_eventually ⟨Y, fun x hx θ => ?_⟩
  rw [cubeRootLogSumOfMultiplier_eq_sampledAtomWindowSums x p _ (hCut x hx)]
  refine Finset.sum_congr rfl fun k _ => congrArg (fun w : ℂ => (k.factorial : ℂ)⁻¹ * w) ?_
  simp_rw [← sampledAtomWindowSum_const_mul, ← sampledAtomWindowSum_sum]
  refine Finset.sum_congr rfl fun t ht => ?_
  have hPos (i : Fin k) : 0 < t i := (mem_Icc.mp (Fintype.mem_piFinset.mp (mem_filter.mp ht).1 i)).1
  let a (i : Fin k) := roughAtomScale x (t i : ℝ)
  have hWeights : (∑ P : Finpartition (univ : Finset (Fin k)), ∑ J ∈ cubeRootDeletionCollections k,
      C k P J * deletionSampledWeight x p P J t) = (cubeRootDeletionOmissionMultiplier p a : ℂ) := by
    change _ = ((cubeRootDeletionOmissionWeight p a * roughPartitionMultiplier a (cubeRootBlockWindow p) : ℝ) : ℂ)
    let M (P : Finpartition (univ : Finset (Fin k))) : ℂ :=
      (((-1 : ℝ) ^ (P.parts.card - 1) * ((P.parts.card - 1).factorial : ℝ)) *
        ∏ B ∈ P.parts, cubeRootBlockWindow p (roughBlockScale a B) : ℝ)
    let D (J : Finset (Finset (Fin k))) : ℂ :=
      (-((-1 : ℝ) ^ J.card) * ∏ S ∈ J, groupedInterval p.gap p.lower p.upper (roughBlockScale a S) : ℝ)
    calc
      _ = ∑ P : Finpartition (univ : Finset (Fin k)), ∑ J ∈ cubeRootDeletionCollections k, M P * D J := by
        refine Finset.sum_congr rfl fun P _ => Finset.sum_congr rfl fun J _ => ?_
        have hBlock : (∏ B ∈ P.parts, (cubeRootBlockWindow p (roughAtomScale x ((∏ i ∈ B, t i : ℕ) : ℝ)) : ℂ)) =
            ∏ B ∈ P.parts, (cubeRootBlockWindow p (roughBlockScale a B) : ℂ) :=
          Finset.prod_congr rfl fun B _ => by
            rw [show roughBlockScale a B = _ from roughBlockScale_eq_natProduct x t B hPos]
        simp only [M, D, C, deletionSampledWeight, hBlock, a, Complex.ofReal_mul, Complex.ofReal_prod,
          Complex.ofReal_pow, Complex.ofReal_neg]
        ring
      _ = (∑ P, M P) * ∑ J ∈ cubeRootDeletionCollections k, D J := by
        symm
        rw [Finset.sum_mul]
        exact Finset.sum_congr rfl fun P _ => Finset.mul_sum _ _ _
      _ = _ := by
        rw [cubeRootDeletionOmissionWeight_eq_finiteProducts, roughPartitionMultiplier]
        simp only [Complex.ofReal_mul, Complex.ofReal_sum, M, D, mul_comm]
  dsimp only
  rw [hWeights]

end LeanGoldbach
