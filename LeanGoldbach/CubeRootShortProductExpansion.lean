/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSeparatedSampling
import LeanGoldbach.CubeRootCompensationSampling

/-! Exact divisor-prefix expansion of the short free quotients. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Pairs of positive factors with product at most N and second factor below the short cutoff. -/
private def shortRoughDivisorPairs (N L : ℕ) : Finset (ℕ × ℕ) :=
  (Icc 1 N ×ˢ Icc 1 N).filter fun t => t.2 < L ∧ t.1 * t.2 ≤ N
/-- The short factor pairs in which the second factor already reaches the threshold T. -/
private def shortRoughDirectPairs (N L : ℕ) (T : ℝ) : Finset (ℕ × ℕ) :=
  (shortRoughDivisorPairs N L).filter fun t => T ≤ (t.2 : ℝ)
/-- All triples of positive integers up to N from which the ordered prefix factorization is chosen. -/
private def shortRoughPrefixTriples (N : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  Icc 1 N ×ˢ (Icc 1 N ×ˢ Icc 1 N)
/-- Factorizations in which adjoining the pivot prime to the prefix first makes the short factor reach T. -/
private def shortRoughPrefixPairs (N L : ℕ) (T : ℝ) : Finset ((ℕ × ℕ × ℕ) × ℕ) := by
  classical
  exact (shortRoughPrefixTriples N ×ˢ Icc 1 N).filter fun ⟨⟨d₁, q, d₂⟩, v⟩ =>
    d₁ * q * d₂ * v ≤ N ∧ v < L ∧ q.Prime ∧
      (v : ℝ) * d₁ < T ∧ T ≤ (v : ℝ) * d₁ * q ∧
        (∀ p ∈ d₁.primeFactors, p < q) ∧ (∀ p ∈ d₂.primeFactors, q < p)
/-- For an ordered squarefree factorization the prefix before q is the product of the prime factors below q. -/
private theorem prefix_eq_product_filter {d d₁ q d₂ : ℕ} (hd : Squarefree d)
    (he : d₁ * q * d₂ = d) (hd₁ : 0 < d₁) (hq : q.Prime) (hd₂ : 0 < d₂)
    (hBefore : ∀ p ∈ d₁.primeFactors, p < q) (hAfter : ∀ p ∈ d₂.primeFactors, q < p) :
    d₁ = ∏ p ∈ d.primeFactors with p < q, p := by
  have hDvd : d₁ ∣ d := by
    rw [← he]
    exact (dvd_mul_right d₁ q).trans (dvd_mul_right _ d₂)
  have hD₁ := hd.squarefree_of_dvd hDvd
  have hFactors : d.primeFactors = d₁.primeFactors ∪ {q} ∪ d₂.primeFactors := by
    rw [← he, Nat.primeFactors_mul (Nat.mul_pos hd₁ hq.pos).ne' hd₂.ne',
      Nat.primeFactors_mul hd₁.ne' hq.ne_zero, hq.primeFactors]
  have hSet : d.primeFactors.filter (fun p => p < q) = d₁.primeFactors := by
    ext p
    rw [mem_filter, hFactors]
    simp only [mem_union, mem_singleton]
    constructor
    · rintro ⟨(hp | hp), hlt⟩
      · rcases hp with hp | rfl
        · exact hp
        · exact (lt_irrefl _ hlt).elim
      · exact ((hAfter p hp).not_gt hlt).elim
    · exact fun hp => ⟨Or.inl (Or.inl hp), hBefore p hp⟩
  rw [hSet, Nat.prod_primeFactors_of_squarefree hD₁]
/-- The first threshold crossing in the increasing prime factors of a squarefree divisor determines the prefix, pivot and suffix uniquely. -/
private theorem firstPrefix_unique {d v d₁ q d₂ e₁ r e₂ : ℕ} {T : ℝ} (hd : Squarefree d)
    (hv : (v : ℝ) < T) (hT : T ≤ (v : ℝ) * d)
    (hD : d₁ * q * d₂ = d) (hD₁ : 0 < d₁) (hQ : q.Prime) (hD₂ : 0 < d₂)
    (hQlo : (v : ℝ) * d₁ < T) (hQhi : T ≤ (v : ℝ) * d₁ * q)
    (hDlo : ∀ p ∈ d₁.primeFactors, p < q) (hDhi : ∀ p ∈ d₂.primeFactors, q < p)
    (hE : e₁ * r * e₂ = d) (hE₁ : 0 < e₁) (hR : r.Prime) (hE₂ : 0 < e₂)
    (hRlo : (v : ℝ) * e₁ < T) (hRhi : T ≤ (v : ℝ) * e₁ * r)
    (hElo : ∀ p ∈ e₁.primeFactors, p < r) (hEhi : ∀ p ∈ e₂.primeFactors, r < p) :
    (d₁, q, d₂) = (e₁, r, e₂) := by
  obtain ⟨t, _, hUnique⟩ := exists_unique_roughDivisor_prefix hd hv hT
  have hQmem : q ∈ d.primeFactors := Nat.mem_primeFactors.mpr
    ⟨hQ, hD ▸ ((dvd_mul_left q d₁).trans (dvd_mul_right _ d₂)), hd.ne_zero⟩
  have hRmem : r ∈ d.primeFactors := Nat.mem_primeFactors.mpr
    ⟨hR, hE ▸ ((dvd_mul_left r e₁).trans (dvd_mul_right _ e₂)), hd.ne_zero⟩
  have hEq : q = r := (hUnique q ⟨d₁, d₂, hD.symm, hD₁, hD₂, hQmem, hDlo, hDhi, hQlo, hQhi⟩).trans
    (hUnique r ⟨e₁, e₂, hE.symm, hE₁, hE₂, hRmem, hElo, hEhi, hRlo, hRhi⟩).symm
  subst r
  have hSame := (prefix_eq_product_filter hd hD hD₁ hQ hD₂ hDlo hDhi).trans
    (prefix_eq_product_filter hd hE hE₁ hR hE₂ hElo hEhi).symm
  subst e₁
  have hEnd := Nat.mul_left_cancel (Nat.mul_pos hD₁ hQ.pos) (hD.trans hE.symm)
  subst e₂
  rfl
/-- Reindexes the nested short-divisor sum as a sum over positive factor pairs. -/
private theorem sum_shortRoughDivisorPairs {R : Type*} [AddCommMonoid R]
    (N L : ℕ) (F : ℕ → ℕ → R) :
    (∑ d ∈ Icc 1 N, ∑ v ∈ Icc 1 (N / d) with v < L, F d v) =
      ∑ t ∈ shortRoughDivisorPairs N L, F t.1 t.2 := by
  have hSet (d : ℕ) (hd : d ∈ Icc 1 N) :
      (Icc 1 (N / d)).filter (fun v => v < L) = (Icc 1 N).filter (fun v => v < L ∧ d * v ≤ N) := by
    ext v
    have hd₀ : 0 < d := (mem_Icc.mp hd).1
    have hDiv := Nat.div_le_self N d
    simp only [mem_filter, mem_Icc, Nat.le_div_iff_mul_le hd₀, Nat.mul_comm (m := v) (n := d)]
    exact ⟨fun h => ⟨⟨h.1.1, ((Nat.le_div_iff_mul_le hd₀).mpr (by omega)).trans hDiv⟩, h.2, h.1.2⟩,
      fun h => ⟨⟨h.1.1, h.2.2⟩, h.2.1⟩⟩
  unfold shortRoughDivisorPairs
  rw [Finset.sum_filter, Finset.sum_product]
  exact Finset.sum_congr rfl fun d hd => by rw [hSet d hd, Finset.sum_filter]

/-- The terms whose free quotient alone reaches the lower end of the window. -/
def cubeRootShortRoughDirectSum (x : Scale) (y T : ℝ) (L a : ℕ) (weight : ℕ → ℂ)
    (θ : Circle) : ℂ :=
  ∑ t ∈ shortRoughDirectPairs (x.H0 / a) L T,
    (cubeRootRoughDivisorWeight y t.1 : ℂ) * weight (t.1 * t.2) *
      (x.damping (a * (t.1 * t.2) : ℕ) : ℂ) * frequency (↑(a * (t.1 * t.2) : ℕ)) θ

/-- The remaining terms, indexed by the first crossing `v * d₁ * q` and
the primes of the divisor strictly above the pivot `q`. -/
def cubeRootShortRoughPrefixSum (x : Scale) (y T : ℝ) (L a : ℕ) (weight : ℕ → ℂ)
    (θ : Circle) : ℂ :=
  ∑ t ∈ shortRoughPrefixPairs (x.H0 / a) L T,
    let d₁ := t.1.1
    let q := t.1.2.1
    let d₂ := t.1.2.2
    let n := d₁ * q * d₂ * t.2
    ((cubeRootRoughDivisorWeight y d₁ * cubeRootRoughDivisorWeight y q * cubeRootRoughDivisorWeight y d₂ : ℝ) : ℂ) *
      weight n * (x.damping (a * n : ℕ) : ℂ) * frequency (↑(a * n : ℕ)) θ

set_option maxHeartbeats 900000 in
/-- A supported short divisor term contributes once, either directly or with
its unique first crossing. The pivot split preserves the smooth sieve weight. -/
theorem cubeRootShortRoughSum_eq_direct_add_prefix (x : Scale) (y T : ℝ) (L a : ℕ)
    (weight : ℕ → ℂ) (hWeight : ∀ n : ℕ, weight n ≠ 0 → T ≤ (n : ℝ)) (θ : Circle) :
    cubeRootShortRoughSum x y L a weight θ =
      cubeRootShortRoughDirectSum x y T L a weight θ + cubeRootShortRoughPrefixSum x y T L a weight θ := by
  classical
  let N := x.H0 / a
  let F (t : ℕ × ℕ) : ℂ := (cubeRootRoughDivisorWeight y t.1 : ℂ) * weight (t.1 * t.2) *
    (x.damping (a * (t.1 * t.2) : ℕ) : ℂ) * frequency (↑(a * (t.1 * t.2) : ℕ)) θ
  rw [cubeRootShortRoughSum_eq_sum_quotients, sum_shortRoughDivisorPairs N L (fun d v => F (d, v))]
  let B := (shortRoughDivisorPairs N L).filter fun t => ¬T ≤ (t.2 : ℝ)
  have hSplit : (∑ t ∈ shortRoughDivisorPairs N L, F t) =
      (∑ t ∈ shortRoughDirectPairs N L T, F t) + ∑ t ∈ B, F t :=
    (Finset.sum_filter_add_sum_filter_not _ _ _).symm
  rw [hSplit, cubeRootShortRoughDirectSum, add_right_inj]
  let P := shortRoughPrefixPairs N L T
  let pack (t : (ℕ × ℕ × ℕ) × ℕ) : ℕ × ℕ := (t.1.1 * t.1.2.1 * t.1.2.2, t.2)
  have hDecomp (t : (ℕ × ℕ × ℕ) × ℕ) (ht : t ∈ P) :
      cubeRootRoughDivisorWeight y (pack t).1 =
        cubeRootRoughDivisorWeight y t.1.1 * cubeRootRoughDivisorWeight y t.1.2.1 *
          cubeRootRoughDivisorWeight y t.1.2.2 := by
    obtain ⟨hEntries, _, _, hPrime, _, _, hBefore, hAfter⟩ := mem_filter.mp ht
    have hLeft := (mem_product.mp hEntries).1
    exact cubeRootRoughDivisorWeight_of_ordered_factors y (mem_Icc.mp (mem_product.mp hLeft).1).1
      hPrime (mem_Icc.mp (mem_product.mp (mem_product.mp hLeft).2).2).1 hBefore hAfter
  have hValue : cubeRootShortRoughPrefixSum x y T L a weight θ = ∑ t ∈ P, F (pack t) := by
    refine Finset.sum_congr rfl (fun t ht => ?_)
    simp only [F, hDecomp t ht, pack]
  rw [hValue]
  change (∑ t ∈ B, F t) = ∑ t ∈ P, F (pack t)
  rw [← Finset.sum_filter_ne_zero, ← Finset.sum_filter_ne_zero (s := P)]
  symm
  refine Finset.sum_bij (fun t _ => pack t) ?_ ?_ ?_ (fun _ _ => rfl)
  · rintro ⟨⟨d₁, q, d₂⟩, v⟩ ht
    obtain ⟨hP, hNZ⟩ := mem_filter.mp ht
    obtain ⟨hEntries, hProd, hShort, hQ, hLo, hHi, hBefore, hAfter⟩ := mem_filter.mp hP
    obtain ⟨hD, hV⟩ := mem_product.mp hEntries
    have hD₁ : 0 < d₁ := (mem_Icc.mp (mem_product.mp hD).1).1
    have hD₂ : 0 < d₂ := (mem_Icc.mp (mem_product.mp (mem_product.mp hD).2).2).1
    have hD₀ := Nat.mul_pos (Nat.mul_pos hD₁ hQ.pos) hD₂
    have hDv := (mem_Icc.mp hV).1
    have hv : (v : ℝ) < T := (le_mul_of_one_le_right (Nat.cast_nonneg v) (Nat.one_le_cast.mpr hD₁)).trans_lt hLo
    exact mem_filter.mpr ⟨mem_filter.mpr ⟨mem_filter.mpr ⟨mem_product.mpr
      ⟨mem_Icc.mpr ⟨hD₀, (Nat.le_mul_of_pos_right _ hDv).trans hProd⟩, hV⟩, hShort, hProd⟩,
        hv.not_ge⟩, hNZ⟩
  · rintro ⟨⟨d₁, q, d₂⟩, v⟩ ht ⟨⟨e₁, r, e₂⟩, w⟩ hu he
    change (d₁ * q * d₂, v) = (e₁ * r * e₂, w) at he
    have hD := congrArg Prod.fst he
    have hV := congrArg Prod.snd he
    dsimp only at hD hV
    subst w
    obtain ⟨hP, hNZ⟩ := mem_filter.mp ht
    obtain ⟨hQ, _⟩ := mem_filter.mp hu
    obtain ⟨hDentries, _, _, hPrime, hLo, hHi, hBefore, hAfter⟩ := mem_filter.mp hP
    obtain ⟨hEentries, _, _, hR, hLo', hHi', hBefore', hAfter'⟩ := mem_filter.mp hQ
    have hDpre := (mem_product.mp hDentries).1
    have hEpre := (mem_product.mp hEentries).1
    have hD₁ : 0 < d₁ := (mem_Icc.mp (mem_product.mp hDpre).1).1
    have hD₂ : 0 < d₂ := (mem_Icc.mp (mem_product.mp (mem_product.mp hDpre).2).2).1
    have hE₁ : 0 < e₁ := (mem_Icc.mp (mem_product.mp hEpre).1).1
    have hE₂ : 0 < e₂ := (mem_Icc.mp (mem_product.mp (mem_product.mp hEpre).2).2).1
    have hS : cubeRootRoughDivisorWeight y (d₁ * q * d₂) ≠ 0 := fun h => hNZ (by simp [F, pack, h])
    have hW : weight (d₁ * q * d₂ * v) ≠ 0 := fun h => hNZ (by simp [F, pack, h])
    have hVolt : (v : ℝ) < T := (le_mul_of_one_le_right (Nat.cast_nonneg v) (Nat.one_le_cast.mpr hD₁)).trans_lt hLo
    have hT : T ≤ (v : ℝ) * ((d₁ * q * d₂ : ℕ) : ℝ) := by rw [← Nat.cast_mul, mul_comm]; exact hWeight _ hW
    have hEq := firstPrefix_unique (cubeRootRoughDivisorWeight_squarefree_of_ne_zero hS) hVolt hT
      rfl hD₁ hPrime hD₂ hLo hHi hBefore hAfter hD.symm hE₁ hR hE₂ hLo' hHi' hBefore' hAfter'
    exact Prod.ext hEq rfl
  · rintro ⟨d, v⟩ ht
    obtain ⟨hB, hNZ⟩ := mem_filter.mp ht
    obtain ⟨hV, hSmall⟩ := mem_filter.mp hB
    obtain ⟨hEntries, hShort, hProd⟩ := mem_filter.mp hV
    obtain ⟨hd, hv⟩ := mem_product.mp hEntries
    have hd₀ := (mem_Icc.mp hd).1
    have hS : cubeRootRoughDivisorWeight y d ≠ 0 := fun h => hNZ (by simp [F, h])
    have hW : weight (d * v) ≠ 0 := fun h => hNZ (by simp [F, h])
    have hT : T ≤ (v : ℝ) * d := by rw [← Nat.cast_mul, mul_comm]; exact hWeight _ hW
    obtain ⟨q, ⟨d₁, d₂, hD, hD₁, hD₂, hQ, hBefore, hAfter, hLo, hHi⟩, _⟩ :=
      exists_unique_roughDivisor_prefix (cubeRootRoughDivisorWeight_squarefree_of_ne_zero hS) (lt_of_not_ge hSmall) hT
    have hPrime := Nat.prime_of_mem_primeFactors hQ
    have hD₁N : d₁ ≤ N := (Nat.le_of_dvd hd₀ (hD ▸ (dvd_mul_right d₁ q |>.trans (dvd_mul_right _ d₂)))).trans
      (mem_Icc.mp hd).2
    have hQN : q ≤ N := (Nat.le_of_dvd hd₀ (Nat.dvd_of_mem_primeFactors hQ)).trans (mem_Icc.mp hd).2
    have hD₂N : d₂ ≤ N := (Nat.le_of_dvd hd₀ (hD ▸ dvd_mul_left d₂ (d₁ * q))).trans (mem_Icc.mp hd).2
    refine ⟨((d₁, q, d₂), v), mem_filter.mpr ⟨?_, ?_⟩, Prod.ext hD.symm rfl⟩
    · exact mem_filter.mpr ⟨mem_product.mpr ⟨mem_product.mpr ⟨mem_Icc.mpr ⟨hD₁, hD₁N⟩,
        mem_product.mpr ⟨mem_Icc.mpr ⟨hPrime.pos, hQN⟩, mem_Icc.mpr ⟨hD₂, hD₂N⟩⟩⟩, hv⟩,
        hD ▸ hProd, hShort, hPrime, hLo, hHi, hBefore, hAfter⟩
    · simpa only [pack, ← hD] using hNZ

variable {c : CubeRootCase}
/-- A nonzero projected cofactor base weight forces its argument to be at least X raised to the lower exponent. -/
private theorem cubeRootProjectedCofactorBaseWeight_support (x : Scale) (p : CubeRootParameters c)
    {r : ℕ} (mark : (Fin r → ℝ) → ℝ) (a : Fin r → ℕ) {n : ℕ}
    (h : cubeRootProjectedCofactorBaseWeight x p mark a n ≠ 0) : x.X ^ p.lower ≤ (n : ℝ) := by
  have hn : 0 < n := by
    by_contra! hn
    have hn₀ : n = 0 := by omega
    exact h (by simp [hn₀, cubeRootProjectedCofactorBaseWeight, cubeRootMarkedCofactorWeight])
  have hCofactor : cubeRootMarkedCofactorWeight x p (∏ i, a i) n ≠ 0 :=
    fun h0 => h (by simp only [cubeRootProjectedCofactorBaseWeight, h0, zero_mul, Complex.ofReal_zero])
  have hCut := groupedLowerCut_lt_of_ne_zero p.gap_pos (mul_ne_zero_iff.mp hCofactor).2
  have hWidth : p.width = p.upper - p.lower := rfl
  have hScale : p.lower ≤ roughAtomScale x n := by
    linarith only [hWidth, hCut, p.width_bounds.1, p.gap_lt]
  have hX₁ : 1 < x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans hX₁
  calc
    _ ≤ x.X ^ roughAtomScale x n := Real.rpow_le_rpow_of_exponent_le hX₁.le hScale
    _ = _ := by unfold roughAtomScale; rw [Real.rpow_def_of_pos hX,
      mul_div_cancel₀ _ (Real.log_pos hX₁).ne', Real.exp_log (Nat.cast_pos.mpr hn)]
/-- The direct part of the projected marked short sum, summed over all marked tuples. -/
def cubeRootProjectedMarkedShortDirectSum (s : DualHeightParameters) (x : Scale)
    (p : CubeRootParameters c) (z : ℝ) {r : ℕ} (mark : (Fin r → ℝ) → ℝ) (θ : Circle) : ℂ :=
  ∑ a ∈ Fintype.piFinset (fun _ : Fin r => Icc 1 x.H0),
    cubeRootShortRoughDirectSum x (x.X ^ z) (x.X ^ p.lower) (s.longTypeICutoff x)
      (∏ i, a i) (cubeRootProjectedCofactorBaseWeight x p mark a) θ
/-- The first-crossing prefix part of the projected marked short sum, summed over all marked tuples. -/
def cubeRootProjectedMarkedShortPrefixSum (s : DualHeightParameters) (x : Scale)
    (p : CubeRootParameters c) (z : ℝ) {r : ℕ} (mark : (Fin r → ℝ) → ℝ) (θ : Circle) : ℂ :=
  ∑ a ∈ Fintype.piFinset (fun _ : Fin r => Icc 1 x.H0),
    cubeRootShortRoughPrefixSum x (x.X ^ z) (x.X ^ p.lower) (s.longTypeICutoff x)
      (∏ i, a i) (cubeRootProjectedCofactorBaseWeight x p mark a) θ

/-- The decomposition uses the weight of the actual marked sum, with its
cofactor length cutoff providing the crossing condition. -/
theorem cubeRootProjectedMarkedShortSum_eq_direct_add_prefix (s : DualHeightParameters)
    (x : Scale) (p : CubeRootParameters c) (z : ℝ) {r : ℕ} (mark : (Fin r → ℝ) → ℝ) (θ : Circle) :
    cubeRootProjectedMarkedShortSum s x p z mark θ =
      cubeRootProjectedMarkedShortDirectSum s x p z mark θ +
        cubeRootProjectedMarkedShortPrefixSum s x p z mark θ := by
  unfold cubeRootProjectedMarkedShortDirectSum cubeRootProjectedMarkedShortPrefixSum
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  exact cubeRootShortRoughSum_eq_direct_add_prefix x _ _ _ _ _
    (fun _ => cubeRootProjectedCofactorBaseWeight_support x p mark a) θ
/-- Left factors lying above the lower power threshold and below the long Type I cutoff. -/
private def shortDirectLeft (x : Scale) (s : DualHeightParameters) (p : CubeRootParameters c) : Finset ℕ :=
  (Icc 1 x.H0).filter fun v => v < s.longTypeICutoff x ∧ x.X ^ p.lower ≤ (v : ℝ)
/-- Right-hand data consisting of a marked tuple and an extra positive factor with total product at most N. -/
private def shortProductRight {r : ℕ} (N : ℕ) : Finset ((Fin r → ℕ) × ℕ) :=
  (Fintype.piFinset (fun _ : Fin r => Icc 1 N) ×ˢ Icc 1 N).filter fun t =>
    (∏ i, t.1 i) * t.2 ≤ N
/-- The product of the marked tuple and the extra right factor. -/
private def shortRightProduct {r : ℕ} (t : (Fin r → ℕ) × ℕ) : ℕ := (∏ i, t.1 i) * t.2
/-- Records positivity of the right factors and bounds their combined product between the extra factor and N. -/
private theorem shortProductRight_data {r N : ℕ} {t : (Fin r → ℕ) × ℕ} (ht : t ∈ shortProductRight N) :
    (∀ i, 0 < t.1 i) ∧ 0 < t.2 ∧ t.2 ≤ shortRightProduct t ∧ shortRightProduct t ≤ N := by
  obtain ⟨hEntries, hProd⟩ := mem_filter.mp ht
  obtain ⟨ha, hd⟩ := mem_product.mp hEntries
  have hPos (i : Fin r) : 0 < t.1 i := (mem_Icc.mp (Fintype.mem_piFinset.mp ha i)).1
  exact ⟨hPos, (mem_Icc.mp hd).1, Nat.le_mul_of_pos_left _ (Finset.prod_pos fun i _ => hPos i), hProd⟩
/-- Reindexes the direct sum by its left factor and the marked right data, retaining the total product constraint. -/
private theorem sum_projectedDirectPairs {R : Type*} [AddCommMonoid R] {r : ℕ}
    (x : Scale) (s : DualHeightParameters) (p : CubeRootParameters c)
    (F : ℕ → ((Fin r → ℕ) × ℕ) → R) :
    (∑ a ∈ Fintype.piFinset (fun _ : Fin r => Icc 1 x.H0),
      ∑ t ∈ shortRoughDirectPairs (x.H0 / (∏ i, a i)) (s.longTypeICutoff x) (x.X ^ p.lower), F t.2 (a, t.1)) =
        ∑ v ∈ shortDirectLeft x s p, ∑ t ∈ shortProductRight x.H0,
          if v * shortRightProduct t ≤ x.H0 then F v t else 0 := by
  let N := x.H0
  let U := (Fintype.piFinset (fun _ : Fin r => Icc 1 N)).sigma fun a =>
    shortRoughDirectPairs (N / (∏ i, a i)) (s.longTypeICutoff x) (x.X ^ p.lower)
  let V := (shortDirectLeft x s p ×ˢ shortProductRight (r := r) N).filter fun t =>
    t.1 * shortRightProduct t.2 ≤ N
  let pack (t : Σ _a : Fin r → ℕ, ℕ × ℕ) : ℕ × ((Fin r → ℕ) × ℕ) := (t.2.2, (t.1, t.2.1))
  let unpack (t : ℕ × ((Fin r → ℕ) × ℕ)) : Σ _a : Fin r → ℕ, ℕ × ℕ := ⟨t.2.1, t.2.2, t.1⟩
  calc
    _ = ∑ t ∈ U, F t.2.2 (t.1, t.2.1) := by rw [Finset.sum_sigma]
    _ = ∑ t ∈ V, F t.1 t.2 := by
      refine Finset.sum_bij' (fun t _ => pack t) (fun t _ => unpack t) ?_ ?_ (fun _ _ => rfl)
        (fun _ _ => rfl) (fun _ _ => rfl)
      · rintro ⟨a, d, v⟩ ht
        obtain ⟨hA, ht⟩ := mem_sigma.mp ht
        obtain ⟨ht, hT⟩ := mem_filter.mp ht
        obtain ⟨hEntries, hShort, hProd⟩ := mem_filter.mp ht
        obtain ⟨hd, hv⟩ := mem_product.mp hEntries
        have ha₀ : 0 < ∏ i, a i := Finset.prod_pos fun i _ => (mem_Icc.mp (Fintype.mem_piFinset.mp hA i)).1
        have hTotal : v * ((∏ i, a i) * d) ≤ N := by
          rw [show v * ((∏ i, a i) * d) = (d * v) * (∏ i, a i) by ac_rfl]
          exact (Nat.le_div_iff_mul_le ha₀).mp hProd
        have hV : v ∈ Icc 1 N := mem_Icc.mpr ⟨(mem_Icc.mp hv).1,
          (mem_Icc.mp hv).2.trans (Nat.div_le_self _ _)⟩
        have hD : d ∈ Icc 1 N := mem_Icc.mpr ⟨(mem_Icc.mp hd).1,
          (mem_Icc.mp hd).2.trans (Nat.div_le_self _ _)⟩
        have hRight : shortRightProduct (a, d) ≤ N :=
          (Nat.le_mul_of_pos_left _ (mem_Icc.mp hv).1).trans hTotal
        exact mem_filter.mpr ⟨mem_product.mpr ⟨mem_filter.mpr ⟨hV, hShort, hT⟩,
          mem_filter.mpr ⟨mem_product.mpr ⟨hA, hD⟩, hRight⟩⟩, hTotal⟩
      · rintro ⟨v, a, d⟩ ht
        obtain ⟨hEntries, hTot⟩ := mem_filter.mp ht
        obtain ⟨hV, hRight⟩ := mem_product.mp hEntries
        obtain ⟨hv, hShort, hT⟩ := mem_filter.mp hV
        obtain ⟨hRightEntries, hR⟩ := mem_filter.mp hRight
        obtain ⟨ha, hd⟩ := mem_product.mp hRightEntries
        have ha₀ : 0 < ∏ i, a i := Finset.prod_pos fun i _ => (mem_Icc.mp (Fintype.mem_piFinset.mp ha i)).1
        have hProd : d * v ≤ N / (∏ i, a i) := (Nat.le_div_iff_mul_le ha₀).mpr (by
          change v * ((∏ i, a i) * d) ≤ N at hTot
          simpa only [mul_comm, mul_assoc, mul_left_comm] using hTot)
        have hD : d ∈ Icc 1 (N / (∏ i, a i)) := mem_Icc.mpr ⟨(mem_Icc.mp hd).1,
          (Nat.le_mul_of_pos_right _ (mem_Icc.mp hv).1).trans hProd⟩
        have hV' : v ∈ Icc 1 (N / (∏ i, a i)) := mem_Icc.mpr ⟨(mem_Icc.mp hv).1,
          (Nat.le_mul_of_pos_left _ (mem_Icc.mp hd).1).trans hProd⟩
        exact mem_sigma.mpr ⟨ha, mem_filter.mpr ⟨mem_filter.mpr
          ⟨mem_product.mpr ⟨hD, hV'⟩, hShort, hProd⟩, hT⟩⟩
    _ = _ := by rw [Finset.sum_filter, Finset.sum_product]
/-- The smooth lower cutoff evaluated at the logarithmic scale of the cofactor. -/
private def shortCofactorCut (x : Scale) (p : CubeRootParameters c) (n : ℕ) : ℝ :=
  groupedLowerCut p.gap p.upper (roughAtomScale x n)
/-- The product-window and logarithmic weight with a prescribed cofactor cutoff and truncation at the sampling height. -/
private def shortProductWeightFor (x : Scale) (W : ℕ → ℝ) (m n d : ℕ) : ℂ :=
  ((if m * n ≤ x.H0 then roughProductWindow x (m * n : ℕ) else 0 : ℝ) : ℂ) *
    (W (min x.H0 (m * d)) : ℂ) * (Real.log (min x.H0 (m * n) : ℕ) : ℂ)
/-- The short-product weight obtained by using the smooth cube-root cofactor cutoff. -/
private def shortProductWeight (x : Scale) (p : CubeRootParameters c) (m n d : ℕ) : ℂ :=
  shortProductWeightFor x (shortCofactorCut x p) m n d
/-- Weights the extra right factor by its rough divisor weight and the marked tuple by a prescribed function. -/
private def shortRightWeightFor (x : Scale) (z : ℝ) {r : ℕ} (M : (Fin r → ℕ) → ℝ)
    (t : (Fin r → ℕ) × ℕ) : ℂ :=
  (cubeRootRoughDivisorWeight (x.X ^ z) t.2 : ℂ) * (M t.1 : ℂ)
/-- The right-hand weight specialized to the product mark of a projected tuple. -/
private def shortRightWeight (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    {r : ℕ} (mark : (Fin r → ℝ) → ℝ) (t : (Fin r → ℕ) × ℕ) : ℂ :=
  shortRightWeightFor x z (cubeRootProjectedMarkProductWeight x p mark) t
/-- Weights a marked tuple and cofactor by the rough cofactor window and the tuple weight. -/
private def weightedRoughBase (x : Scale) (W : ℕ → ℝ) {r : ℕ} (M : (Fin r → ℕ) → ℝ)
    (a : Fin r → ℕ) (n : ℕ) : ℂ :=
  (roughCofactorWindowWeight x W (∏ i, a i) n * M a : ℝ)
/-- The weighted direct short sum with independently specified tuple weight and cofactor window. -/
private def weightedShortRoughDirectSum (s : DualHeightParameters) (x : Scale)
    (p : CubeRootParameters c) (z : ℝ) {r : ℕ} (M : (Fin r → ℕ) → ℝ) (W : ℕ → ℝ) (θ : Circle) : ℂ :=
  ∑ a ∈ markedProductTuples r x.H0,
    cubeRootShortRoughDirectSum x (x.X ^ z) (x.X ^ p.lower) (s.longTypeICutoff x)
      (∏ i, a i) (weightedRoughBase x W M a) θ

/-- On the direct part, the free quotient is the short variable and the
product of the marked tuple and the small-prime divisor is the other variable. -/
private theorem weightedShortRoughDirectSum_eq_products (s : DualHeightParameters)
    (x : Scale) (p : CubeRootParameters c) (z : ℝ) {r : ℕ} (M : (Fin r → ℕ) → ℝ) (W : ℕ → ℝ) (θ : Circle) :
    weightedShortRoughDirectSum s x p z M W θ =
      ∑ v ∈ shortDirectLeft x s p, ∑ t ∈ shortProductRight x.H0,
        shortRightWeightFor x z M t * shortProductWeightFor x W v (shortRightProduct t) t.2 *
          (x.damping (v * shortRightProduct t : ℕ) : ℂ) * frequency (↑(v * shortRightProduct t : ℕ)) θ := by
  unfold weightedShortRoughDirectSum markedProductTuples cubeRootShortRoughDirectSum
  rw [sum_projectedDirectPairs x s p (fun v t =>
    (cubeRootRoughDivisorWeight (x.X ^ z) t.2 : ℂ) * weightedRoughBase x W M t.1 (t.2 * v) *
      (x.damping ((∏ i, t.1 i) * (t.2 * v) : ℕ) : ℂ) * frequency (↑((∏ i, t.1 i) * (t.2 * v) : ℕ)) θ)]
  refine Finset.sum_congr rfl fun v _ => Finset.sum_congr rfl fun t ht => ?_
  have hd := (shortProductRight_data ht).2.2.1
  by_cases h : v * shortRightProduct t ≤ x.H0
  · have hD : v * t.2 ≤ x.H0 := (Nat.mul_le_mul_left v hd).trans h
    rw [ite_eq_left h, shortProductWeightFor, ite_eq_left h, min_eq_right hD, min_eq_right h]
    simp only [shortRightWeightFor, weightedRoughBase, roughCofactorWindowWeight,
      shortRightProduct, Complex.ofReal_mul, Nat.mul_comm, Nat.mul_left_comm]
    ring
  · simp only [ite_eq_right h, shortProductWeightFor, Complex.ofReal_zero, zero_mul, mul_zero]
/-- Expresses the projected direct short sum as a bilinear sum over short left factors and marked right products. -/
theorem cubeRootProjectedMarkedShortDirectSum_eq_products (s : DualHeightParameters)
    (x : Scale) (p : CubeRootParameters c) (z : ℝ) {r : ℕ} (mark : (Fin r → ℝ) → ℝ) (θ : Circle) :
    cubeRootProjectedMarkedShortDirectSum s x p z mark θ =
      ∑ v ∈ shortDirectLeft x s p, ∑ t ∈ shortProductRight x.H0,
        shortRightWeight x p z mark t * shortProductWeight x p v (shortRightProduct t) t.2 *
          (x.damping (v * shortRightProduct t : ℕ) : ℂ) * frequency (↑(v * shortRightProduct t : ℕ)) θ :=
  weightedShortRoughDirectSum_eq_products s x p z (cubeRootProjectedMarkProductWeight x p mark) (shortCofactorCut x p) θ
/-- Bounds the multiplicity of a right product by its divisor count raised to the number of marked coordinates. -/
private theorem shortRightProduct_fiber_card {r N t : ℕ} :
    ((shortProductRight (r := r) N).filter (fun w => shortRightProduct w = t)).card ≤ t.divisors.card ^ r := by
  calc
    _ ≤ (Fintype.piFinset (fun _ : Fin r => t.divisors)).card := by
      apply Finset.card_le_card_of_injOn Prod.fst
      · intro w hw
        obtain ⟨hW, hProd⟩ := mem_filter.mp hw
        obtain ⟨hPos, hd, _, _⟩ := shortProductRight_data hW
        have ht : 0 < t := hProd ▸ Nat.mul_pos (Finset.prod_pos fun i _ => hPos i) hd
        apply Fintype.mem_piFinset.mpr
        intro i
        refine Nat.mem_divisors.mpr ⟨?_, ht.ne'⟩
        rw [← hProd]
        exact (Finset.dvd_prod_of_mem w.1 (mem_univ i)).trans (dvd_mul_right _ _)
      · rintro ⟨a, d⟩ hw ⟨b, e⟩ hv he
        change a = b at he
        subst b
        let A := ∏ i, a i
        have hA : 0 < A := Finset.prod_pos fun i _ => (shortProductRight_data (mem_filter.mp hw).1).1 i
        have hEq : A * d = A * e := (mem_filter.mp hw).2.trans (mem_filter.mp hv).2.symm
        exact Prod.ext rfl (Nat.mul_left_cancel hA hEq)
    _ = _ := by simp
/-- The real logarithm is monotone on the natural numbers with Lean's value at zero. -/
private theorem monotone_log_nat : Monotone (fun n : ℕ => Real.log n) := by
  intro a b hab
  by_cases ha : a = 0
  · simpa only [ha, Nat.cast_zero, Real.log_zero] using Real.log_natCast_nonneg b
  · exact Real.log_le_log (Nat.cast_pos.mpr (Nat.pos_of_ne_zero ha)) (Nat.cast_le.mpr hab)

set_option maxHeartbeats 750000 in
/-- Obtains a sampled mean saving for a short-product expansion from bilinear control, a left-factor window, fiber bounds and a separated order weight. -/ private theorem hasDualHeightMeanSaving_of_shortProducts {α : Type} (s : DualHeightParameters)
    (hBilinear : HasCubeRootBilinearEstimate s) (z : ℝ) {r : ℕ} (M : Scale → (Fin r → ℕ) → ℝ)
    (W₀ : Scale → ℕ → ℝ) {C : ℝ} (hC : 0 ≤ C) (hM : ∀ x t, |M x t| ≤ C)
    (hMono : ∀ x, Monotone (W₀ x)) (hW₀ : ∀ x n, W₀ x n ∈ Set.Icc 0 1)
    (L : Scale → Finset α) (m : α → ℕ) (u : Scale → α → ℂ)
    (H : Scale → α → ((Fin r → ℕ) × ℕ) → ℂ)
    (hWindow : ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ l ∈ L x,
      (0 < m l ∧ m l ≤ x.H0) ∧ 2 * x.X ^ s.lower ≤ (m l : ℝ) ∧ (m l : ℝ) ≤ x.X ^ s.upper)
    (hL : ∀ η : ℝ, 0 < η → ∃ Y : ℝ, ∀ (x : Scale), Y ≤ x.X → ∀ t ≤ x.H0,
      (∑ l ∈ L x with m l = t, ‖u x l‖) ≤ x.X ^ η)
    (Sep : ∀ x : Scale, FiniteBilinearWeight (L x) (shortProductRight (r := r) x.H0) (H x))
    (hSep : ∀ x : Scale, (Sep x).amplitudeSum ≤ ((Nat.log 2 (x.H0 + 2) + 1 : ℕ) : ℝ)) :
    HasDualHeightMeanSaving s (fun x θ => ∑ l ∈ L x, ∑ b ∈ shortProductRight x.H0,
      u x l * shortRightWeightFor x z (M x) b * (shortProductWeightFor x (W₀ x) (m l) (shortRightProduct b) b.2 * H x l b) *
        (x.damping (m l * shortRightProduct b : ℕ) : ℂ) * frequency (↑(m l * shortRightProduct b : ℕ)) θ) := by
  apply hasDualHeightMeanSaving_of_bilinearExpansion s hBilinear
  intro η τ hη hτ
  obtain ⟨Y, hY, hW⟩ := hWindow
  obtain ⟨Yτ, _, hBits⟩ := eventually_hardSeparation_amplitude_le_rpow (show 0 < τ / 12 by positivity)
  obtain ⟨Zτ, _, hLogτ⟩ := Scale.eventually_log_pow_le_rpow 2 (τ / 2) (half_pos hτ)
  obtain ⟨Yη, _, hDiv⟩ := Scale.eventually_divisors_card_pow_le r (half_pos hη)
  obtain ⟨Zη, _, hLogη⟩ := Scale.eventually_log_pow_le_rpow 1 (η / 2) (half_pos hη)
  obtain ⟨Y₀, _, hLog₀⟩ := Scale.eventually_log_pow_le_rpow 2 1 one_pos
  obtain ⟨T, hL⟩ := hL η hη
  refine ⟨max Y (max Yτ (max Zτ (max Yη (max Zη (max Y₀ (max T (Real.exp (max 2 C)))))))),
    hY.trans (le_max_left _ _), fun x _ _ hx => ?_⟩
  simp only [max_le_iff] at hx
  obtain ⟨hxY, hxYτ, hxZτ, hxYη, hxZη, hxY₀, hxT, hxC⟩ := hx
  let N := x.H0
  let R := shortProductRight (r := r) N
  let n (t : (Fin r → ℕ) × ℕ) := shortRightProduct t
  let d (t : (Fin r → ℕ) × ℕ) := t.2
  let v := shortRightWeightFor x z (M x)
  let W := fun l b => shortProductWeightFor x (W₀ x) (m l) (n b) (d b) * H x l b
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := one_le_two.trans x.two_le
  have hCLog : max 2 C ≤ x.log := by
    simpa only [Scale.log, Real.log_exp] using
      Real.log_le_log (Real.exp_pos _) (hxC.trans (by linarith [x.two_le] : x.X ≤ 2 * x.X))
  have hLog₂ := (le_max_left 2 C).trans hCLog
  have hLog₁ : 1 ≤ x.log := (by norm_num : (1 : ℝ) ≤ 2).trans hLog₂
  have hN : 0 < N := Nat.le_floor (by
    simpa only [Nat.cast_one] using
      (show (1 : ℝ) ≤ x.X * x.log ^ 2 from hX₁.trans (le_mul_of_one_le_right hX.le (one_le_pow₀ hLog₁))))
  have hm (l : α) (hl : l ∈ L x) : 0 < m l ∧ m l ≤ N := (hW x hxY l hl).1
  have hn (b : (Fin r → ℕ) × ℕ) (hb : b ∈ R) : 0 < n b ∧ n b ≤ N :=
    ⟨(shortProductRight_data hb).2.1.trans_le (shortProductRight_data hb).2.2.1, (shortProductRight_data hb).2.2.2⟩
  have hd (b : (Fin r → ℕ) × ℕ) (hb : b ∈ R) : 0 < d b ∧ d b ≤ N :=
    ⟨(shortProductRight_data hb).2.1, (shortProductRight_data hb).2.2.1.trans (hn b hb).2⟩
  let S₁ := FiniteBilinearWeight.decreasingProduct (fun t => roughProductWindow x (t : ℕ)) N m n
    (fun l hl => (hm l hl).1) hn
  let S₂ := FiniteBilinearWeight.increasingProduct (W₀ x) N m d (fun l hl => (hm l hl).1) hd
  let S₃ := FiniteBilinearWeight.increasingProduct (fun t : ℕ => Real.log t) N m n (fun l hl => (hm l hl).1) hn
  let S₀ : FiniteBilinearWeight (L x) R (fun l b => shortProductWeightFor x (W₀ x) (m l) (n b) (d b)) :=
    (S₁.mul S₂).mul S₃
  let S : FiniteBilinearWeight (L x) R W := S₀.mul (Sep x)
  let K : ℝ := (Nat.log 2 (N + 2) + 1 : ℕ)
  have hK : 0 ≤ K := Nat.cast_nonneg _
  have hLogN : Real.log (N : ℕ) ≤ x.log ^ 2 := by
    have hN' : (N : ℝ) ≤ x.X ^ 2 := calc
      _ ≤ x.X * x.log ^ 2 := Nat.floor_le (by positivity)
      _ ≤ x.X * x.X := mul_le_mul_of_nonneg_left (by simpa only [Real.rpow_one] using hLog₀ x hxY₀) hX.le
      _ = _ := (pow_two _).symm
    calc
      _ ≤ Real.log (x.X ^ 2) := Real.log_le_log (Nat.cast_pos.mpr hN) hN'
      _ = 2 * Real.log x.X := by rw [Real.log_pow]; norm_num
      _ ≤ 2 * x.log := mul_le_mul_of_nonneg_left (Real.log_le_log hX (by linarith [x.two_le])) (by norm_num)
      _ ≤ _ := by
        rw [pow_two]
        exact mul_le_mul_of_nonneg_right hLog₂ (zero_le_one.trans hLog₁)
  have hS₁ : S₁.amplitudeSum ≤ K := by
    rw [show S₁.amplitudeSum = roughProductWindow x 1 * K by
      simpa only [Nat.cast_one] using FiniteBilinearWeight.amplitudeSum_decreasingProduct _ hN
        (antitone_roughProductWindow_nat x) (Real.smoothTransition.nonneg _) m n (fun l hl => (hm l hl).1) hn]
    exact mul_le_of_le_one_left hK (Real.smoothTransition.le_one _)
  have hS₂ : S₂.amplitudeSum ≤ K := by
    rw [show S₂.amplitudeSum = W₀ x N * K from
      FiniteBilinearWeight.amplitudeSum_increasingProduct _ hN (hMono x) (hW₀ x 1).1 _ _ _ _]
    exact mul_le_of_le_one_left hK (hW₀ x N).2
  have hS₃ : S₃.amplitudeSum = Real.log (N : ℕ) * K :=
    FiniteBilinearWeight.amplitudeSum_increasingProduct _ hN monotone_log_nat (Real.log_natCast_nonneg _) _ _ _ _
  have hS₀ : S₀.amplitudeSum ≤ x.log ^ 2 * K ^ 3 := by
    change ((S₁.mul S₂).mul S₃).amplitudeSum ≤ _
    rw [FiniteBilinearWeight.amplitudeSum_mul, FiniteBilinearWeight.amplitudeSum_mul, hS₃]
    calc
      _ ≤ (K * K) * (x.log ^ 2 * K) := by
        gcongr
        exact Finset.sum_nonneg fun _ _ => norm_nonneg _
      _ = _ := by ring
  have hSbound : S.amplitudeSum ≤ x.log ^ 2 * K ^ 4 := by
    change (S₀.mul (Sep x)).amplitudeSum ≤ _
    rw [FiniteBilinearWeight.amplitudeSum_mul]
    exact (mul_le_mul hS₀ (hSep x) (Finset.sum_nonneg (fun _ _ => norm_nonneg _))
      (mul_nonneg (sq_nonneg _) (pow_nonneg hK _))).trans_eq (by ring)
  have hR (t : ℕ) (ht : t ≤ N) : (∑ b ∈ R with n b = t, ‖v b‖) ≤ x.X ^ η := by
    have hTerm (b : (Fin r → ℕ) × ℕ) : ‖v b‖ ≤ C := by
      simp only [v, shortRightWeightFor, norm_mul, Complex.norm_real, Real.norm_eq_abs]
      exact (mul_le_of_le_one_left (abs_nonneg _) (abs_cubeRootRoughDivisorWeight_le_one _ _)).trans
        (hM x _)
    calc
      _ ≤ ∑ _b ∈ R with n _b = t, C := Finset.sum_le_sum fun b _ => hTerm b
      _ = (((R.filter (fun b => n b = t)).card : ℕ) : ℝ) * C := by rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ x.X ^ (η / 2) * x.X ^ (η / 2) := mul_le_mul
        ((Nat.cast_le.mpr shortRightProduct_fiber_card).trans (by simpa only [Nat.cast_pow] using hDiv x hxYη t ht))
        (((le_max_right 2 C).trans hCLog).trans (by simpa only [pow_one] using hLogη x hxZη)) hC (by positivity)
      _ = _ := by rw [← Real.rpow_add hX, add_halves]
  have hSupport (l : α) (hl : l ∈ L x) (b : (Fin r → ℕ) × ℕ) (_hb : b ∈ R) (hNonzero : W l b ≠ 0) :
      2 * x.X ^ s.lower ≤ (m l : ℝ) ∧ (m l : ℝ) ≤ x.X ^ s.upper ∧ m l * n b ≤ N := by
    obtain ⟨_, hLower, hUpper⟩ := hW x hxY l hl
    refine ⟨hLower, hUpper, ?_⟩
    by_contra h
    change ¬ m l * n b ≤ x.H0 at h
    exact hNonzero (by simp only [W, shortProductWeightFor, ite_eq_right h, Complex.ofReal_zero, zero_mul])
  obtain ⟨I, boxes, a, b, amp, hBox, hAmp, hValue⟩ := finiteBilinearWeight_box_expansion x s (L x) R m n
    (u x) v W S hm hn (hL x hxT) hR hSupport
  refine ⟨I, boxes, a, b, amp, fun j hj => ⟨(hBox j hj).1, (hBox j hj).2.1, Or.inr (hBox j hj).2.2⟩, ?_, ?_⟩
  · have hCount : ((Nat.log 2 N + 1 : ℕ) : ℝ) ≤ K := Nat.cast_le.mpr
      (Nat.succ_le_succ (Nat.log_mono_right (show N ≤ N + 2 by omega)))
    calc
      _ ≤ K ^ 2 * (x.log ^ 2 * K ^ 4) := hAmp.trans (by
        gcongr
        exact Finset.sum_nonneg fun _ _ => norm_nonneg _)
      _ = x.log ^ 2 * K ^ 6 := by ring
      _ ≤ x.X ^ (τ / 2) * (x.X ^ (τ / 12)) ^ 6 := mul_le_mul (hLogτ x hxZτ)
        (pow_le_pow_left₀ hK (hBits x hxYτ) _) (pow_nonneg hK _) (Real.rpow_nonneg hX.le _)
      _ = _ := by rw [← Real.rpow_mul_natCast hX.le, ← Real.rpow_add hX]; congr 1; ring
  · exact hValue
/-- Obtains the dual-height mean saving for weighted direct short sums with a bounded tuple weight and a monotone cofactor window. -/
private theorem hasDualHeightMeanSaving_weightedShortRoughDirectSum (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) (z : ℝ) {r : ℕ}
    (M : Scale → (Fin r → ℕ) → ℝ) (W₀ : Scale → ℕ → ℝ) {C : ℝ} (hC : 0 ≤ C) (hM : ∀ x t, |M x t| ≤ C)
    (hMono : ∀ x, Monotone (W₀ x)) (hW₀ : ∀ x n, W₀ x n ∈ Set.Icc 0 1) :
    HasDualHeightMeanSaving s (fun x θ => weightedShortRoughDirectSum s x p z (M x) (W₀ x) θ) := by
  let L (x : Scale) := shortDirectLeft x s p
  have hWindow : ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ l ∈ L x,
      (0 < l ∧ l ≤ x.H0) ∧ 2 * x.X ^ s.lower ≤ (l : ℝ) ∧ (l : ℝ) ≤ x.X ^ s.upper := by
    obtain ⟨Y, hY, hMargin⟩ := p.eventually_roughPrefix_margins s hδ hσ
    refine ⟨Y, hY, fun x hx l hl => ?_⟩
    obtain ⟨hRange, hShort, hLower⟩ := mem_filter.mp hl
    have hTop : (l : ℝ) < x.X ^ (1 / 4 + s.delta / 2 + s.sigma) := Nat.lt_ceil.mp hShort
    exact ⟨mem_Icc.mp hRange, (hMargin x hx).2.2.1.trans hLower,
      hTop.le.trans (Real.rpow_le_rpow_of_exponent_le (one_le_two.trans x.two_le) s.typeI_lowerExponent_le_window_upper)⟩
  have hL (η : ℝ) (hη : 0 < η) : ∃ Y : ℝ, ∀ (x : Scale), Y ≤ x.X → ∀ t ≤ x.H0,
      (∑ _l ∈ L x with _l = t, ‖(1 : ℂ)‖) ≤ x.X ^ η := by
    refine ⟨2, fun x _ t _ => ?_⟩
    have hSub : (L x).filter (fun l => l = t) ⊆ {t} := fun l hl => mem_singleton.mpr (mem_filter.mp hl).2
    have hCard : (((L x).filter (fun l => l = t)).card : ℝ) ≤ 1 := by
      exact_mod_cast (Finset.card_le_card hSub).trans_eq (Finset.card_singleton t)
    simpa only [norm_one, Finset.sum_const, nsmul_eq_mul, mul_one] using
      hCard.trans (Real.one_le_rpow (one_le_two.trans x.two_le) hη.le)
  have hMean := hasDualHeightMeanSaving_of_shortProducts s hBilinear z M W₀ hC hM hMono hW₀
    L id (fun _ _ => 1) (fun _ _ _ => 1) hWindow hL (fun x => FiniteBilinearWeight.one (L x) _)
    (fun x => by
      rw [FiniteBilinearWeight.amplitudeSum_one]
      exact Nat.one_le_cast.mpr (Nat.succ_le_succ (Nat.zero_le _)))
  exact hMean.congr fun x θ => by
    rw [weightedShortRoughDirectSum_eq_products]
    simp only [L, id_eq, one_mul, mul_one]

/-- The direct short-quotient part of the actual marked sum satisfies the
sample mean saving from the general coefficient window. -/
theorem hasDualHeightMeanSaving_cubeRootProjectedMarkedShortDirectSum (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) (z : ℝ) {r : ℕ} (mark : (Fin r → ℝ) → ℝ)
    {C : ℝ} (hC : 0 ≤ C) (hMark : ∀ t, |mark t| ≤ C) :
    HasDualHeightMeanSaving s (fun x θ => cubeRootProjectedMarkedShortDirectSum s x p z mark θ) :=
  hasDualHeightMeanSaving_weightedShortRoughDirectSum s p hδ hσ hBilinear z
    (fun x => cubeRootProjectedMarkProductWeight x p mark) (fun x => shortCofactorCut x p) hC
    (fun x => abs_cubeRootProjectedMarkProductWeight_le x p mark hC hMark)
    (fun x => monotone_cubeRootCofactorLengthWindow x p)
    (fun _ _ => ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩)
/-- The product of the short factor, the prefix before the pivot and the pivot prime. -/
private def shortPrefixProduct (t : ℕ × ℕ × ℕ) : ℕ := t.1 * t.2.1 * t.2.2
/-- Left-hand triples satisfying the first-crossing condition and contributing a nonzero pivot weight. -/
private def shortPrefixLeft (x : Scale) (s : DualHeightParameters) (p : CubeRootParameters c)
    (z : ℝ) : Finset (ℕ × ℕ × ℕ) := by
  classical
  exact (shortRoughPrefixTriples x.H0).filter fun t => shortPrefixProduct t ≤ x.H0 ∧ t.2.2.Prime ∧
    cubeRootShortPrefixLeftCondition x s p t.1 t.2.1 t.2.2 ∧
    cubeRootRoughDivisorWeight (x.X ^ z) t.2.2 ≠ 0
/-- Bounds the entries and the product of a contributing prefix triple within the sampling range. -/
private theorem shortPrefixLeft_data (x : Scale) (s : DualHeightParameters) (p : CubeRootParameters c)
    (z : ℝ) {t : ℕ × ℕ × ℕ} (ht : t ∈ shortPrefixLeft x s p z) :
    t.1 ∈ Icc 1 x.H0 ∧ t.2.1 ∈ Icc 1 x.H0 ∧ t.2.2 ∈ Icc 1 x.H0 ∧
      0 < shortPrefixProduct t ∧ shortPrefixProduct t ≤ x.H0 := by
  obtain ⟨hEntries, hProd, hPrime, _, _⟩ := mem_filter.mp ht
  obtain ⟨hv, hOther⟩ := mem_product.mp hEntries
  obtain ⟨hd, hq⟩ := mem_product.mp hOther
  exact ⟨hv, hd, hq, Nat.mul_pos (Nat.mul_pos (mem_Icc.mp hv).1 (mem_Icc.mp hd).1) hPrime.pos, hProd⟩
/-- The product of the rough divisor weights of the prefix before the pivot and the pivot itself. -/
private def shortPrefixLeftWeight (x : Scale) (z : ℝ) (l : ℕ × ℕ × ℕ) : ℂ :=
  (cubeRootRoughDivisorWeight (x.X ^ z) l.2.1 : ℂ) * (cubeRootRoughDivisorWeight (x.X ^ z) l.2.2 : ℂ)
/-- The indicator that every prime factor of the suffix is strictly larger than the pivot. -/
private def shortPrefixOrder (q d : ℕ) : ℂ := by
  classical
  exact if ∀ b ∈ d.primeFactors, q < b then 1 else 0

set_option maxHeartbeats 800000 in
/-- Regroups the projected first-crossing sum by left triples and marked right products with the suffix order constraint. -/ private theorem sum_projectedPrefixPairs {E : Type*} [AddCommMonoid E] {r : ℕ}
    (x : Scale) (s : DualHeightParameters) (p : CubeRootParameters c) (z : ℝ)
    (F : (ℕ × ℕ × ℕ) → ((Fin r → ℕ) × ℕ) → E)
    (hZero : ∀ l b, cubeRootRoughDivisorWeight (x.X ^ z) l.2.2 = 0 → F l b = 0) :
    (∑ a ∈ Fintype.piFinset (fun _ : Fin r => Icc 1 x.H0),
      ∑ t ∈ shortRoughPrefixPairs (x.H0 / (∏ i, a i)) (s.longTypeICutoff x) (x.X ^ p.lower),
        F (t.2, t.1.1, t.1.2.1) (a, t.1.2.2)) =
        ∑ l ∈ shortPrefixLeft x s p z, ∑ b ∈ shortProductRight x.H0,
          if shortPrefixProduct l * shortRightProduct b ≤ x.H0 ∧ (∀ q ∈ b.2.primeFactors, l.2.2 < q)
          then F l b else 0 := by
  classical
  let N := x.H0
  let T (a : Fin r → ℕ) := shortRoughPrefixPairs (N / (∏ i, a i)) (s.longTypeICutoff x) (x.X ^ p.lower)
  let U := (Fintype.piFinset (fun _ : Fin r => Icc 1 N)).sigma fun a => (T a).filter fun t =>
    cubeRootRoughDivisorWeight (x.X ^ z) t.1.2.1 ≠ 0
  let V := (shortPrefixLeft x s p z ×ˢ shortProductRight (r := r) N).filter fun t =>
    shortPrefixProduct t.1 * shortRightProduct t.2 ≤ N ∧ (∀ q ∈ t.2.2.primeFactors, t.1.2.2 < q)
  let pack (t : Σ _a : Fin r → ℕ, (ℕ × ℕ × ℕ) × ℕ) : (ℕ × ℕ × ℕ) × ((Fin r → ℕ) × ℕ) :=
    ((t.2.2, t.2.1.1, t.2.1.2.1), (t.1, t.2.1.2.2))
  let unpack (t : (ℕ × ℕ × ℕ) × ((Fin r → ℕ) × ℕ)) : Σ _a : Fin r → ℕ, (ℕ × ℕ × ℕ) × ℕ :=
    ⟨t.2.1, (t.1.2.1, t.1.2.2, t.2.2), t.1.1⟩
  calc
    _ = ∑ t ∈ U, F (pack t).1 (pack t).2 := by
      rw [Finset.sum_sigma]
      exact Finset.sum_congr rfl fun a ha => (Finset.sum_subset (Finset.filter_subset _ _) (fun t ht hOut =>
        hZero _ _ (by
          by_contra h
          exact hOut (mem_filter.mpr ⟨ht, h⟩)))).symm
    _ = ∑ t ∈ V, F t.1 t.2 := by
      refine Finset.sum_bij' (fun t _ => pack t) (fun t _ => unpack t) ?_ ?_ (fun _ _ => rfl)
        (fun _ _ => rfl) (fun _ _ => rfl)
      · rintro ⟨a, ⟨d₁, q, d₂⟩, v⟩ ht
        obtain ⟨ha, hSource⟩ := mem_sigma.mp ht
        obtain ⟨hMember, hNonzero⟩ := mem_filter.mp hSource
        obtain ⟨hEntries, hProd, hShort, hPrime, hPrev, hCross, hBefore, hAfter⟩ := mem_filter.mp hMember
        obtain ⟨hD, hv⟩ := mem_product.mp hEntries
        obtain ⟨hd₁, hDQ⟩ := mem_product.mp hD
        obtain ⟨hq, hd₂⟩ := mem_product.mp hDQ
        let A := ∏ i, a i
        have hA : 0 < A := Finset.prod_pos fun i _ => (mem_Icc.mp (Fintype.mem_piFinset.mp ha i)).1
        have hLift {t : ℕ} (ht : t ∈ Icc 1 (N / A)) : t ∈ Icc 1 N :=
          mem_Icc.mpr ⟨(mem_Icc.mp ht).1, (mem_Icc.mp ht).2.trans (Nat.div_le_self _ _)⟩
        have hTotal : shortPrefixProduct (v, d₁, q) * shortRightProduct (a, d₂) ≤ N := by
          change (v * d₁ * q) * (A * d₂) ≤ N
          rw [show (v * d₁ * q) * (A * d₂) = (d₁ * q * d₂ * v) * A by ac_rfl]
          exact (Nat.le_div_iff_mul_le hA).mp hProd
        have hM : 0 < shortPrefixProduct (v, d₁, q) :=
          Nat.mul_pos (Nat.mul_pos (mem_Icc.mp hv).1 (mem_Icc.mp hd₁).1) hPrime.pos
        have hR : 0 < shortRightProduct (a, d₂) := Nat.mul_pos hA (mem_Icc.mp hd₂).1
        have hSmall : (v : ℝ) < x.X ^ p.lower :=
          (le_mul_of_one_le_right (Nat.cast_nonneg v) (Nat.one_le_cast.mpr (mem_Icc.mp hd₁).1)).trans_lt hPrev
        exact mem_filter.mpr ⟨mem_product.mpr ⟨mem_filter.mpr ⟨mem_product.mpr ⟨hLift hv,
          mem_product.mpr ⟨hLift hd₁, hLift hq⟩⟩, (Nat.le_mul_of_pos_right _ hR).trans hTotal, hPrime,
          ⟨hShort, hSmall, hPrev, hCross, hBefore⟩, hNonzero⟩, mem_filter.mpr ⟨mem_product.mpr ⟨ha, hLift hd₂⟩,
            (Nat.le_mul_of_pos_left _ hM).trans hTotal⟩⟩, hTotal, hAfter⟩
      · rintro ⟨⟨v, d₁, q⟩, a, d₂⟩ ht
        obtain ⟨hEntries, hTotal, hAfter⟩ := mem_filter.mp ht
        obtain ⟨hLeft, hRight⟩ := mem_product.mp hEntries
        obtain ⟨hLeftEntries, _, hPrime, ⟨hShort, _, hPrev, hCross, hBefore⟩, hNonzero⟩ := mem_filter.mp hLeft
        obtain ⟨hRightEntries, _⟩ := mem_filter.mp hRight
        obtain ⟨ha, hd₂⟩ := mem_product.mp hRightEntries
        obtain ⟨hv, hOther⟩ := mem_product.mp hLeftEntries
        obtain ⟨hd₁, hq⟩ := mem_product.mp hOther
        let A := ∏ i, a i
        have hA : 0 < A := Finset.prod_pos fun i _ => (mem_Icc.mp (Fintype.mem_piFinset.mp ha i)).1
        have hProd : d₁ * q * d₂ * v ≤ N / A := (Nat.le_div_iff_mul_le hA).mpr (by
          change (v * d₁ * q) * (A * d₂) ≤ N at hTotal
          simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hTotal)
        have hPos : 0 < d₁ * q * d₂ * v :=
          Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (mem_Icc.mp hd₁).1 hPrime.pos) (mem_Icc.mp hd₂).1) (mem_Icc.mp hv).1
        have hMem {t : ℕ} (ht : 0 < t) (hDvd : t ∣ d₁ * q * d₂ * v) : t ∈ Icc 1 (N / A) :=
          mem_Icc.mpr ⟨ht, (Nat.le_of_dvd hPos hDvd).trans hProd⟩
        have hD₁ := hMem (mem_Icc.mp hd₁).1 ((dvd_mul_right d₁ q).trans ((dvd_mul_right _ d₂).trans (dvd_mul_right _ v)))
        have hQ := hMem hPrime.pos ((dvd_mul_left q d₁).trans ((dvd_mul_right _ d₂).trans (dvd_mul_right _ v)))
        have hD₂ := hMem (mem_Icc.mp hd₂).1 ((dvd_mul_left d₂ (d₁ * q)).trans (dvd_mul_right _ v))
        have hV := hMem (mem_Icc.mp hv).1 (dvd_mul_left v (d₁ * q * d₂))
        exact mem_sigma.mpr ⟨ha, mem_filter.mpr ⟨mem_filter.mpr ⟨mem_product.mpr
          ⟨mem_product.mpr ⟨hD₁, mem_product.mpr ⟨hQ, hD₂⟩⟩, hV⟩, hProd, hShort, hPrime, hPrev, hCross,
            hBefore, hAfter⟩, hNonzero⟩⟩
    _ = _ := by rw [Finset.sum_filter, Finset.sum_product]
/-- The weighted first-crossing short sum with specified tuple weight and cofactor window. -/
private def weightedShortRoughPrefixSum (s : DualHeightParameters) (x : Scale)
    (p : CubeRootParameters c) (z : ℝ) {r : ℕ} (M : (Fin r → ℕ) → ℝ) (W : ℕ → ℝ) (θ : Circle) : ℂ :=
  ∑ a ∈ markedProductTuples r x.H0,
    cubeRootShortRoughPrefixSum x (x.X ^ z) (x.X ^ p.lower) (s.longTypeICutoff x)
      (∏ i, a i) (weightedRoughBase x W M a) θ
/-- Expresses the weighted prefix sum as a bilinear product sum with an explicit prime-order indicator. -/
private theorem weightedShortRoughPrefixSum_eq_products (s : DualHeightParameters)
    (x : Scale) (p : CubeRootParameters c) (z : ℝ) {r : ℕ} (M : (Fin r → ℕ) → ℝ) (W : ℕ → ℝ) (θ : Circle) :
    weightedShortRoughPrefixSum s x p z M W θ =
      ∑ l ∈ shortPrefixLeft x s p z, ∑ b ∈ shortProductRight x.H0,
        shortPrefixLeftWeight x z l * shortRightWeightFor x z M b *
          (shortProductWeightFor x W (shortPrefixProduct l) (shortRightProduct b) b.2 * shortPrefixOrder l.2.2 b.2) *
          (x.damping (shortPrefixProduct l * shortRightProduct b : ℕ) : ℂ) *
            frequency (↑(shortPrefixProduct l * shortRightProduct b : ℕ)) θ := by
  classical
  let F (l : ℕ × ℕ × ℕ) (b : (Fin r → ℕ) × ℕ) : ℂ :=
    let v := l.2.1 * l.2.2 * b.2 * l.1
    ((cubeRootRoughDivisorWeight (x.X ^ z) l.2.1 * cubeRootRoughDivisorWeight (x.X ^ z) l.2.2 *
      cubeRootRoughDivisorWeight (x.X ^ z) b.2 : ℝ) : ℂ) *
      weightedRoughBase x W M b.1 v *
        (x.damping ((∏ i, b.1 i) * v : ℕ) : ℂ) * frequency (↑((∏ i, b.1 i) * v : ℕ)) θ
  unfold weightedShortRoughPrefixSum markedProductTuples cubeRootShortRoughPrefixSum
  rw [sum_projectedPrefixPairs x s p z F (fun l b h => by simp only [F, h, mul_zero, zero_mul, Complex.ofReal_zero])]
  refine Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun b hb => ?_
  let t := shortPrefixProduct l * shortRightProduct b
  by_cases h : t ≤ x.H0
  · by_cases hOrder : ∀ q ∈ b.2.primeFactors, l.2.2 < q
    · have hD : shortPrefixProduct l * b.2 ≤ x.H0 :=
        (Nat.mul_le_mul_left (shortPrefixProduct l) (shortProductRight_data hb).2.2.1).trans h
      have h' : shortPrefixProduct l * shortRightProduct b ≤ x.H0 := h
      rw [ite_eq_left (And.intro h' hOrder), shortProductWeightFor, ite_eq_left h', min_eq_right hD, min_eq_right h']
      simp only [F, shortPrefixLeftWeight, shortRightWeightFor, weightedRoughBase,
        roughCofactorWindowWeight, shortPrefixProduct, shortRightProduct, Complex.ofReal_mul,
        shortPrefixOrder, ite_eq_left hOrder, mul_one, Nat.mul_comm, Nat.mul_left_comm]
      ring
    · have hNo : ¬ (shortPrefixProduct l * shortRightProduct b ≤ x.H0 ∧ ∀ q ∈ b.2.primeFactors, l.2.2 < q) :=
        fun h => hOrder h.2
      simp only [ite_eq_right hNo, shortPrefixOrder, ite_eq_right hOrder, mul_zero, zero_mul]
  · have h' : ¬shortPrefixProduct l * shortRightProduct b ≤ x.H0 := h
    have hNo : ¬ (shortPrefixProduct l * shortRightProduct b ≤ x.H0 ∧ ∀ q ∈ b.2.primeFactors, l.2.2 < q) :=
      fun h => h' h.1
    simp only [ite_eq_right hNo, shortProductWeightFor, ite_eq_right h', Complex.ofReal_zero, zero_mul, mul_zero]

/-- The first crossing forms the short factor. On the other side the
divisor primes must all lie above the pivot. -/
theorem cubeRootProjectedMarkedShortPrefixSum_eq_products (s : DualHeightParameters)
    (x : Scale) (p : CubeRootParameters c) (z : ℝ) {r : ℕ} (mark : (Fin r → ℝ) → ℝ) (θ : Circle) :
    cubeRootProjectedMarkedShortPrefixSum s x p z mark θ =
      ∑ l ∈ shortPrefixLeft x s p z, ∑ b ∈ shortProductRight x.H0,
        shortPrefixLeftWeight x z l * shortRightWeight x p z mark b *
          (shortProductWeight x p (shortPrefixProduct l) (shortRightProduct b) b.2 * shortPrefixOrder l.2.2 b.2) *
          (x.damping (shortPrefixProduct l * shortRightProduct b : ℕ) : ℂ) *
            frequency (↑(shortPrefixProduct l * shortRightProduct b : ℕ)) θ :=
  weightedShortRoughPrefixSum_eq_products s x p z (cubeRootProjectedMarkProductWeight x p mark) (shortCofactorCut x p) θ
/-- Separates the suffix prime-order indicator into a finite sum of products of left and right functions. -/
private def shortPrefixOrderSeparation (x : Scale) (s : DualHeightParameters) (p : CubeRootParameters c)
    (z : ℝ) (r : ℕ) : FiniteBilinearWeight (shortPrefixLeft x s p z) (shortProductRight (r := r) x.H0)
      (fun l b => shortPrefixOrder l.2.2 b.2) where
  Index := ℕ × ZMod (x.H0 + 2)
  terms := range (Nat.log 2 (x.H0 + 2) + 1) ×ˢ univ
  amplitude _ := ((x.H0 + 2 : ℕ) : ℂ)⁻¹
  left k l := binaryOrderLeft k.1 k.2 l.2.2
  right k b := binaryOrderRight k.1 k.2 (cofactorLeastPrimeOrTop x.H0 b.2)
  norm_left _ _ _ _ := norm_binaryOrderLeft_le_one ..
  norm_right _ _ _ _ := norm_binaryOrderRight_le_one ..
  weight_eq l hl b hb := by
    rw [Finset.sum_product]
    have hq := (mem_Icc.mp (shortPrefixLeft_data x s p z hl).2.2.1).2
    obtain ⟨_, hd, hdProd, hProd⟩ := shortProductRight_data hb
    simpa only [shortPrefixOrder, true_and, ite_true] using
      cofactorOrderMask_separation hq hd (hdProd.trans hProd) True
/-- Computes the total absolute amplitude of the separated order weight as one plus the base-two integer logarithm of the modulus. -/
private theorem shortPrefixOrderSeparation_amplitudeSum (x : Scale) (s : DualHeightParameters)
    (p : CubeRootParameters c) (z : ℝ) (r : ℕ) :
    (shortPrefixOrderSeparation x s p z r).amplitudeSum = ((Nat.log 2 (x.H0 + 2) + 1 : ℕ) : ℝ) := by
  simpa only [FiniteBilinearWeight.amplitudeSum, shortPrefixOrderSeparation, Finset.sum_product] using
    nat_lt_indicator_amplitudeSum (x.H0 + 2)
/-- Bounds the multiplicity of a given left prefix product by the square of its divisor count. -/
private theorem shortPrefixProduct_fiber_card (x : Scale) (s : DualHeightParameters) (p : CubeRootParameters c)
    (z : ℝ) (m : ℕ) :
    ((shortPrefixLeft x s p z).filter (fun a => shortPrefixProduct a = m)).card ≤ m.divisors.card ^ 2 := by
  calc
    _ ≤ (m.divisors ×ˢ m.divisors).card := by
      apply Finset.card_le_card_of_injOn Prod.snd
      · intro t ht
        obtain ⟨ht, hM⟩ := mem_filter.mp ht
        have hPos : m ≠ 0 := (hM ▸ (shortPrefixLeft_data x s p z ht).2.2.2.1).ne'
        have hd : t.2.1 ∣ shortPrefixProduct t :=
          (dvd_mul_left t.2.1 t.1).trans (dvd_mul_right _ t.2.2)
        have hq : t.2.2 ∣ shortPrefixProduct t := dvd_mul_left t.2.2 _
        exact mem_product.mpr ⟨Nat.mem_divisors.mpr ⟨hM ▸ hd, hPos⟩, Nat.mem_divisors.mpr ⟨hM ▸ hq, hPos⟩⟩
      · rintro ⟨v, d, q⟩ ht ⟨v', d', q'⟩ ht' hEq
        have hD : d = d' := congrArg Prod.fst hEq
        have hQ : q = q' := congrArg Prod.snd hEq
        subst d' q'
        obtain ⟨hd, hq⟩ := (shortPrefixLeft_data x s p z (mem_filter.mp ht).1).2
        have hProd : v * d * q = v' * d * q := (mem_filter.mp ht).2.trans (mem_filter.mp ht').2.symm
        exact Prod.ext (Nat.mul_right_cancel (mem_Icc.mp hd).1
          (Nat.mul_right_cancel (mem_Icc.mp hq.1).1 hProd)) rfl
    _ = _ := by rw [Finset.card_product, pow_two]

set_option maxHeartbeats 500000 in
/-- Obtains the dual-height mean saving for the weighted first-crossing prefix sum. -/ private theorem hasDualHeightMeanSaving_weightedShortRoughPrefixSum (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) {z : ℝ} (hz : z ≤ p.compensationRoughExponent)
    {r : ℕ} (M : Scale → (Fin r → ℕ) → ℝ) (W₀ : Scale → ℕ → ℝ) {C : ℝ} (hC : 0 ≤ C) (hM : ∀ x t, |M x t| ≤ C)
    (hMono : ∀ x, Monotone (W₀ x)) (hW₀ : ∀ x n, W₀ x n ∈ Set.Icc 0 1) :
    HasDualHeightMeanSaving s (fun x θ => weightedShortRoughPrefixSum s x p z (M x) (W₀ x) θ) := by
  let L (x : Scale) := shortPrefixLeft x s p z
  have hWindow : ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ l ∈ L x,
      (0 < shortPrefixProduct l ∧ shortPrefixProduct l ≤ x.H0) ∧
        2 * x.X ^ s.lower ≤ (shortPrefixProduct l : ℝ) ∧ (shortPrefixProduct l : ℝ) ≤ x.X ^ s.upper := by
    obtain ⟨Y, hY, hMargins⟩ := p.eventually_roughPrefix_margins s hδ hσ
    refine ⟨Y, hY, fun x hx l hl => ?_⟩
    obtain ⟨_, hSum, hLow, _, hZ⟩ := hMargins x hx
    obtain ⟨_, hLength, hPrime, ⟨_, _, hBefore, hCross, _⟩, hNonzero⟩ := mem_filter.mp hl
    have hX₁ : 1 ≤ x.X := one_le_two.trans x.two_le
    have hX : 0 < x.X := zero_lt_one.trans_le hX₁
    have hQ : l.2.2 ∈ l.2.2.primeFactors := by simp [hPrime.primeFactors]
    have hq : (l.2.2 : ℝ) < 2 * x.X ^ z :=
      cubeRootRoughDivisorWeight_prime_lt (Real.rpow_pos_of_pos hX z) hNonzero hQ
    have hProd : 0 < shortPrefixProduct l := (shortPrefixLeft_data x s p z hl).2.2.2.1
    refine ⟨⟨hProd, hLength⟩, hLow.trans (by simpa only [shortPrefixProduct, Nat.cast_mul] using hCross), ?_⟩
    calc
      (shortPrefixProduct l : ℝ) ≤ x.X ^ p.lower * (2 * x.X ^ z) := by
        simpa only [shortPrefixProduct, Nat.cast_mul] using
          mul_le_mul hBefore.le hq.le (Nat.cast_nonneg _) (Real.rpow_nonneg hX.le _)
      _ ≤ x.X ^ p.lower * x.X ^ (p.width - p.gap / 8) := mul_le_mul_of_nonneg_left
        ((mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁ hz) (by norm_num)).trans hZ)
        (Real.rpow_nonneg hX.le _)
      _ = x.X ^ (p.lower + (p.width - p.gap / 8)) := (Real.rpow_add hX _ _).symm
      _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hX₁ hSum
  have hL (η : ℝ) (hη : 0 < η) : ∃ Y : ℝ, ∀ (x : Scale), Y ≤ x.X → ∀ t ≤ x.H0,
      (∑ l ∈ L x with shortPrefixProduct l = t, ‖shortPrefixLeftWeight x z l‖) ≤ x.X ^ η := by
    obtain ⟨Y, _, hDiv⟩ := Scale.eventually_divisors_card_pow_le 2 hη
    refine ⟨Y, fun x hx t ht => ?_⟩
    have hTerm (l : ℕ × ℕ × ℕ) : ‖shortPrefixLeftWeight x z l‖ ≤ 1 := by
      simp only [shortPrefixLeftWeight, norm_mul, Complex.norm_real, Real.norm_eq_abs]
      exact (mul_le_of_le_one_right (abs_nonneg _) (abs_cubeRootRoughDivisorWeight_le_one _ _)).trans
        (abs_cubeRootRoughDivisorWeight_le_one _ _)
    calc
      _ ≤ ∑ _l ∈ L x with shortPrefixProduct _l = t, (1 : ℝ) := Finset.sum_le_sum fun l _ => hTerm l
      _ ≤ (t.divisors.card : ℝ) ^ 2 := by
        simp only [Finset.sum_const, nsmul_eq_mul, mul_one]
        exact_mod_cast shortPrefixProduct_fiber_card x s p z t
      _ ≤ _ := hDiv x hx t ht
  have hMean := hasDualHeightMeanSaving_of_shortProducts s hBilinear z M W₀ hC hM hMono hW₀
    L shortPrefixProduct (fun x => shortPrefixLeftWeight x z) (fun _ l b => shortPrefixOrder l.2.2 b.2)
    hWindow hL (fun x => shortPrefixOrderSeparation x s p z r)
    (fun x => (shortPrefixOrderSeparation_amplitudeSum x s p z r).le)
  exact hMean.congr fun x θ => (weightedShortRoughPrefixSum_eq_products s x p z (M x) (W₀ x) θ).symm

/-- For the short quotients whose first crossing uses a small prime, the
order mask costs one additional logarithmic factor in the box amplitudes. -/
theorem hasDualHeightMeanSaving_cubeRootProjectedMarkedShortPrefixSum (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) {z : ℝ} (hz : z ≤ p.compensationRoughExponent)
    {r : ℕ} (mark : (Fin r → ℝ) → ℝ) {C : ℝ} (hC : 0 ≤ C) (hMark : ∀ t, |mark t| ≤ C) :
    HasDualHeightMeanSaving s (fun x θ => cubeRootProjectedMarkedShortPrefixSum s x p z mark θ) :=
  hasDualHeightMeanSaving_weightedShortRoughPrefixSum s p hδ hσ hBilinear hz
    (fun x => cubeRootProjectedMarkProductWeight x p mark) (fun x => shortCofactorCut x p) hC
    (fun x => abs_cubeRootProjectedMarkProductWeight_le x p mark hC hMark)
    (fun x => monotone_cubeRootCofactorLengthWindow x p)
    (fun _ _ => ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩)

/-- Both short free-quotient branches retain their mean bound for an arbitrary
bounded outer tuple weight and a monotone window on long rough factors. -/
theorem hasDualHeightMeanSaving_shortRoughProductWindow (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) {z : ℝ} (hz : z ≤ p.compensationRoughExponent)
    {r : ℕ} (M : Scale → (Fin r → ℕ) → ℝ) (W : Scale → ℕ → ℝ) {C : ℝ} (hC : 0 ≤ C)
    (hM : ∀ x t, |M x t| ≤ C) (hMono : ∀ x, Monotone (W x)) (hW : ∀ x n, W x n ∈ Set.Icc 0 1)
    (hSupport : ∀ (x : Scale) (n : ℕ), W x n ≠ 0 → x.X ^ p.lower ≤ (n : ℝ)) :
    HasDualHeightMeanSaving s (fun x θ => ∑ a ∈ markedProductTuples r x.H0,
      cubeRootShortRoughSum x (x.X ^ z) (s.longTypeICutoff x) (∏ i, a i)
        (fun v => (roughCofactorWindowWeight x (W x) (∏ i, a i) v * M x a : ℝ)) θ) := by
  have hDirect := hasDualHeightMeanSaving_weightedShortRoughDirectSum s p hδ hσ hBilinear z M W hC hM hMono hW
  have hPrefix := hasDualHeightMeanSaving_weightedShortRoughPrefixSum s p hδ hσ hBilinear hz M W hC hM hMono hW
  exact (hDirect.add hPrefix).congr fun x θ => by
    unfold weightedShortRoughDirectSum weightedShortRoughPrefixSum
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    exact (cubeRootShortRoughSum_eq_direct_add_prefix x _ _ _ _ (weightedRoughBase x (W x) (M x) a)
      (fun n h => hSupport x n (fun h0 => h (by simp [weightedRoughBase, roughCofactorWindowWeight, h0]))) θ).symm
/-- Combines the short-product bounds into a dual-height mean saving for a bounded projected mark. -/
theorem hasDualHeightMeanSaving_cubeRootProjectedMarkedShortSum (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) {z : ℝ} (hz : z ≤ p.compensationRoughExponent)
    {r : ℕ} (mark : (Fin r → ℝ) → ℝ) {C : ℝ} (hC : 0 ≤ C) (hMark : ∀ t, |mark t| ≤ C) :
    HasDualHeightMeanSaving s (fun x θ => cubeRootProjectedMarkedShortSum s x p z mark θ) := by
  have hDirect := hasDualHeightMeanSaving_cubeRootProjectedMarkedShortDirectSum s p hδ hσ hBilinear z mark hC hMark
  have hPrefix := hasDualHeightMeanSaving_cubeRootProjectedMarkedShortPrefixSum s p hδ hσ hBilinear hz mark hC hMark
  exact (hDirect.add hPrefix).congr fun x θ => (cubeRootProjectedMarkedShortSum_eq_direct_add_prefix s x p z mark θ).symm

/-- The actual projected compensation before product deletion has the
Type I and two bilinear contributions required for the sample mean. -/
theorem hasDualHeightMeanSaving_cubeRootProjectedMarkedRaw (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) {z : ℝ}
    (hzLo : p.roughExponent ≤ z) (hzHi : z ≤ p.compensationRoughExponent)
    {r : ℕ} (hr : 0 < r) (mark : (Fin r → ℝ) → ℝ) {C : ℝ} (hC : 0 ≤ C) (hMark : ∀ t, |mark t| ≤ C) :
    HasDualHeightMeanSaving s (fun x θ =>
      cubeRootMarkedSumOfDeletion x p z (cubeRootProjectedMarkWeight mark) (fun _ _ => 1) θ) := by
  have hLong := hasDualHeightMeanSaving_cubeRootProjectedMarkedLongSum s p z mark hC hMark
  have hShort := hasDualHeightMeanSaving_cubeRootProjectedMarkedShortSum s p hδ hσ hBilinear hzHi mark hC hMark
  obtain ⟨Y, _, hEq⟩ := eventually_cubeRootProjectedMarkedRaw_eq_long_add_short s p hzLo hr mark
  exact (hLong.add hShort).congr_eventually ⟨Y, fun x hx θ => (hEq x hx θ).symm⟩

/-- After the long and direct short quotients have been bounded, the actual
negative quartic mode needs the first-crossing and deletion averages. -/
theorem cubeRootPrefixMarkedSide31_quartic_exclusion_of_prefix_and_omissions
    (s : DualHeightParameters) (p : CubeRootParameters .saving31Over200)
    (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma) (hBilinear : HasCubeRootBilinearEstimate s)
    (b d : CubeRootOrderedRegionIndex → ℝ) (i : CubeRootOrderedRegionIndex)
    (hi : i ∈ cubeRootOrderedRegionIndices ∧ (cubeRootClosedRegion p i.2).Nonempty) (hFour : i.1 = 4)
    (g : ArcSignal)
    (hPrefix : HasDualHeightMeanSaving s (fun x θ => cubeRootProjectedMarkedShortPrefixSum
      s x p p.compensationRoughExponent (cubeRootQuarticProjectedMark p) θ))
    (hOmit : HasDualHeightMeanSaving s (fun x θ => cubeRootMarkedSumOfDeletion x p p.compensationRoughExponent
      (cubeRootQuarticMarkWeight p) (fun _ t => cubeRootDeletionOmissionWeight p t) θ)) :
    HasDualHeightExclusion s ((cubeRootPrefixMarkedSide31 p .negative b d).markSignal p i) g := by
  apply cubeRootPrefixMarkedSide31_quartic_exclusion_of_short_and_omissions s p b d i hi hFour g _ hOmit
  have hDirect := hasDualHeightMeanSaving_cubeRootProjectedMarkedShortDirectSum s p hδ hσ hBilinear
    p.compensationRoughExponent (cubeRootQuarticProjectedMark p) zero_le_one (abs_cubeRootQuarticProjectedMark_le_one p)
  exact (hDirect.add hPrefix).congr fun x θ =>
    (cubeRootProjectedMarkedShortSum_eq_direct_add_prefix s x p p.compensationRoughExponent
      (cubeRootQuarticProjectedMark p) θ).symm
/-- Derives the quartic marked-signal exclusion from the bilinear estimate and the mean saving for the omitted deletion terms. -/
theorem cubeRootPrefixMarkedSide31_quartic_exclusion_of_omissions
    (s : DualHeightParameters) (p : CubeRootParameters .saving31Over200)
    (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma) (hBilinear : HasCubeRootBilinearEstimate s)
    (b d : CubeRootOrderedRegionIndex → ℝ) (i : CubeRootOrderedRegionIndex)
    (hi : i ∈ cubeRootOrderedRegionIndices ∧ (cubeRootClosedRegion p i.2).Nonempty) (hFour : i.1 = 4)
    (g : ArcSignal)
    (hOmit : HasDualHeightMeanSaving s (fun x θ => cubeRootMarkedSumOfDeletion x p p.compensationRoughExponent
      (cubeRootQuarticMarkWeight p) (fun _ t => cubeRootDeletionOmissionWeight p t) θ)) :
    HasDualHeightExclusion s ((cubeRootPrefixMarkedSide31 p .negative b d).markSignal p i) g := by
  apply cubeRootPrefixMarkedSide31_quartic_exclusion_of_short_and_omissions s p b d i hi hFour g _ hOmit
  exact hasDualHeightMeanSaving_cubeRootProjectedMarkedShortSum s p hδ hσ hBilinear le_rfl
    (cubeRootQuarticProjectedMark p) zero_le_one (abs_cubeRootQuarticProjectedMark_le_one p)

end LeanGoldbach
