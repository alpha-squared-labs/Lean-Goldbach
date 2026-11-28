/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootActualSampling
import LeanGoldbach.CubeRootMarkedComparison
import LeanGoldbach.CubeRootProductWindows

/-! Product groups and sample averages of the actual marked compensations. -/

noncomputable section

open Finset

namespace LeanGoldbach

variable {c : CubeRootCase}
/-- Weight of an ordered divisor tuple for a specified marking, requiring genuine primes at the marked positions. -/
private def ordinaryMarkedWeight (x : Scale) (p : CubeRootParameters c)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    {k : ℕ} (I : Finset (Fin k)) (t : Fin k → ℕ) : ℝ := by
  classical
  let n := ∏ i, t i
  let θ (i : Fin k) := roughAtomScale x (t i : ℝ)
  exact Real.log n * x.damping n * roughProductWindow x n * (if ∀ i ∈ I, (t i).Prime then
    mark k I θ * groupedLowerCut p.gap p.upper (roughBlockScale θ (univ \ I)) else 0)
/-- The unrestricted marked coefficient of n at one arity, before the deletion weights are applied. -/
private def rawMarkedLayer (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) (k n : ℕ) : ℝ :=
    ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ roughAtomTuples x j n,
      ∑ I ∈ groupedMarkSets k .compensation,
        let t (i : Fin k) : ℝ := (a i ^ j i : ℕ)
        let θ (i : Fin k) := roughAtomScale x (t i)
        let m := ∏ i, t i
        Real.log m * x.damping m * roughProductWindow x m * 1 / (k.factorial : ℝ) *
          cubeRootMarkedMultiplier p mark I j θ *
            ∏ i, cubeRootEulerPrimePowerWeight (cubeRootMarkedCutoff x p z I i) (a i) (j i)
