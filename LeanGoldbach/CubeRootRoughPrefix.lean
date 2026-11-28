/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLongTypeI

/-! The first squarefree-divisor prefix reaching the bilinear window. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Product of the distinct prime factors of d strictly smaller than q. -/
private def primePrefix (d q : ℕ) : ℕ := ∏ p ∈ d.primeFactors with p < q, p
/-- Including q itself multiplies the strict prime prefix by q when q divides d. -/
private theorem primePrefix_mul_eq_product (d : ℕ) {q : ℕ} (hq : q ∈ d.primeFactors) :
    primePrefix d q * q = ∏ p ∈ d.primeFactors with p ≤ q, p := by
  have hI : d.primeFactors.filter (fun p => p ≤ q) = insert q (d.primeFactors.filter (fun p => p < q)) := by
    ext p
    simp only [mem_filter, mem_insert]
    constructor
    · intro ⟨hp, hle⟩
      rcases hle.eq_or_lt with rfl | hlt
      · exact Or.inl rfl
      · exact Or.inr ⟨hp, hlt⟩
    · rintro (rfl | ⟨hp, hlt⟩)
      · exact ⟨hq, le_rfl⟩
      · exact ⟨hp, hlt.le⟩
  rw [hI, Finset.prod_insert (by simp), primePrefix, mul_comm]
/-- Finds a prime at which the successive prefix products first cross the threshold. -/
private theorem exists_primePrefix_crossing {d v : ℕ} (hd : Squarefree d) {T : ℝ}
    (hv : (v : ℝ) < T) (hT : T ≤ (v : ℝ) * d) :
    ∃ q ∈ d.primeFactors, (v : ℝ) * primePrefix d q < T ∧ T ≤ (v : ℝ) * primePrefix d q * q := by
  let F := d.primeFactors
  let C := F.filter fun q => T ≤ (v : ℝ) * (∏ p ∈ F with p ≤ q, p : ℕ)
  have hProd : ∏ p ∈ F, p = d := Nat.prod_primeFactors_of_squarefree hd
  have hF : F.Nonempty := by
    by_contra! h
    rw [h, Finset.prod_empty] at hProd
    rw [← hProd, Nat.cast_one, mul_one] at hT
    exact hv.not_ge hT
  have hC : C.Nonempty := by
    let q := F.max' hF
    have hq : q ∈ F := F.max'_mem hF
    have hFilter : F.filter (fun p => p ≤ q) = F :=
      Finset.filter_eq_self.mpr (fun p hp => F.le_max' p hp)
    exact ⟨q, mem_filter.mpr ⟨hq, by rw [hFilter, hProd]; exact hT⟩⟩
  let q := C.min' hC
  obtain ⟨hq, hqCross⟩ := mem_filter.mp (C.min'_mem hC)
  refine ⟨q, hq, ?_, ?_⟩
  · rcases (F.filter (fun p => p < q)).eq_empty_or_nonempty with hEmpty | hP
    · simpa only [primePrefix, show d.primeFactors = F from rfl, hEmpty, prod_empty, Nat.cast_one, mul_one] using hv
    · let r := (F.filter (fun p => p < q)).max' hP
      have hrP : r ∈ F.filter (fun p => p < q) := Finset.max'_mem _ hP
      obtain ⟨hrF, hrq⟩ := mem_filter.mp hrP
      have hFilter : F.filter (fun p => p ≤ r) = F.filter (fun p => p < q) := by
        ext p
        simp only [mem_filter]
        exact ⟨fun hp => ⟨hp.1, hp.2.trans_lt hrq⟩, fun hp =>
          ⟨hp.1, Finset.le_max' _ _ (mem_filter.mpr hp)⟩⟩
      by_contra! hCross
      have hrC : r ∈ C := mem_filter.mpr ⟨hrF, by rw [hFilter]; exact hCross⟩
      exact (C.min'_le r hrC).not_gt hrq
  · rw [mul_assoc, ← Nat.cast_mul, primePrefix_mul_eq_product d hq]
    exact hqCross
/-- Two primes satisfying the threshold-crossing condition must coincide. -/
private theorem primePrefix_eq_of_crossing {d v q r : ℕ} {T : ℝ}
    (hq : q ∈ d.primeFactors) (hr : r ∈ d.primeFactors)
    (hqLo : (v : ℝ) * primePrefix d q < T) (hrLo : (v : ℝ) * primePrefix d r < T)
    (hqHi : T ≤ (v : ℝ) * primePrefix d q * q) (hrHi : T ≤ (v : ℝ) * primePrefix d r * r) : q = r := by
  have hOrdered (p t : ℕ) (hp : p ∈ d.primeFactors) (hpt : p < t) :
      (v : ℝ) * primePrefix d p * p ≤ (v : ℝ) * primePrefix d t := by
    rw [mul_assoc, ← Nat.cast_mul, primePrefix_mul_eq_product d hp, primePrefix, Nat.cast_prod, Nat.cast_prod]
    apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
    exact Finset.prod_le_prod_of_subset_of_one_le₀
      (fun a ha => mem_filter.mpr ⟨(mem_filter.mp ha).1, (mem_filter.mp ha).2.trans_lt hpt⟩)
      (fun a _ => Nat.cast_nonneg a) (fun a ha _ => Nat.one_le_cast.mpr
        ((Nat.prime_of_mem_primeFactors (mem_filter.mp ha).1).two_le.trans' (by norm_num)))
  rcases lt_trichotomy q r with h | h | h
  · exact (hrLo.not_ge (hqHi.trans (hOrdered q r hq h))).elim
  · exact h
  · exact (hqLo.not_ge (hrHi.trans (hOrdered r q hr h))).elim

/-- The pivot prime is uniquely determined, and the remaining prime factors
split into those strictly below and strictly above it. -/
theorem exists_unique_roughDivisor_prefix {d v : ℕ} (hd : Squarefree d) {T : ℝ}
    (hv : (v : ℝ) < T) (hT : T ≤ (v : ℝ) * d) :
    ∃! q : ℕ, ∃ d₁ d₂ : ℕ, d = d₁ * q * d₂ ∧ 0 < d₁ ∧ 0 < d₂ ∧ q ∈ d.primeFactors ∧
      (∀ p ∈ d₁.primeFactors, p < q) ∧ (∀ p ∈ d₂.primeFactors, q < p) ∧
      (v : ℝ) * d₁ < T ∧ T ≤ (v : ℝ) * d₁ * q := by
  obtain ⟨q, hq, hLo, hHi⟩ := exists_primePrefix_crossing hd hv hT
  let d₁ := primePrefix d q
  let d₂ := ∏ p ∈ d.primeFactors with q < p, p
  have hProd : d₁ * q * d₂ = d := by
    rw [show d₁ * q = ∏ p ∈ d.primeFactors with p ≤ q, p from primePrefix_mul_eq_product d hq]
    simpa only [d₂, not_le, Nat.prod_primeFactors_of_squarefree hd] using
      (Finset.prod_filter_mul_prod_filter_not d.primeFactors (fun p => p ≤ q) (fun p => p))
  have hPrimes (S : Finset ℕ) (hS : S ⊆ d.primeFactors) (a : ℕ) (ha : a ∈ S) : Nat.Prime a :=
    Nat.prime_of_mem_primeFactors (hS ha)
  have hPos {S : Finset ℕ} (hS : S ⊆ d.primeFactors) : 0 < ∏ p ∈ S, p :=
    Finset.prod_pos (fun a ha => (hPrimes S hS a ha).pos)
  refine ⟨q, ⟨d₁, d₂, hProd.symm, hPos (filter_subset _ _), hPos (filter_subset _ _), hq, ?_, ?_, hLo, hHi⟩, ?_⟩
  · intro p hp
    change p ∈ (∏ a ∈ d.primeFactors with a < q, a).primeFactors at hp
    rw [Nat.primeFactors_prod (hPrimes _ (filter_subset _ _))] at hp
    exact (mem_filter.mp hp).2
  · intro p hp
    change p ∈ (∏ a ∈ d.primeFactors with q < a, a).primeFactors at hp
    rw [Nat.primeFactors_prod (hPrimes _ (filter_subset _ _))] at hp
    exact (mem_filter.mp hp).2
  · rintro r ⟨e₁, e₂, he, he₁, he₂, hr, hOrder₁, hOrder₂, heLo, heHi⟩
    have hPrime := Nat.prime_of_mem_primeFactors hr
    have heD : e₁ ∣ d := by
      rw [he]
      exact (dvd_mul_right e₁ r).trans (dvd_mul_right _ e₂)
    have heSquarefree : Squarefree e₁ := hd.squarefree_of_dvd heD
    have hFactors : d.primeFactors = e₁.primeFactors ∪ {r} ∪ e₂.primeFactors := by
      rw [he, Nat.primeFactors_mul (Nat.mul_pos he₁ hPrime.pos).ne' he₂.ne',
        Nat.primeFactors_mul he₁.ne' hPrime.ne_zero, hPrime.primeFactors]
    have hSet : d.primeFactors.filter (fun p => p < r) = e₁.primeFactors := by
      ext p
      rw [mem_filter, hFactors]
      simp only [mem_union, mem_singleton]
      constructor
      · rintro ⟨(hp | hp), hlt⟩
        · rcases hp with hp | rfl
          · exact hp
          · exact (lt_irrefl _ hlt).elim
        · exact ((hOrder₂ p hp).not_gt hlt).elim
      · exact fun hp => ⟨Or.inl (Or.inl hp), hOrder₁ p hp⟩
    have hePrefix : primePrefix d r = e₁ := by
      rw [primePrefix, hSet, Nat.prod_primeFactors_of_squarefree heSquarefree]
    exact primePrefix_eq_of_crossing hr hq (by rwa [hePrefix]) hLo (by rwa [hePrefix]) hHi
/-- The Type I lower exponent does not exceed the upper bilinear exponent. -/
theorem DualHeightParameters.typeI_lowerExponent_le_window_upper (p : DualHeightParameters) :
    1 / 4 + p.delta / 2 + p.sigma ≤ p.upper := by
  unfold DualHeightParameters.upper
  linarith only [p.sigma_pos, p.sigma_gap]

/-- A short free quotient already in the window can be used by itself.
Otherwise the first divisor prefix enters the window and preserves an ordered factorization. -/
theorem cubeRootShortRoughDivisor_factor (x : Scale) (p : DualHeightParameters) {y A z : ℝ}
    (hy : 0 < y) (hY : 2 * y ≤ x.X ^ z) (hA : p.lower ≤ A) (hAz : A + z ≤ p.upper)
    {d v : ℕ} (hd : cubeRootRoughDivisorWeight y d ≠ 0)
    (hvShort : v < p.longTypeICutoff x) (hLong : x.X ^ A ≤ (d : ℝ) * v) :
    (x.X ^ A ≤ (v : ℝ) ∧ (v : ℝ) ≤ x.X ^ p.upper) ∨
      ∃ d₁ q d₂ : ℕ, d = d₁ * q * d₂ ∧ 0 < d₁ ∧ 0 < d₂ ∧ q ∈ d.primeFactors ∧
        (∀ a ∈ d₁.primeFactors, a < q) ∧ (∀ a ∈ d₂.primeFactors, q < a) ∧
        (v : ℝ) * d₁ < x.X ^ A ∧ x.X ^ A ≤ (v : ℝ) * d₁ * q ∧
        x.X ^ p.lower ≤ (v : ℝ) * d₁ * q ∧ (v : ℝ) * d₁ * q ≤ x.X ^ p.upper := by
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hLower := Real.rpow_le_rpow_of_exponent_le hX₁ hA
  by_cases hvA : x.X ^ A ≤ (v : ℝ)
  · left
    have hvUpper : (v : ℝ) < x.X ^ (1 / 4 + p.delta / 2 + p.sigma) := Nat.lt_ceil.mp hvShort
    exact ⟨hvA, hvUpper.le.trans
      (Real.rpow_le_rpow_of_exponent_le hX₁ p.typeI_lowerExponent_le_window_upper)⟩
  · right
    obtain ⟨q, ⟨d₁, d₂, hEq, h₁, h₂, hq, hLt, hGt, hBelow, hAbove⟩, _⟩ :=
      exists_unique_roughDivisor_prefix (cubeRootRoughDivisorWeight_squarefree_of_ne_zero hd) (lt_of_not_ge hvA)
        (by rwa [mul_comm])
    have hq₀ : 0 ≤ (q : ℝ) := Nat.cast_nonneg _
    have hUpper : (v : ℝ) * d₁ * q ≤ x.X ^ p.upper := calc
      _ ≤ x.X ^ A * (2 * y) := mul_le_mul hBelow.le
        (cubeRootRoughDivisorWeight_prime_lt hy hd hq).le hq₀ (Real.rpow_nonneg hX.le _)
      _ ≤ x.X ^ A * x.X ^ z := mul_le_mul_of_nonneg_left hY (Real.rpow_nonneg hX.le _)
      _ = x.X ^ (A + z) := (Real.rpow_add hX _ _).symm
      _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hX₁ hAz
    exact ⟨d₁, q, d₂, hEq, h₁, h₂, hq, hLt, hGt, hBelow, hAbove, hLower.trans hAbove, hUpper⟩

/-- The box anchored at the two dyadic lower endpoints of a nonzero product. -/
def BilinearBox.dyadicFactors (m n : ℕ) : BilinearBox where
  M := ((2 ^ Nat.log 2 m : ℕ) : ℝ)
  P := ((2 ^ Nat.log 2 n : ℕ) : ℝ)
  one_le_M := by exact_mod_cast (pow_pos (by decide : 0 < (2 : ℕ)) (Nat.log 2 m))
  one_le_P := by exact_mod_cast (pow_pos (by decide : 0 < (2 : ℕ)) (Nat.log 2 n))
/-- Both factors lie in their designated index sets for the dyadic box containing them. -/
theorem BilinearBox.dyadicFactors_mem {m n : ℕ} (hm : 0 < m) (hn : 0 < n) :
    m ∈ (BilinearBox.dyadicFactors m n).shortIndices ∧ n ∈ (BilinearBox.dyadicFactors m n).longIndices := by
  have hShort (t : ℕ) (ht : 0 < t) :
      t ∈ Ico ⌈((2 ^ Nat.log 2 t : ℕ) : ℝ)⌉₊ ⌈2 * ((2 ^ Nat.log 2 t : ℕ) : ℝ)⌉₊ := by
    apply mem_Ico.mpr
    rw [Nat.ceil_natCast, Nat.lt_ceil]
    refine ⟨Nat.pow_log_le_self 2 ht.ne', ?_⟩
    have hUp := Nat.lt_pow_succ_log_self (by decide : 1 < 2) t
    rw [pow_succ, mul_comm] at hUp
    exact_mod_cast hUp
  exact ⟨hShort m hm, hShort n hn⟩
/-- The dyadic box for a factor pair obeys the bilinear window under the given short-factor bounds. -/
theorem BilinearBox.dyadicFactors_window (x : Scale) (p : DualHeightParameters) {m n : ℕ}
    (hm : 0 < m) (hn : 0 < n) (hLo : 2 * x.X ^ p.lower ≤ (m : ℝ))
    (hHi : (m : ℝ) ≤ x.X ^ p.upper) (hProd : m * n ≤ x.H0) :
    let b := BilinearBox.dyadicFactors m n
    b.cubeRootWindow x p ∧ b.productScale ≤ x.X * x.log ^ 2 := by
  let b := BilinearBox.dyadicFactors m n
  have hMlo : (m : ℝ) < 2 * b.M := Nat.lt_ceil.mp (mem_Ico.mp (BilinearBox.dyadicFactors_mem hm hn).1).2
  have hMhi : b.M ≤ (m : ℝ) := Nat.cast_le.mpr (Nat.pow_log_le_self 2 hm.ne')
  have hPhi : b.P ≤ (n : ℝ) := Nat.cast_le.mpr (Nat.pow_log_le_self 2 hn.ne')
  refine ⟨⟨by linarith only [hLo, hMlo], hMhi.trans hHi⟩, ?_⟩
  calc
    b.productScale ≤ (m : ℝ) * (n : ℝ) := mul_le_mul hMhi hPhi (zero_le_one.trans b.one_le_P) (Nat.cast_nonneg _)
    _ ≤ (x.H0 : ℝ) := by exact_mod_cast hProd
    _ ≤ _ := Nat.floor_le (mul_nonneg (by linarith [x.two_le]) (sq_nonneg _))

/-- Every supported short divisor term has a dyadic box in the general
coefficient window. The outer mark product stays on the other side. -/
theorem cubeRootShortRoughDivisor_has_bilinearBox (x : Scale) (p : DualHeightParameters) {y A z : ℝ}
    (hy : 0 < y) (hY : 2 * y ≤ x.X ^ z) (hA : p.lower ≤ A) (hAz : A + z ≤ p.upper)
    (hMargin : 2 * x.X ^ p.lower ≤ x.X ^ A) {d v a : ℕ}
    (hd : cubeRootRoughDivisorWeight y d ≠ 0) (ha : 0 < a)
    (hvShort : v < p.longTypeICutoff x) (hLong : x.X ^ A ≤ (d : ℝ) * v) (hProd : a * (d * v) ≤ x.H0) :
    ∃ m n : ℕ, ∃ b : BilinearBox,
      m * n = a * (d * v) ∧ m ∈ b.shortIndices ∧ n ∈ b.longIndices ∧
        b.cubeRootWindow x p ∧ b.productScale ≤ x.X * x.log ^ 2 := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hd₀ : 0 < d := Nat.pos_of_ne_zero (cubeRootRoughDivisorWeight_squarefree_of_ne_zero hd).ne_zero
  have hv : 0 < v := by
    by_contra! h
    have hv₀ : v = 0 := by omega
    simp only [hv₀, Nat.cast_zero, mul_zero, not_le.mpr (Real.rpow_pos_of_pos hX A)] at hLong
  have hBox (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (hEq : m * n = a * (d * v))
      (hLo : x.X ^ A ≤ (m : ℝ)) (hHi : (m : ℝ) ≤ x.X ^ p.upper) :
      ∃ b : BilinearBox, m * n = a * (d * v) ∧ m ∈ b.shortIndices ∧ n ∈ b.longIndices ∧
        b.cubeRootWindow x p ∧ b.productScale ≤ x.X * x.log ^ 2 := by
    obtain ⟨hmB, hnB⟩ := BilinearBox.dyadicFactors_mem hm hn
    exact ⟨BilinearBox.dyadicFactors m n, hEq, hmB, hnB,
      BilinearBox.dyadicFactors_window x p hm hn (hMargin.trans hLo) hHi (by rwa [hEq])⟩
  rcases cubeRootShortRoughDivisor_factor x p hy hY hA hAz hd hvShort hLong with h | h
  · refine ⟨v, a * d, hBox _ _ hv (Nat.mul_pos ha hd₀) ?_ h.1 h.2⟩
    ac_rfl
  · obtain ⟨d₁, q, d₂, hD, h₁, h₂, hq, _, _, _, hLo, _, hHi⟩ := h
    have hq₀ := (Nat.prime_of_mem_primeFactors hq).pos
    refine ⟨v * d₁ * q, a * d₂, hBox _ _ (Nat.mul_pos (Nat.mul_pos hv h₁) hq₀) (Nat.mul_pos ha h₂)
      ?_ (by exact_mod_cast hLo) (by exact_mod_cast hHi)⟩
    rw [hD]
    ac_rfl

end LeanGoldbach