/-- Rewrite a raw marked layer as a factorial-normalized sum of Euler atom products over ordered divisors. -/
private theorem rawMarkedLayer_eq_ordered (x : Scale) (p : CubeRootParameters c) {z : ℝ}
    (hz : p.roughExponent ≤ z) (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    (k n : ℕ) (hn : n ≤ x.H0)
    (hCut : (n : ℝ) < (x.X ^ p.roughExponent) ^ (groupedMaxAtoms + 1)) :
    rawMarkedLayer x p z mark k n =
    (k.factorial : ℝ)⁻¹ * ∑ I ∈ groupedMarkSets k .compensation, ∑ t ∈ orderedDivisorTuples k n,
      ordinaryMarkedWeight x p mark I t * ∏ i, cubeRootEulerAtom (cubeRootMarkedCutoff x p z I i) (t i) := by
  classical
  let y := x.X ^ p.roughExponent
  have hX : 1 ≤ x.X := by linarith [x.two_le]
  have hy : 1 ≤ y := Real.one_le_rpow hX p.roughExponent_pos.le
  let L (j a : Fin k → ℕ) (I : Finset (Fin k)) : ℝ :=
    let t (i : Fin k) : ℝ := (a i ^ j i : ℕ)
    let θ (i : Fin k) := roughAtomScale x (t i)
    let m := ∏ i, t i
    Real.log m * x.damping m * roughProductWindow x m * 1 / (k.factorial : ℝ) *
      cubeRootMarkedMultiplier p mark I j θ *
        ∏ i, cubeRootEulerPrimePowerWeight (cubeRootMarkedCutoff x p z I i) (a i) (j i)
  change (∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ roughAtomTuples x j n,
    ∑ I ∈ groupedMarkSets k .compensation, L j a I) = _
  calc
    _ = ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ I ∈ groupedMarkSets k .compensation,
      ∑ a ∈ roughAtomTuples x j n, L j a I := by
      exact Finset.sum_congr rfl (fun _ _ => Finset.sum_comm)
    _ = ∑ I ∈ groupedMarkSets k .compensation, ∑ j ∈ roughExponents k groupedMaxAtoms,
      ∑ a ∈ roughAtomTuples x j n, L j a I := Finset.sum_comm
    _ = _ := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun I _ => ?_
      have hY (i : Fin k) : y ≤ cubeRootMarkedCutoff x p z I i := by
        unfold cubeRootMarkedCutoff
        split_ifs
        · exact le_rfl
        · exact Real.rpow_le_rpow_of_exponent_le hX hz
      rw [sum_orderedDivisorTuples_eq_roughAtomTuples x hy groupedMaxAtoms k n hn hCut
        (cubeRootMarkedCutoff x p z I) hY (ordinaryMarkedWeight x p mark I)]
      simp only [Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun a ha => ?_
      have hp (i : Fin k) : (a i).Prime :=
        (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i)).2
      have hPrime : (∀ i ∈ I, (a i ^ j i).Prime) ↔ ∀ i ∈ I, j i = 1 := by
        refine ⟨fun h i hi => (h i hi).eq_one_of_pow, fun h i hi => ?_⟩
        rw [h i hi, pow_one]
        exact hp i
      unfold L ordinaryMarkedWeight cubeRootMarkedMultiplier
      dsimp only
      simp only [hPrime, Nat.cast_prod]
      ring
/-- The block sum of the logarithmic scales of positive integers is the logarithmic scale of their product. -/
private theorem roughBlockScale_nat_eq_product (x : Scale) {k : ℕ} (t : Fin k → ℕ) (I : Finset (Fin k))
    (hPos : ∀ i ∈ I, 0 < t i) :
    roughBlockScale (fun i => roughAtomScale x (t i : ℝ)) I = roughAtomScale x ((∏ i ∈ I, t i : ℕ) : ℝ) := by
  unfold roughBlockScale roughAtomScale
  rw [← Finset.sum_div, Nat.cast_prod, Real.log_prod (fun i hi => Nat.cast_ne_zero.mpr (hPos i hi).ne')]
/-- Weight of the marked prime coordinates as a function of the ordered marked tuple. -/
def cubeRootProjectedMarkProductWeight (x : Scale) (p : CubeRootParameters c)
    {r : ℕ} (mark : (Fin r → ℝ) → ℝ) (a : Fin r → ℕ) : ℝ := by
  classical
  exact if ∀ i, (a i).Prime then mark (fun i => roughAtomScale x (a i : ℝ)) *
    ∏ i, groupedPrimeWindow (x.X ^ p.roughExponent) (a i : ℝ) else 0
/-- Weight on the remaining cofactor v for a fixed marked product a, including the rough and upper-window cutoffs. -/
def cubeRootMarkedCofactorWeight (x : Scale) (p : CubeRootParameters c) (a v : ℕ) : ℝ :=
  Real.log (a * v : ℕ) * roughProductWindow x (a * v : ℕ) *
    groupedLowerCut p.gap p.upper (roughAtomScale x v)
/-- Factor the projected marking on a labelled tuple into a marked prime product and its unmarked Euler factors. -/
private theorem ordinaryProjectedMarkedWeight_eq_labels {r k n : ℕ} (x : Scale) (p : CubeRootParameters c)
    (z : ℝ) (mark : (Fin r → ℝ) → ℝ) (I : Finset (Fin k)) {t : Fin k → ℕ} (ht : t ∈ orderedDivisorTuples k n) :
    ordinaryMarkedWeight x p (cubeRootProjectedMarkWeight mark) I t *
      ∏ i, cubeRootEulerAtom (cubeRootMarkedCutoff x p z I i) (t i) =
    ∑ e : Fin r ≃ ↥I,
      x.damping n * cubeRootMarkedCofactorWeight x p (∏ i : Fin r, t (e i)) (∏ i ∈ univ \ I, t i) *
        cubeRootProjectedMarkProductWeight x p mark (fun i => t (e i)) *
          ∏ j ∈ (univ : Finset (Fin k)) \ I, cubeRootEulerAtom (x.X ^ z) (t j) := by
  classical
  let J := (univ : Finset (Fin k)) \ I
  let θ (i : Fin k) := roughAtomScale x (t i : ℝ)
  have htPos (i : Fin k) : 0 < t i :=
    Nat.pos_of_mem_divisors (Fintype.mem_piFinset.mp (mem_filter.mp ht).1 i)
  have htN := (mem_orderedDivisorTuples.mp ht).2
  have hProd : (∏ i ∈ I, t i) * (∏ i ∈ J, t i) = n := by
    rw [mul_comm, Finset.prod_sdiff (Finset.subset_univ I), htN]
  have hScale := roughBlockScale_nat_eq_product x t J (fun i _ => htPos i)
  have hAtomProd : (∏ i, cubeRootEulerAtom (cubeRootMarkedCutoff x p z I i) (t i)) =
      (∏ i ∈ I, cubeRootEulerAtom (x.X ^ p.roughExponent) (t i)) *
        ∏ i ∈ J, cubeRootEulerAtom (x.X ^ z) (t i) := by
    rw [← Finset.prod_sdiff (@Finset.subset_univ (Fin k) _ I) (f := fun i =>
      cubeRootEulerAtom (cubeRootMarkedCutoff x p z I i) (t i)), mul_comm]
    congr 1
    · exact Finset.prod_congr rfl fun i hi => by simp [cubeRootMarkedCutoff, hi]
    · exact Finset.prod_congr rfl fun i hi => by simp [cubeRootMarkedCutoff, (Finset.mem_sdiff.mp hi).2]
  have hPrime (e : Fin r ≃ ↥I) : (∀ i : Fin r, (t (e i)).Prime) ↔ ∀ i ∈ I, (t i).Prime := by
    refine ⟨fun h i hi => ?_, fun h i => h (e i) (e i).2⟩
    obtain ⟨j, hj⟩ := e.surjective ⟨i, hi⟩
    have hEq : (e j : Fin k) = i := congrArg Subtype.val hj
    simpa only [hEq] using h j
  have hMarkedProd (e : Fin r ≃ ↥I) : (∏ i : Fin r, t (e i)) = ∏ i ∈ I, t i :=
    (e.prod_comp (fun i : ↥I => t i)).trans (Finset.prod_coe_sort I t)
  have hMarkCoeff (e : Fin r ≃ ↥I) (h : ∀ i ∈ I, (t i).Prime) :
      (∏ i : Fin r, groupedPrimeWindow (x.X ^ p.roughExponent) (t (e i) : ℝ)) =
        ∏ i ∈ I, cubeRootEulerAtom (x.X ^ p.roughExponent) (t i) := by
    rw [e.prod_comp (fun i : ↥I => groupedPrimeWindow (x.X ^ p.roughExponent) (t i : ℝ)),
      Finset.prod_coe_sort I (fun i : Fin k => groupedPrimeWindow (x.X ^ p.roughExponent) (t i : ℝ))]
    refine Finset.prod_congr rfl fun i hi => ?_
    have hA := cubeRootEulerAtom_prime_pow (x.X ^ p.roughExponent) (h i hi) (by norm_num : 0 < 1)
    simpa only [pow_one, cubeRootEulerPrimePowerWeight_one] using hA.symm
  unfold ordinaryMarkedWeight cubeRootMarkedCofactorWeight cubeRootProjectedMarkProductWeight
  dsimp only
  simp only [hMarkedProd]
  rw [htN, hProd, hScale, hAtomProd]
  by_cases h : ∀ i ∈ I, (t i).Prime
  · simp only [ite_eq_left h, ite_eq_left ((hPrime _).mpr h), hMarkCoeff _ h, cubeRootProjectedMarkWeight]
    simp only [Finset.mul_sum, Finset.sum_mul]
    exact Finset.sum_congr rfl (fun _ _ => by ring)
  · simp only [ite_eq_right h, ite_eq_right (not_congr (hPrime _) |>.mpr h), mul_zero, zero_mul, Finset.sum_const_zero]
/-- Rewrite a sum over allowed compensation marks by collecting subsets of a fixed cardinality. -/
private theorem groupedMarkSets_sum_eq_powersetCard {r k : ℕ} (hr : 0 < r)
    (g : Finset (Fin k) → ℝ) (hOther : ∀ I, I.card ≠ r → g I = 0) (hWhole : g univ = 0) :
    (∑ I ∈ groupedMarkSets k .compensation, g I) =
      ∑ I ∈ (univ : Finset (Fin k)).powersetCard r, g I := by
  let M := (groupedMarkSets k .compensation).filter fun I => I.card = r
  calc
    _ = ∑ I ∈ M, g I := by
      symm
      refine Finset.sum_subset (Finset.filter_subset _ _) (fun I hi hNot => ?_)
      exact hOther I (fun h => hNot (mem_filter.mpr ⟨hi, h⟩))
    _ = _ := by
      refine Finset.sum_subset (fun I hi => mem_powersetCard.mpr ⟨subset_univ _, (mem_filter.mp hi).2⟩)
        fun I hi hNot => ?_
      have hCard := (mem_powersetCard.mp hi).2
      have hI : I ≠ ∅ := by
        intro h
        rw [h, Finset.card_empty] at hCard
        omega
      have hU : I = univ := by
        by_contra hU
        exact hNot (mem_filter.mpr ⟨mem_erase.mpr ⟨hU,
          mem_erase.mpr ⟨hI, mem_powerset.mpr (subset_univ _)⟩⟩, hCard⟩)
      simpa only [hU] using hWhole
/-- There are no admissible exponent vectors when the arity exceeds the exponent budget. -/
private theorem roughExponents_eq_empty_of_lt {k K : ℕ} (hK : K < k) : roughExponents k K = ∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro j hj
  obtain ⟨hEntries, hSum⟩ := mem_filter.mp hj
  have hOne (i : Fin k) : 1 ≤ j i := (mem_Icc.mp (Fintype.mem_piFinset.mp hEntries i)).1
  have hCard : k ≤ ∑ i, j i := by
    simpa using (Finset.sum_le_sum (s := (univ : Finset (Fin k))) (f := fun _ => 1) (fun i _ => hOne i))
  exact hK.not_ge (hCard.trans hSum)
/-- The residual cofactor weight at one vanishes. -/
private theorem cubeRootMarkedCofactorWeight_one (x : Scale) (p : CubeRootParameters c) (a : ℕ) :
    cubeRootMarkedCofactorWeight x p a 1 = 0 := by
  have hUpper : 0 ≤ p.upper - p.gap / 4 := by
    unfold CubeRootParameters.upper
    linarith [c.endpoint_bounds.2, p.gap_lt]
  have hCut : groupedLowerCut p.gap p.upper (roughAtomScale x (1 : ℕ)) = 0 := by
    unfold groupedLowerCut roughAtomScale
    apply Real.smoothTransition.zero_of_nonpos
    simp only [Nat.cast_one, Real.log_one, zero_div, zero_sub]
    exact div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hUpper) (by have := p.gap_pos; positivity)
  simp only [cubeRootMarkedCofactorWeight, hCut, mul_zero]

/-- Before the subset-deletion factors are imposed, the actual compensation
with a projected mark is a product of the marked prime tuple and its rough cofactor. -/
theorem cubeRootProjectedMarkedCoefficient_raw_eq_product (x : Scale) (p : CubeRootParameters c) {z : ℝ}
    (hz : p.roughExponent ≤ z) {r : ℕ} (hr : 0 < r) (mark : (Fin r → ℝ) → ℝ) (n : ℕ)
    (hn : n ≤ x.H0) (hCut : (n : ℝ) < (x.X ^ p.roughExponent) ^ (groupedMaxAtoms + 1)) :
    cubeRootMarkedCoefficientOfDeletion x p z (cubeRootProjectedMarkWeight mark) (fun _ _ => 1) n =
      ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1,
        x.damping n * cubeRootMarkedCofactorWeight x p q.1 q.2 * cubeRootProjectedMarkProductWeight x p mark a *
          cubeRootRoughWeight (x.X ^ z) q.2 := by
  classical
  let W (a : Fin r → ℕ) (v : ℕ) : ℝ := x.damping n * cubeRootMarkedCofactorWeight x p (∏ i, a i) v *
    cubeRootProjectedMarkProductWeight x p mark a
  let B (k : ℕ) (I : Finset (Fin k)) : ℝ := ∑ e : Fin r ≃ ↥I, ∑ t ∈ orderedDivisorTuples k n,
    W (fun i => t (e i)) (∏ j ∈ univ \ I, t j) * ∏ j ∈ univ \ I, cubeRootEulerAtom (x.X ^ z) (t j)
  let T (k : ℕ) := (k.factorial : ℝ)⁻¹ * ∑ I ∈ (univ : Finset (Fin k)).powersetCard r, B k I
  have hLayer (k : ℕ) : rawMarkedLayer x p z (cubeRootProjectedMarkWeight mark) k n = T k := by
    rw [rawMarkedLayer_eq_ordered x p hz _ k n hn hCut]
    unfold T
    congr 1
    calc
      _ = ∑ I ∈ groupedMarkSets k .compensation, B k I := by
        refine Finset.sum_congr rfl fun I _ => ?_
        calc
          _ = ∑ t ∈ orderedDivisorTuples k n, ∑ e : Fin r ≃ ↥I,
            W (fun i => t (e i)) (∏ j ∈ univ \ I, t j) * ∏ j ∈ univ \ I, cubeRootEulerAtom (x.X ^ z) (t j) :=
              Finset.sum_congr rfl (fun t ht => ordinaryProjectedMarkedWeight_eq_labels x p z mark I ht)
          _ = _ := Finset.sum_comm
      _ = _ := by
        apply groupedMarkSets_sum_eq_powersetCard hr
        · intro I hI
          unfold B
          exact Finset.sum_eq_zero fun e _ => (hI (by simpa using (Fintype.card_congr e).symm)).elim
        · simp [B, W, cubeRootMarkedCofactorWeight_one]
  have hLarge (k : ℕ) (hk : groupedMaxAtoms < k) : T k = 0 := by
    rw [← hLayer k, rawMarkedLayer, roughExponents_eq_empty_of_lt hk, Finset.sum_empty]
  have hSmall (k : ℕ) (hk : k < r) : T k = 0 := by
    have hEmpty : (univ : Finset (Fin k)).powersetCard r = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro I hI
      have hCard := Finset.card_le_card (Finset.subset_univ I)
      rw [(mem_powersetCard.mp hI).2, Finset.card_univ, Fintype.card_fin] at hCard
      exact hk.not_ge hCard
    simp [T, hEmpty]
  change (∑ k ∈ Icc 1 groupedMaxAtoms, rawMarkedLayer x p z (cubeRootProjectedMarkWeight mark) k n) = _
  simp only [hLayer]
  have hX : 1 ≤ x.X := by linarith [x.two_le]
  have hz₀ : 0 ≤ z := p.roughExponent_pos.le.trans hz
  have hy : 1 ≤ x.X ^ z := Real.one_le_rpow hX hz₀
  have hCutZ : (n : ℝ) < (x.X ^ z) ^ (groupedMaxAtoms + 1) := hCut.trans_le
    (pow_le_pow_left₀ (Real.rpow_nonneg (zero_le_one.trans hX) _) (Real.rpow_le_rpow_of_exponent_le hX hz) _)
  calc
    _ = ∑ k ∈ Icc 1 (r + groupedMaxAtoms), T k := by
      refine Finset.sum_subset (fun k hk => mem_Icc.mpr ⟨(mem_Icc.mp hk).1, by have := (mem_Icc.mp hk).2; omega⟩)
        fun k hk hNot => hLarge k ?_
      have := (mem_Icc.mp hk).1
      by_contra! h
      exact hNot (mem_Icc.mpr ⟨this, h⟩)
    _ = ∑ k ∈ Icc r (r + groupedMaxAtoms), T k := by
      symm
      refine Finset.sum_subset (fun k hk => mem_Icc.mpr ⟨hr.trans_le (mem_Icc.mp hk).1, (mem_Icc.mp hk).2⟩)
        fun k hk hNot => hSmall k ?_
      have := (mem_Icc.mp hk).2
      by_contra! h
      exact hNot (mem_Icc.mpr ⟨h, this⟩)
    _ = ∑ s ∈ range (groupedMaxAtoms + 1), T (r + s) := by
      refine Finset.sum_bij' (fun k _ => k - r) (fun s _ => r + s) ?_ ?_ ?_ ?_ ?_
      · intro k hk
        have h := (mem_Icc.mp hk).2
        exact mem_range.mpr (by omega)
      · intro s hs
        have h := mem_range.mp hs
        exact mem_Icc.mpr ⟨by omega, by omega⟩
      · intro k hk
        have h := (mem_Icc.mp hk).1
        omega
      · intro s _
        omega
      · intro k hk
        have h : r + (k - r) = k := by have := (mem_Icc.mp hk).1; omega
        rw [h]
    _ = ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1, W a q.2 * cubeRootRoughWeight (x.X ^ z) q.2 :=
      sum_markedLabels_collect_roughCofactor hy r groupedMaxAtoms n hCutZ W
    _ = _ := by
      refine Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun a ha => ?_
      simp only [W, (mem_orderedDivisorTuples.mp ha).2]
/-- All ordered tuples of prospective marked prime coordinates in the integer range from one to N. -/
def markedProductTuples (r N : ℕ) : Finset (Fin r → ℕ) :=
  Fintype.piFinset (fun _ : Fin r => Icc 1 N)
/-- Reindex the frequency sum by the marked tuple and its cofactor up to N divided by the marked product. -/
theorem sum_frequency_markedProducts {R : Type*} [AddCommMonoid R] (r N : ℕ)
    (F : (Fin r → ℕ) → ℕ → R) :
    (∑ n ∈ Icc 1 N, ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1, F a q.2) =
      ∑ a ∈ markedProductTuples r N, ∑ v ∈ Icc 1 (N / (∏ i, a i)), F a v := by
  let A := Fin r → ℕ
  let S := (Icc 1 N).sigma fun n => n.divisorsAntidiagonal.sigma fun q => orderedDivisorTuples r q.1
  let T := (markedProductTuples r N).sigma fun a => Icc 1 (N / (∏ i, a i))
  let pack (t : Σ _n : ℕ, Σ _p : ℕ × ℕ, A) : Σ _a : A, ℕ := ⟨t.2.2, t.2.1.2⟩
  let unpack (t : Σ _a : A, ℕ) : Σ _n : ℕ, Σ _p : ℕ × ℕ, A :=
    ⟨(∏ i, t.1 i) * t.2, (∏ i, t.1 i, t.2), t.1⟩
  calc
    _ = ∑ t ∈ S, F t.2.2 t.2.1.2 := by simp only [S, Finset.sum_sigma]
    _ = ∑ t ∈ T, F t.1 t.2 := by
      refine Finset.sum_bij' (fun t _ => pack t) (fun t _ => unpack t) ?_ ?_ ?_ ?_ ?_
      · intro t ht
        obtain ⟨hn, ht⟩ := Finset.mem_sigma.mp ht
        obtain ⟨hq, ha⟩ := Finset.mem_sigma.mp ht
        obtain ⟨hProd, hn₀⟩ := Nat.mem_divisorsAntidiagonal.mp hq
        have hPos := mul_ne_zero_iff.mp (hProd.symm ▸ hn₀)
        have hAN := (mem_orderedDivisorTuples.mp ha).2
        have hQN : t.2.1.1 ≤ N := (Nat.le_of_dvd (Nat.pos_of_ne_zero hn₀) ⟨t.2.1.2, hProd.symm⟩).trans (mem_Icc.mp hn).2
        apply Finset.mem_sigma.mpr
        refine ⟨Fintype.mem_piFinset.mpr (fun i => ?_), ?_⟩
        · have hi : t.2.2 i ∈ t.2.1.1.divisors := Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i
          exact mem_Icc.mpr ⟨Nat.pos_of_mem_divisors hi,
            (Nat.le_of_dvd (Nat.pos_of_ne_zero hPos.1) (Nat.dvd_of_mem_divisors hi)).trans hQN⟩
        · change t.2.1.2 ∈ Icc 1 (N / (∏ i, t.2.2 i))
          rw [hAN]
          refine mem_Icc.mpr ⟨Nat.pos_of_ne_zero hPos.2, (Nat.le_div_iff_mul_le (Nat.pos_of_ne_zero hPos.1)).mpr ?_⟩
          rw [mul_comm, hProd]
          exact (mem_Icc.mp hn).2
      · intro t ht
        obtain ⟨ha, hv⟩ := Finset.mem_sigma.mp ht
        have hA : 0 < ∏ i, t.1 i := Finset.prod_pos (fun i _ => (mem_Icc.mp (Fintype.mem_piFinset.mp ha i)).1)
        have hV := mem_Icc.mp hv
        have hProd : (∏ i, t.1 i) * t.2 ≤ N := by
          rw [mul_comm]
          exact (Nat.le_div_iff_mul_le hA).mp hV.2
        refine Finset.mem_sigma.mpr ⟨mem_Icc.mpr ⟨Nat.mul_pos hA hV.1, hProd⟩, Finset.mem_sigma.mpr ⟨?_, ?_⟩⟩
        · exact Nat.mem_divisorsAntidiagonal.mpr ⟨rfl, (Nat.mul_pos hA hV.1).ne'⟩
        · exact mem_orderedDivisorTuples.mpr ⟨hA.ne', rfl⟩
      · rintro ⟨n, ⟨⟨u, v⟩, a⟩⟩ ht
        have hQ := (Nat.mem_divisorsAntidiagonal.mp (mem_sigma.mp (mem_sigma.mp ht).2).1).1
        have hA := (mem_orderedDivisorTuples.mp (mem_sigma.mp (mem_sigma.mp ht).2).2).2
        simp only [pack, unpack, hA, hQ]
      · intro t _
        rfl
      · intro t _
        rfl
    _ = _ := by simp only [T, Finset.sum_sigma]
/-- Product of the marked prime weight and its cofactor weight, used on both sides of the Type I split. -/
def cubeRootProjectedCofactorBaseWeight (x : Scale) (p : CubeRootParameters c)
    {r : ℕ} (mark : (Fin r → ℝ) → ℝ) (a : Fin r → ℕ) (v : ℕ) : ℂ :=
  ((cubeRootMarkedCofactorWeight x p (∏ i, a i) v * cubeRootProjectedMarkProductWeight x p mark a : ℝ) : ℂ)
/-- Sum the long rough-cofactor contributions over all marked tuples at the sampling cutoff. -/
def cubeRootProjectedMarkedLongSum (s : DualHeightParameters) (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    {r : ℕ} (mark : (Fin r → ℝ) → ℝ) (θ : Circle) : ℂ :=
  ∑ a ∈ markedProductTuples r x.H0, cubeRootLongRoughSum x (x.X ^ z) (s.longTypeICutoff x)
    (∏ i, a i) (cubeRootProjectedCofactorBaseWeight x p mark a) θ
/-- Sum the short rough-cofactor contributions over the same marked tuples. -/
def cubeRootProjectedMarkedShortSum (s : DualHeightParameters) (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    {r : ℕ} (mark : (Fin r → ℝ) → ℝ) (θ : Circle) : ℂ :=
  ∑ a ∈ markedProductTuples r x.H0, cubeRootShortRoughSum x (x.X ^ z) (s.longTypeICutoff x)
    (∏ i, a i) (cubeRootProjectedCofactorBaseWeight x p mark a) θ
/-- At sufficiently large scales the unrestricted exponential sum for a projected mark equals its long and short parts. -/
theorem eventually_cubeRootProjectedMarkedRaw_eq_long_add_short (s : DualHeightParameters)
    (p : CubeRootParameters c) {z : ℝ} (hz : p.roughExponent ≤ z) {r : ℕ} (hr : 0 < r)
    (mark : (Fin r → ℝ) → ℝ) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X → ∀ θ : Circle,
      cubeRootMarkedSumOfDeletion x p z (cubeRootProjectedMarkWeight mark) (fun _ _ => 1) θ =
        cubeRootProjectedMarkedLongSum s x p z mark θ + cubeRootProjectedMarkedShortSum s x p z mark θ := by
  obtain ⟨Y, hY, hCut⟩ := p.eventually_H0_lt_roughPower le_rfl
  refine ⟨Y, hY, fun x hx θ => ?_⟩
  let F (a : Fin r → ℕ) (v : ℕ) : ℂ :=
    (cubeRootRoughWeight (x.X ^ z) v : ℂ) * cubeRootProjectedCofactorBaseWeight x p mark a v *
      (x.damping ((∏ i, a i) * v : ℕ) : ℂ) * frequency (↑((∏ i, a i) * v : ℕ)) θ
  unfold cubeRootMarkedSumOfDeletion
  calc
    _ = ∑ n ∈ Icc 1 x.H0, ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1, F a q.2 := by
      refine Finset.sum_congr rfl fun n hn => ?_
      have hN := (mem_Icc.mp hn).2
      rw [cubeRootProjectedMarkedCoefficient_raw_eq_product x p hz hr mark n hN ((Nat.cast_le.mpr hN).trans_lt (hCut x hx))]
      simp only [Complex.ofReal_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun q hq => Finset.sum_congr rfl fun a ha => ?_
      have hQ := (Nat.mem_divisorsAntidiagonal.mp hq).1
      have hA := (mem_orderedDivisorTuples.mp ha).2
      simp only [F, cubeRootProjectedCofactorBaseWeight, hA, hQ, Complex.ofReal_mul]
      ring
    _ = ∑ a ∈ markedProductTuples r x.H0, ∑ v ∈ Icc 1 (x.H0 / (∏ i, a i)), F a v :=
      sum_frequency_markedProducts r x.H0 F
    _ = _ := by
      unfold cubeRootProjectedMarkedLongSum cubeRootProjectedMarkedShortSum
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun a _ =>
        cubeRootRoughSum_eq_long_add_short x (x.X ^ z) (s.longTypeICutoff x) (∏ i, a i)
          (cubeRootProjectedCofactorBaseWeight x p mark a) θ

/-- Each surviving short divisor term in the actual compensation has a
dyadic product box in the general coefficient window. -/
theorem eventually_cubeRootProjectedMarkedShortTerm_has_bilinearBox (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma) {r : ℕ}
    (mark : (Fin r → ℝ) → ℝ) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ (a : Fin r → ℕ), a ∈ markedProductTuples r x.H0 →
      ∀ (v d : ℕ), v ∈ Icc 1 (x.H0 / (∏ i, a i)) → d ∈ v.divisors → v / d < s.longTypeICutoff x →
        cubeRootRoughDivisorWeight (x.X ^ p.compensationRoughExponent) d ≠ 0 →
        cubeRootProjectedCofactorBaseWeight x p mark a v ≠ 0 →
        ∃ m n : ℕ, ∃ b : BilinearBox, m * n = (∏ i, a i) * v ∧ m ∈ b.shortIndices ∧ n ∈ b.longIndices ∧
          b.cubeRootWindow x s ∧ b.productScale ≤ x.X * x.log ^ 2 := by
  obtain ⟨Y, hY, hMargins⟩ := p.eventually_roughPrefix_margins s hδ hσ
  refine ⟨Y, hY, fun x hx a ha v d hv hd hShort hD hWeight => ?_⟩
  obtain ⟨hA, hAz, hMargin, _, hZ⟩ := hMargins x hx
  have hX₁ : 1 < x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans hX₁
  have hV : 0 < v := (mem_Icc.mp hv).1
  have hDvd := Nat.dvd_of_mem_divisors hd
  have hEq : d * (v / d) = v := Nat.mul_div_cancel' hDvd
  have haPos : 0 < ∏ i, a i := Finset.prod_pos (fun i _ => (mem_Icc.mp (Fintype.mem_piFinset.mp ha i)).1)
  have hProd : (∏ i, a i) * v ≤ x.H0 := by
    rw [mul_comm]
    exact (Nat.le_div_iff_mul_le haPos).mp (mem_Icc.mp hv).2
  have hCofactor : cubeRootMarkedCofactorWeight x p (∏ i, a i) v ≠ 0 := fun h => hWeight (by
    simp [cubeRootProjectedCofactorBaseWeight, h])
  have hCut := groupedLowerCut_lt_of_ne_zero p.gap_pos (mul_ne_zero_iff.mp hCofactor).2
  have hWidth : p.width = p.upper - p.lower := rfl
  have hScale : p.lower < roughAtomScale x v := by
    linarith only [hWidth, hCut, p.width_bounds.1, p.gap_lt]
  have hReal : x.X ^ roughAtomScale x v = (v : ℝ) := by
    unfold roughAtomScale
    rw [Real.rpow_def_of_pos hX, mul_div_cancel₀ _ (Real.log_pos hX₁).ne', Real.exp_log (Nat.cast_pos.mpr hV)]
  have hVLong : x.X ^ p.lower ≤ (d : ℝ) * (v / d : ℕ) := by
    rw [← Nat.cast_mul, hEq, ← hReal]
    exact Real.rpow_le_rpow_of_exponent_le hX₁.le hScale.le
  obtain ⟨m, n, b, hMul, hM, hN, hW, hSize⟩ := cubeRootShortRoughDivisor_has_bilinearBox x s
    (Real.rpow_pos_of_pos hX _) hZ hA hAz hMargin hD haPos hShort hVLong (hEq.symm ▸ hProd)
  exact ⟨m, n, b, hMul.trans (by rw [hEq]), hM, hN, hW, hSize⟩

/-- For the deletion expansion the selected atomic subproduct fixes the
first factor of a valid dyadic box, including the full-product selection. -/
theorem eventually_cubeRootDeletionFactor_has_bilinearBox (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ {k : ℕ} (t : Fin k → ℕ),
      (∀ i, 0 < t i) → (∏ i, t i) ≤ x.H0 → ∀ S : Finset (Fin k),
        groupedInterval p.gap p.lower p.upper (roughBlockScale (fun i => roughAtomScale x (t i)) S) ≠ 0 →
        ∃ b : BilinearBox, (∏ i ∈ S, t i) ∈ b.shortIndices ∧ (∏ i ∈ univ \ S, t i) ∈ b.longIndices ∧
          b.cubeRootWindow x s ∧ b.productScale ≤ x.X * x.log ^ 2 := by
  have hExp : 0 < p.gap / 8 := div_pos p.gap_pos (by norm_num)
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp ((tendsto_rpow_atTop hExp).eventually_ge_atTop 2)
  refine ⟨max Y 2, le_max_right _ _, fun x hx k t ht hTotal S hCut => ?_⟩
  let m := ∏ i ∈ S, t i
  let n := ∏ i ∈ univ \ S, t i
  have hm : 0 < m := Finset.prod_pos fun i _ => ht i
  have hn : 0 < n := Finset.prod_pos fun i _ => ht i
  have hNat : m * n ≤ x.H0 := by
    dsimp only [m, n]
    rw [mul_comm, Finset.prod_sdiff (Finset.subset_univ S)]
    exact hTotal
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hExpLo : p.gap / 8 + s.lower ≤ p.lower - p.gap / 4 := by
    unfold DualHeightParameters.lower
    rw [hδ, hσ]
    unfold CubeRootParameters.delta CubeRootParameters.sigma CubeRootParameters.lower
    linarith only [p.gap_pos]
  have hExpHi : p.upper + p.gap / 4 ≤ s.upper := by
    simpa only [DualHeightParameters.upper, hδ, hσ] using p.expandedWindow_inside_bilinear.2.le
  obtain ⟨hLo, hHi⟩ := cubeRootDeletionFactor_support_product x p (fun i => (t i : ℝ)) S
    (fun i _ => Nat.cast_pos.mpr (ht i)) hCut
  have hLo' : x.X ^ (p.lower - p.gap / 4) ≤ (m : ℝ) := by
    rw [Nat.cast_prod]
    exact hLo.le
  have hHi' : (m : ℝ) ≤ x.X ^ (p.upper + p.gap / 4) := by
    rw [Nat.cast_prod]
    exact hHi.le
  have hMlo : 2 * x.X ^ s.lower ≤ (m : ℝ) := calc
    _ ≤ x.X ^ (p.gap / 8) * x.X ^ s.lower := mul_le_mul_of_nonneg_right
      (hY x.X ((le_max_left Y 2).trans hx)) (Real.rpow_nonneg hX.le _)
    _ = x.X ^ (p.gap / 8 + s.lower) := (Real.rpow_add hX _ _).symm
    _ ≤ x.X ^ (p.lower - p.gap / 4) := Real.rpow_le_rpow_of_exponent_le hX₁ hExpLo
    _ ≤ _ := hLo'
  have hMhi : (m : ℝ) ≤ x.X ^ s.upper := hHi'.trans (Real.rpow_le_rpow_of_exponent_le hX₁ hExpHi)
  have hB := BilinearBox.dyadicFactors_window x s hm hn hMlo hMhi hNat
  exact ⟨BilinearBox.dyadicFactors m n, (BilinearBox.dyadicFactors_mem hm hn).1,
    (BilinearBox.dyadicFactors_mem hm hn).2, hB⟩
/-- Bound the variation and endpoint size of a product of three controlled monotone weights. -/
private theorem monotoneProduct_variation_le {H : ℕ} (hH : 1 ≤ H) {M : ℝ}
    (u v w : ℕ → ℝ) (hRange : ∀ j ∈ Icc 1 H, u j ∈ Set.Icc 0 M ∧ v j ∈ Set.Icc 0 1 ∧ w j ∈ Set.Icc 0 1)
    (hStep : ∀ j ∈ Ico 1 H, u j ≤ u (j + 1) ∧ v (j + 1) ≤ v j ∧ w j ≤ w (j + 1)) :
    |u H * v H * w H| + ∑ j ∈ Ico 1 H, |u (j + 1) * v (j + 1) * w (j + 1) - u j * v j * w j| ≤ 4 * M := by
  have hEndpoint : |u H * v H * w H| ≤ M := by
    obtain ⟨hu, hv, hw⟩ := hRange H (mem_Icc.mpr ⟨hH, le_rfl⟩)
    rw [abs_of_nonneg (mul_nonneg (mul_nonneg hu.1 hv.1) hw.1)]
    exact (mul_le_of_le_one_right (mul_nonneg hu.1 hv.1) hw.2).trans
      ((mul_le_of_le_one_right hu.1 hv.2).trans hu.2)
  have hLocal (j : ℕ) (hj : j ∈ Ico 1 H) :
      |u (j + 1) * v (j + 1) * w (j + 1) - u j * v j * w j| ≤
        (u (j + 1) - u j) + M * (v j - v (j + 1)) + M * (w (j + 1) - w j) := by
    obtain ⟨hj₁, hjH⟩ := mem_Ico.mp hj
    obtain ⟨hu, hv, _⟩ := hRange j (mem_Icc.mpr ⟨hj₁, hjH.le⟩)
    obtain ⟨_, hv', hw'⟩ := hRange (j + 1) (mem_Icc.mpr ⟨by omega, hjH⟩)
    obtain ⟨hUp, hDown, hW⟩ := hStep j hj
    let U := (u (j + 1) - u j) * v (j + 1) * w (j + 1)
    let V := u j * (v (j + 1) - v j) * w (j + 1)
    let W := u j * v j * (w (j + 1) - w j)
    have hU : |U| ≤ u (j + 1) - u j := by
      rw [show |U| = (u (j + 1) - u j) * v (j + 1) * w (j + 1) from
        abs_of_nonneg (mul_nonneg (mul_nonneg (sub_nonneg.mpr hUp) hv'.1) hw'.1)]
      exact (mul_le_of_le_one_right (mul_nonneg (sub_nonneg.mpr hUp) hv'.1) hw'.2).trans
        (mul_le_of_le_one_right (sub_nonneg.mpr hUp) hv'.2)
    have hV : |V| ≤ M * (v j - v (j + 1)) := by
      unfold V
      rw [abs_mul, abs_mul, abs_of_nonneg hu.1, abs_of_nonneg hw'.1, abs_of_nonpos (sub_nonpos.mpr hDown), neg_sub]
      exact (mul_le_of_le_one_right (mul_nonneg hu.1 (sub_nonneg.mpr hDown)) hw'.2).trans
        (mul_le_mul_of_nonneg_right hu.2 (sub_nonneg.mpr hDown))
    have hW' : |W| ≤ M * (w (j + 1) - w j) := by
      unfold W
      rw [abs_of_nonneg (mul_nonneg (mul_nonneg hu.1 hv.1) (sub_nonneg.mpr hW))]
      exact mul_le_mul_of_nonneg_right ((mul_le_of_le_one_right hu.1 hv.2).trans hu.2) (sub_nonneg.mpr hW)
    calc
      _ = |U + V + W| := by dsimp only [U, V, W]; congr 1; ring
      _ ≤ |U| + |V| + |W| := (abs_add_le _ _).trans (add_le_add_left (abs_add_le _ _) _)
      _ ≤ _ := add_le_add (add_le_add hU hV) hW'
  have hTelV : (∑ j ∈ Ico 1 H, (v j - v (j + 1))) = v 1 - v H := by
    calc
      _ = ∑ j ∈ Ico 1 H, (-v (j + 1) - -v j) := Finset.sum_congr rfl (fun _ _ => by ring)
      _ = _ := (Finset.sum_Ico_sub (fun j => -v j) hH).trans (by ring)
  obtain ⟨hU₁, hV₁, hW₁⟩ := hRange 1 (mem_Icc.mpr ⟨le_rfl, hH⟩)
  obtain ⟨hUH, hVH, hWH⟩ := hRange H (mem_Icc.mpr ⟨hH, le_rfl⟩)
  have hM : 0 ≤ M := hUH.1.trans hUH.2
  calc
    _ ≤ M + ∑ j ∈ Ico 1 H, ((u (j + 1) - u j) + M * (v j - v (j + 1)) + M * (w (j + 1) - w j)) :=
      add_le_add hEndpoint (Finset.sum_le_sum hLocal)
    _ = M + ((u H - u 1) + M * (v 1 - v H) + M * (w H - w 1)) := by
      rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
        Finset.sum_Ico_sub u hH, hTelV, Finset.sum_Ico_sub w hH]
    _ ≤ _ := by
      have hV := mul_le_of_le_one_right hM (show v 1 - v H ≤ 1 by linarith only [hV₁.2, hVH.1])
      have hW := mul_le_of_le_one_right hM (show w H - w 1 ≤ 1 by linarith only [hWH.2, hW₁.1])
      linarith only [hUH.2, hU₁.1, hV, hW]
/-- Logarithmic product weight for a fixed marked product a and a variable cofactor with window W. -/
def roughCofactorWindowWeight (x : Scale) (W : ℕ → ℝ) (a v : ℕ) : ℝ :=
  Real.log (a * v : ℕ) * roughProductWindow x (a * v : ℕ) * W v
/-- Bound the variation of the windowed cofactor weight on multiples of d by eight times the logarithmic scale. -/
private theorem roughCofactorWindowWeight_variation (x : Scale) (W₀ : ℕ → ℝ)
    (hWₘ : Monotone W₀) (hW₁ : ∀ n, W₀ n ∈ Set.Icc 0 1)
    {a d H : ℕ} (ha : 0 < a) (hd : 0 < d) (hH : 1 ≤ H) (hN : (a * d) * H ≤ x.H0)
    (hSize : (x.H0 : ℝ) ≤ x.X ^ 2) :
    |roughCofactorWindowWeight x W₀ a (d * H)| + ∑ j ∈ Ico 1 H,
      |roughCofactorWindowWeight x W₀ a (d * (j + 1)) - roughCofactorWindowWeight x W₀ a (d * j)| ≤
        8 * x.log := by
  let v (j : ℕ) := d * j
  let n (j : ℕ) := a * v j
  let U (j : ℕ) := Real.log (n j : ℝ)
  let V (j : ℕ) := roughProductWindow x (n j : ℝ)
  let W (j : ℕ) := W₀ (v j)
  have hX₁ : 1 < x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans hX₁
  have hN₀ (j : ℕ) (hj : 1 ≤ j) : 0 < n j := Nat.mul_pos ha (Nat.mul_pos hd hj)
  have hNMon : Monotone n := fun _ _ hj => Nat.mul_le_mul_left a (Nat.mul_le_mul_left d hj)
  have hRange (j : ℕ) (hj : j ∈ Icc 1 H) : U j ∈ Set.Icc 0 (2 * x.log) ∧ V j ∈ Set.Icc 0 1 ∧ W j ∈ Set.Icc 0 1 := by
    obtain ⟨hj₁, hjH⟩ := mem_Icc.mp hj
    have hN_j : n j ≤ x.H0 := (hNMon hjH).trans (by simpa only [n, v, mul_assoc] using hN)
    refine ⟨⟨Real.log_natCast_nonneg _, ?_⟩,
      ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩,
      hW₁ (v j)⟩
    calc
      U j ≤ Real.log (x.X ^ 2) := Real.log_le_log (Nat.cast_pos.mpr (hN₀ j hj₁)) ((Nat.cast_le.mpr hN_j).trans hSize)
      _ = 2 * Real.log x.X := by rw [Real.log_pow]; norm_num
      _ ≤ 2 * x.log := mul_le_mul_of_nonneg_left
        (Real.log_le_log hX (by linarith [x.two_le] : x.X ≤ 2 * x.X)) (by norm_num)
  have hStep (j : ℕ) (hj : j ∈ Ico 1 H) : U j ≤ U (j + 1) ∧ V (j + 1) ≤ V j ∧ W j ≤ W (j + 1) := by
    have hNMon' : (n j : ℝ) ≤ (n (j + 1) : ℝ) := Nat.cast_le.mpr (hNMon (Nat.le_succ j))
    refine ⟨Real.log_le_log (Nat.cast_pos.mpr (hN₀ j (mem_Ico.mp hj).1)) hNMon', ?_, ?_⟩
    · unfold V roughProductWindow
      exact Real.smoothTransition.monotone (sub_le_sub_left
        (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hNMon' (by norm_num)) (by positivity)) _)
    · exact hWₘ (Nat.mul_le_mul_left d (Nat.le_succ j))
  exact (monotoneProduct_variation_le hH U V W hRange hStep).trans_eq (by ring)
/-- A uniform bound on the projected mark also bounds the marked prime-product weight. -/
theorem abs_cubeRootProjectedMarkProductWeight_le (x : Scale) (p : CubeRootParameters c)
    {r : ℕ} (mark : (Fin r → ℝ) → ℝ) {C : ℝ} (hC : 0 ≤ C)
    (hMark : ∀ t, |mark t| ≤ C) (a : Fin r → ℕ) :
    |cubeRootProjectedMarkProductWeight x p mark a| ≤ C := by
  unfold cubeRootProjectedMarkProductWeight
  split_ifs
  · let v (i : Fin r) := groupedPrimeWindow (x.X ^ p.roughExponent) (a i : ℝ)
    have hV₀ : 0 ≤ ∏ i, v i := Finset.prod_nonneg (fun _ _ => Real.smoothTransition.nonneg _)
    have hV₁ : (∏ i, v i) ≤ 1 := Finset.prod_le_one₀
      (fun _ _ => Real.smoothTransition.nonneg _) (fun _ _ => Real.smoothTransition.le_one _)
    change |mark _ * ∏ i, v i| ≤ C
    rw [abs_mul, abs_of_nonneg hV₀]
    exact (mul_le_of_le_one_right (abs_nonneg _) hV₁).trans (hMark _)
  · simpa only [abs_zero] using hC

/-- The long free quotients satisfy the Type I sample average for any
monotone cofactor window and uniformly bounded complementary weight. -/
theorem hasDualHeightMeanSaving_longRoughProductWindow (s : DualHeightParameters) (y : Scale → ℝ)
    {r : ℕ} (M : Scale → (Fin r → ℕ) → ℝ) (W : Scale → ℕ → ℝ)
    {C : ℝ} (hC : 0 ≤ C) (hM : ∀ x a, |M x a| ≤ C)
    (hWM : ∀ x, Monotone (W x)) (hW : ∀ x n, W x n ∈ Set.Icc 0 1) :
    HasDualHeightMeanSaving s (fun x θ => ∑ a ∈ markedProductTuples r x.H0,
      cubeRootLongRoughSum x (y x) (s.longTypeICutoff x) (∏ i, a i)
        (fun v => (roughCofactorWindowWeight x (W x) (∏ i, a i) v * M x a : ℝ)) θ) := by
  apply hasDualHeightMeanSaving_longRoughProducts s r 2 y (fun x => markedProductTuples r x.H0)
    (fun _ a => ∏ i, a i) (fun x a v => (roughCofactorWindowWeight x (W x) (∏ i, a i) v * M x a : ℝ))
  · intro x a ha
    have hPos : 0 < ∏ i, a i := Finset.prod_pos (fun i _ => (mem_Icc.mp (Fintype.mem_piFinset.mp ha i)).1)
    refine ⟨hPos, ?_⟩
    exact fun i => Finset.dvd_prod_of_mem a (Finset.mem_univ i)
  · obtain ⟨Y, hY, hScale⟩ := Scale.eventually_log_pow_le_rpow 2 1 one_pos
    refine ⟨max Y (Real.exp (8 * C)), hY.trans (le_max_left _ _), fun x hx a ha d hd => ?_⟩
    let m := ∏ i, a i
    let L := s.longTypeICutoff x
    let H := x.H0 / (m * d)
    have hm : 0 < m := Finset.prod_pos (fun i _ => (mem_Icc.mp (Fintype.mem_piFinset.mp ha i)).1)
    obtain ⟨hd₀, hdN⟩ := mem_Icc.mp hd
    have hL := s.one_le_longTypeICutoff x
    have hProd := (Nat.le_div_iff_mul_le hm).mp ((Nat.le_div_iff_mul_le hL).mp hdN)
    have hH : 1 ≤ H := hL.trans ((Nat.le_div_iff_mul_le (Nat.mul_pos hm hd₀)).mpr (by
      simpa only [mul_assoc, mul_comm, mul_left_comm] using hProd))
    have hTop : (m * d) * H ≤ x.H0 := by
      simpa only [H, Nat.mul_comm] using Nat.div_mul_le_self x.H0 (m * d)
    have hX : 0 < x.X := by linarith [x.two_le]
    have hScale' : x.log ^ 2 ≤ x.X := by
      simpa only [Real.rpow_one] using hScale x ((le_max_left _ _).trans hx)
    have hSize : (x.H0 : ℝ) ≤ x.X ^ 2 :=
      (Nat.floor_le (mul_nonneg hX.le (sq_nonneg _))).trans
        ((mul_le_mul_of_nonneg_left hScale' hX.le).trans_eq (pow_two _).symm)
    have hLog : 8 * C ≤ x.log := by
      have h := Real.log_le_log (Real.exp_pos (8 * C))
        (show Real.exp (8 * C) ≤ 2 * x.X from ((le_max_right _ _).trans hx).trans (by linarith [x.two_le]))
      simpa only [Scale.log, Real.log_exp] using h
    have hVar := roughCofactorWindowWeight_variation x (W x) (hWM x) (hW x) hm hd₀ hH hTop hSize
    let w (j : ℕ) := roughCofactorWindowWeight x (W x) m (d * j)
    let v := M x a
    change ‖((w H * v : ℝ) : ℂ)‖ + (∑ j ∈ Ico 1 H, ‖((w (j + 1) * v : ℝ) : ℂ) -
      ((w j * v : ℝ) : ℂ)‖) ≤ x.log ^ 2
    simp only [← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs,
      ← sub_mul, abs_mul, ← Finset.sum_mul, ← add_mul]
    calc
      _ ≤ (|w H| + ∑ j ∈ Ico 1 H, |w (j + 1) - w j|) * C :=
        mul_le_mul_of_nonneg_left (hM x a)
          (add_nonneg (abs_nonneg _) (Finset.sum_nonneg (fun _ _ => abs_nonneg _)))
      _ ≤ (8 * x.log) * C := mul_le_mul_of_nonneg_right hVar hC
      _ = x.log * (8 * C) := by ring
      _ ≤ x.log * x.log := mul_le_mul_of_nonneg_left hLog (by linarith only [hLog, hC])
      _ = _ := (pow_two _).symm

/-- The long free quotients of the projected compensation satisfy the
Type I sample average on the actual marked sum. -/
theorem hasDualHeightMeanSaving_cubeRootProjectedMarkedLongSum (s : DualHeightParameters)
    (p : CubeRootParameters c) (z : ℝ) {r : ℕ} (mark : (Fin r → ℝ) → ℝ)
    {C : ℝ} (hC : 0 ≤ C) (hMark : ∀ t, |mark t| ≤ C) :
    HasDualHeightMeanSaving s (fun x θ => cubeRootProjectedMarkedLongSum s x p z mark θ) :=
  hasDualHeightMeanSaving_longRoughProductWindow s (fun x => x.X ^ z)
    (fun x => cubeRootProjectedMarkProductWeight x p mark)
    (fun x n => groupedLowerCut p.gap p.upper (roughAtomScale x n)) hC
    (fun x => abs_cubeRootProjectedMarkProductWeight_le x p mark hC hMark)
    (fun x => monotone_cubeRootCofactorLengthWindow x p)
    (fun _ _ => ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩)
/-- Short-cofactor and deletion-omission savings suffice for the sampled mean saving of the projected marked sum. -/
theorem cubeRootProjectedMarked_hasDualHeightMeanSaving_of_short_and_omissions
    (s : DualHeightParameters) (p : CubeRootParameters c) {z : ℝ} (hz : p.roughExponent ≤ z) {r : ℕ} (hr : 0 < r)
    (mark : (Fin r → ℝ) → ℝ) {C : ℝ} (hC : 0 ≤ C) (hMark : ∀ t, |mark t| ≤ C)
    (hShort : HasDualHeightMeanSaving s (fun x θ => cubeRootProjectedMarkedShortSum s x p z mark θ))
    (hOmit : HasDualHeightMeanSaving s (fun x θ => cubeRootMarkedSumOfDeletion x p z (cubeRootProjectedMarkWeight mark)
      (fun _ t => cubeRootDeletionOmissionWeight p t) θ)) :
    HasDualHeightMeanSaving s (fun x θ => ∑ n ∈ Icc 1 x.H0,
      (cubeRootMarkedCoefficient x p z (cubeRootProjectedMarkWeight mark) n : ℂ) * frequency n θ) := by
  apply cubeRootMarked_hasDualHeightMeanSaving_of_raw_and_omissions s p z (cubeRootProjectedMarkWeight mark) _ hOmit
  have hLong := hasDualHeightMeanSaving_cubeRootProjectedMarkedLongSum s p z mark hC hMark
  obtain ⟨Y, _, hEq⟩ := eventually_cubeRootProjectedMarkedRaw_eq_long_add_short s p hz hr mark
  exact (hLong.add hShort).congr_eventually ⟨Y, fun x hx θ => (hEq x hx θ).symm⟩
/-- Two-coordinate cutoff used to mark a pair in the negative four-factor row. -/
def cubeRootQuarticProjectedMark (p : CubeRootParameters c) (a : Fin 2 → ℝ) : ℝ :=
  groupedLowerCut p.gap (1 / 2) (∑ i, a i) * ∏ i, groupedLowerCut p.gap (-p.lower) (-a i)

/-- The actual negative four-factor compensation is the sum over the two
orders of its symmetric projected marker. -/
theorem cubeRootQuarticMarkWeight_eq_projected (p : CubeRootParameters c) :
    cubeRootQuarticMarkWeight p = cubeRootProjectedMarkWeight (cubeRootQuarticProjectedMark p) := by
  classical
  funext k I θ
  by_cases hCard : I.card = 2
  · rw [cubeRootQuarticMarkWeight, ite_eq_left hCard, cubeRootProjectedMarkWeight]
    let B := groupedLowerCut p.gap (1 / 2) (roughBlockScale θ I) *
      ∏ i ∈ I, groupedLowerCut p.gap (-p.lower) (-θ i)
    have hTerm (e : Fin 2 ≃ ↥I) : cubeRootQuarticProjectedMark p (fun i => θ (e i)) = B := by
      unfold cubeRootQuarticProjectedMark B roughBlockScale
      congr 1
      · congr 1
        exact (e.sum_comp (fun i : ↥I => θ i)).trans (Finset.sum_coe_sort I θ)
      · exact (e.prod_comp (fun i : ↥I => groupedLowerCut p.gap (-p.lower) (-θ i))).trans
          (Finset.prod_coe_sort I (fun i => groupedLowerCut p.gap (-p.lower) (-θ i)))
    let e₀ : Fin 2 ≃ ↥I := (finCongr hCard.symm).trans I.equivFin.symm
    have hN : Fintype.card (Fin 2 ≃ ↥I) = 2 := by
      simpa only [Fintype.card_fin, Nat.factorial_two] using Fintype.card_equiv e₀
    simp only [hTerm, Finset.sum_const, Finset.card_univ, hN, nsmul_eq_mul, Nat.cast_ofNat]
    unfold B
    ring
  · rw [cubeRootQuarticMarkWeight, ite_eq_right hCard, cubeRootProjectedMarkWeight_eq_zero_of_card_ne _ hCard]
/-- The absolute value of the four-factor projected mark is at most one. -/
theorem abs_cubeRootQuarticProjectedMark_le_one (p : CubeRootParameters c) (a : Fin 2 → ℝ) :
    |cubeRootQuarticProjectedMark p a| ≤ 1 := by
  have hProd₀ : 0 ≤ ∏ i, groupedLowerCut p.gap (-p.lower) (-(a i)) :=
    Finset.prod_nonneg (fun _ _ => Real.smoothTransition.nonneg _)
  have hProd₁ : (∏ i, groupedLowerCut p.gap (-p.lower) (-(a i))) ≤ 1 :=
    Finset.prod_le_one₀ (fun _ _ => Real.smoothTransition.nonneg _) (fun _ _ => Real.smoothTransition.le_one _)
  have hCut₀ : 0 ≤ groupedLowerCut p.gap (1 / 2) (∑ i, a i) := Real.smoothTransition.nonneg _
  unfold cubeRootQuarticProjectedMark
  rw [abs_of_nonneg (mul_nonneg hCut₀ hProd₀)]
  exact (mul_le_of_le_one_right hCut₀ hProd₁).trans (Real.smoothTransition.le_one _)
/-- Split the unrestricted four-factor marked sum at the long-variable cutoff using its two-coordinate projection. -/
theorem eventually_cubeRootQuarticMarkedRaw_eq_long_add_short (s : DualHeightParameters) (p : CubeRootParameters c) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X → ∀ θ : Circle,
      cubeRootMarkedSumOfDeletion x p p.compensationRoughExponent (cubeRootQuarticMarkWeight p) (fun _ _ => 1) θ =
        cubeRootProjectedMarkedLongSum s x p p.compensationRoughExponent (cubeRootQuarticProjectedMark p) θ +
        cubeRootProjectedMarkedShortSum s x p p.compensationRoughExponent (cubeRootQuarticProjectedMark p) θ := by
  rw [cubeRootQuarticMarkWeight_eq_projected]
  exact eventually_cubeRootProjectedMarkedRaw_eq_long_add_short s p p.compensationRoughExponent_bounds.1.le
    (by decide) (cubeRootQuarticProjectedMark p)
/-- The long part of the four-factor marked sum has the required dual-height mean saving. -/
theorem hasDualHeightMeanSaving_cubeRootQuarticMarkedLongSum (s : DualHeightParameters) (p : CubeRootParameters c) :
    HasDualHeightMeanSaving s (fun x θ =>
      cubeRootProjectedMarkedLongSum s x p p.compensationRoughExponent (cubeRootQuarticProjectedMark p) θ) :=
  hasDualHeightMeanSaving_cubeRootProjectedMarkedLongSum s p p.compensationRoughExponent
    (cubeRootQuarticProjectedMark p) zero_le_one (abs_cubeRootQuarticProjectedMark_le_one p)
/-- The short and omitted terms supply the remaining hypotheses for a mean saving on the four-factor marked signal. -/
theorem cubeRootQuarticMarked_hasDualHeightMeanSaving_of_short_and_omissions
    (s : DualHeightParameters) (p : CubeRootParameters c)
    (hShort : HasDualHeightMeanSaving s (fun x θ =>
      cubeRootProjectedMarkedShortSum s x p p.compensationRoughExponent (cubeRootQuarticProjectedMark p) θ))
    (hOmit : HasDualHeightMeanSaving s (fun x θ => cubeRootMarkedSumOfDeletion x p p.compensationRoughExponent
      (cubeRootQuarticMarkWeight p) (fun _ t => cubeRootDeletionOmissionWeight p t) θ)) :
    HasDualHeightMeanSaving s (fun x θ => ∑ n ∈ Icc 1 x.H0,
      (cubeRootMarkedCoefficient x p p.compensationRoughExponent (cubeRootQuarticMarkWeight p) n : ℂ) * frequency n θ) := by
  simp only [cubeRootQuarticMarkWeight_eq_projected] at hOmit ⊢
  exact cubeRootProjectedMarked_hasDualHeightMeanSaving_of_short_and_omissions s p p.compensationRoughExponent_bounds.1.le
    (by decide) (cubeRootQuarticProjectedMark p) zero_le_one (abs_cubeRootQuarticProjectedMark_le_one p) hShort hOmit

/-- The two residual sums are the inputs for the actual negative four-factor
mode in the comparison that enters the cumulative bound. -/
theorem cubeRootPrefixMarkedSide31_quartic_exclusion_of_short_and_omissions
    (s : DualHeightParameters) (p : CubeRootParameters .saving31Over200)
    (b d : CubeRootOrderedRegionIndex → ℝ) (i : CubeRootOrderedRegionIndex)
    (hi : i ∈ cubeRootOrderedRegionIndices ∧ (cubeRootClosedRegion p i.2).Nonempty) (hFour : i.1 = 4)
    (g : ArcSignal)
    (hShort : HasDualHeightMeanSaving s (fun x θ =>
      cubeRootProjectedMarkedShortSum s x p p.compensationRoughExponent (cubeRootQuarticProjectedMark p) θ))
    (hOmit : HasDualHeightMeanSaving s (fun x θ => cubeRootMarkedSumOfDeletion x p p.compensationRoughExponent
      (cubeRootQuarticMarkWeight p) (fun _ t => cubeRootDeletionOmissionWeight p t) θ)) :
    HasDualHeightExclusion s ((cubeRootPrefixMarkedSide31 p .negative b d).markSignal p i) g := by
  have hMean := cubeRootQuarticMarked_hasDualHeightMeanSaving_of_short_and_omissions s p hShort hOmit
  refine (hMean.congr (fun x θ => ?_)).excludes g
  simp [cubeRootPrefixMarkedSide31, CubeRootMarkedSide.ofOrderedRegions, CubeRootMarkedSide.markSignal,
    cubeRootCoefficientSignal, cubeRootPrefixModeMark31, hi, hFour]

end LeanGoldbach
