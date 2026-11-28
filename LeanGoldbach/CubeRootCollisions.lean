/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRankTwo

/-! Near-frequency congruences on the actual double-height samples. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Two integers congruent modulo a divisor and closer than its absolute size must coincide. -/
private theorem eq_of_dvd_sub_of_abs_lt {q a b : ℤ} (hq : 0 < q) (hDiv : q ∣ a - b)
    (hClose : |(a : ℝ) - (b : ℝ)| < (q : ℝ)) : a = b := by
  by_contra h
  have hAbs := Int.natAbs_le_of_dvd_ne_zero hDiv (sub_ne_zero.mpr h)
  have hR : (q : ℝ) ≤ |(a : ℝ) - (b : ℝ)| := by
    have hh : (q.natAbs : ℝ) ≤ ((a - b).natAbs : ℝ) := Nat.cast_le.mpr hAbs
    rwa [Nat.cast_natAbs, Nat.cast_natAbs, Int.cast_abs, Int.cast_abs, Int.cast_sub,
      abs_of_pos (show (0 : ℝ) < q by exact_mod_cast hq)] at hh
  exact (not_lt_of_ge hR) hClose
/-- Extract the left divisibility relation satisfied by every Gram congruence row. -/
private theorem gramCongruence_left_dvd {Q Q' a a' : ℕ} {v : GramRow}
    (h : gramCongruence Q Q' a a' v) : (Q : ℤ) ∣ (a : ℤ) * (Q' : ℤ) * v 0 - v 2 := by
  obtain ⟨n, hn⟩ := h.dvd
  refine ⟨(Q' : ℤ) * n + (a' : ℤ) * v 1, ?_⟩
  linear_combination hn

/-- Fixing the first coordinate and residual determines the second denominator in its block. -/
theorem gramCongruence_partnerDenominator_eq {Q Q' Q'' a a' a'' : ℕ} {v w : GramRow}
    (hQ : 0 < Q) (hco : Int.gcd (Q : ℤ) ((a : ℤ) * v 0) = 1)
    (hv : gramCongruence Q Q' a a' v) (hw : gramCongruence Q Q'' a a'' w)
    (hFirst : w 0 = v 0) (hResidual : w 2 = v 2) (hClose : |(Q' : ℝ) - (Q'' : ℝ)| < (Q : ℝ)) :
    Q' = Q'' := by
  have hDv := gramCongruence_left_dvd hv
  have hDw := gramCongruence_left_dvd hw
  rw [hFirst, hResidual] at hDw
  have hD : (Q : ℤ) ∣ ((a : ℤ) * v 0) * ((Q' : ℤ) - (Q'' : ℤ)) := by
    convert dvd_sub hDv hDw using 1
    ring
  have hd := Int.dvd_of_dvd_mul_right_of_gcd_one hD hco
  exact_mod_cast (eq_of_dvd_sub_of_abs_lt (by exact_mod_cast hQ) hd (by simpa only [Int.cast_natCast] using hClose))

/-- With both denominators fixed, the full congruence determines the remaining short coordinate. -/
theorem gramCongruence_second_eq {Q Q' a a' : ℕ} {v w : GramRow}
    (hQ : 0 < Q) (hQ' : 0 < Q') (ha' : a'.Coprime Q')
    (hv : gramCongruence Q Q' a a' v) (hw : gramCongruence Q Q' a a' w)
    (hFirst : w 0 = v 0) (hResidual : w 2 = v 2) (hClose : |(v 1 : ℝ) - (w 1 : ℝ)| < (Q' : ℝ)) :
    v 1 = w 1 := by
  obtain ⟨m, hm⟩ := hv.dvd
  obtain ⟨n, hn⟩ := hw.dvd
  rw [hFirst, hResidual] at hn
  have hQ₀ : (Q : ℤ) ≠ 0 := Int.natCast_ne_zero.mpr hQ.ne'
  have hDiv : (Q' : ℤ) ∣ (a' : ℤ) * (v 1 - w 1) := by
    refine ⟨n - m, mul_left_cancel₀ hQ₀ ?_⟩
    linear_combination hn - hm
  have hc : Int.gcd (Q' : ℤ) (a' : ℤ) = 1 := by
    rw [Int.gcd_natCast_natCast]
    exact ha'.symm.gcd_eq_one
  exact eq_of_dvd_sub_of_abs_lt (by exact_mod_cast hQ')
    (Int.dvd_of_dvd_mul_right_of_gcd_one hDiv hc) hClose

/-- A zero residual forces equality of the two reduced denominators. -/
theorem gramCongruence_zeroResidual_denominator_eq {Q Q' a a' : ℕ} {v : GramRow}
    (hco : Int.gcd (Q : ℤ) ((a : ℤ) * v 0) = 1)
    (hco' : Int.gcd (Q' : ℤ) ((a' : ℤ) * v 1) = 1)
    (h : gramCongruence Q Q' a a' v) (hz : v 2 = 0) : Q = Q' := by
  have hDiv : (Q : ℤ) ∣ ((a : ℤ) * v 0) * (Q' : ℤ) := by
    have h' := gramCongruence_left_dvd h
    rw [hz, sub_zero, mul_right_comm] at h'
    exact h'
  obtain ⟨n, hn⟩ := h.dvd
  have hDiv' : (Q' : ℤ) ∣ ((a' : ℤ) * v 1) * (Q : ℤ) := by
    refine ⟨(a : ℤ) * v 0 - (Q : ℤ) * n, ?_⟩
    rw [hz, sub_zero] at hn
    linear_combination -hn
  exact Nat.dvd_antisymm (by exact_mod_cast Int.dvd_of_dvd_mul_right_of_gcd_one hDiv hco)
    (by exact_mod_cast Int.dvd_of_dvd_mul_right_of_gcd_one hDiv' hco')

namespace DualHeightSamples

variable {x : Scale} {p : DualHeightParameters} {ι : Type*}

/-- The large sample count keeps the denominator block above the short variable. -/
theorem has_shortLength_below_denominatorBlock (p : DualHeightParameters) {η : ℝ}
    (hη : 0 < η) (hησ : η ≤ p.sigma / 4) (C : ℝ) (hC : 0 < C) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) {ι : Type*} (S : DualHeightSamples x p ι) (b : BilinearBox) (γ : ℝ),
      X₀ ≤ x.X → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
      DualHeightSampleBound S η C → b.cubeRootWindow x p → 4 * b.M ≤ x.X ^ (1 / 2 - γ) := by
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp ((tendsto_rpow_atTop hη).eventually_ge_atTop (2 * C))
  obtain ⟨Z, hZ⟩ := Filter.eventually_atTop.mp
    ((tendsto_rpow_atTop (half_pos p.sigma_pos)).eventually_ge_atTop (4 : ℝ))
  refine ⟨max 2 (max Y Z), le_max_left _ _, ?_⟩
  intro x ι S b γ hx hBlock hR hFold hWindow
  have hxY : Y ≤ x.X := (le_max_left Y Z).trans ((le_max_right _ _).trans hx)
  have hxZ : Z ≤ x.X := (le_max_right Y Z).trans ((le_max_right _ _).trans hx)
  have hγ := S.denominatorSaving_le hC.le (hY x.X hxY) hBlock hFold.1 hR
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  calc
    _ ≤ x.X ^ (p.sigma / 2) * x.X ^ p.upper :=
      mul_le_mul (hZ x.X hxZ) hWindow.2 (zero_le_one.trans b.one_le_M) (Real.rpow_nonneg hX.le _)
    _ = x.X ^ (p.sigma / 2 + p.upper) := (Real.rpow_add hX _ _).symm
    _ ≤ _ := by
      apply Real.rpow_le_rpow_of_exponent_le hX₁
      unfold DualHeightParameters.upper
      linarith only [hγ, hησ, le_max_left S.layer.a S.layer.b, S.layer.a_nonneg]
/-- Dividing a short-layer integer and its sample denominator by their prescribed gcd makes them coprime. -/
private theorem coprime_of_shortGcdLayer (b : BilinearBox) {g q n : ℕ} (hg : 0 < g)
    (hn : n ∈ shortGcdLayer b g q) : (n / g).Coprime (q / g) := by
  have he := (mem_filter.mp hn).2
  have h : 0 < n.gcd q := he.symm ▸ hg
  simpa only [he] using Nat.coprime_div_gcd_div_gcd h

/-- At a fixed short coordinate and residual, partners lie in one denominator fiber,
with at most one possible short coordinate per actual partner index. -/
theorem congruencePartner_card_le (S : DualHeightSamples x p ι) (b : BilinearBox) {g : ℕ}
    (hg : 0 < g) {γ : ℝ} (hBlock : S.inDenominatorBlock γ) (hShort : 4 * b.M ≤ x.X ^ (1 / 2 - γ))
    {i : ι} (hi : i ∈ S.divisibleIndices g) {m : ℕ} (hm : m ∈ shortGcdLayer b g (S.denominator i))
    (h : ℤ) (J : Finset (ι × ℕ)) {U : ℕ} (hU : ∀ q, (S.denominatorFiber q).card ≤ U)
    (hJ : ∀ a ∈ J, a.1 ∈ S.divisibleIndices g ∧ a.2 ∈ shortGcdLayer b g (S.denominator a.1) ∧
      gramCongruence (S.denominator i / g) (S.denominator a.1 / g) (S.numerator i) (S.numerator a.1)
        ![((m / g : ℕ) : ℤ), ((a.2 / g : ℕ) : ℤ), h]) : J.card ≤ U := by
  classical
  rcases J.eq_empty_or_nonempty with hEmpty | ⟨a₀, ha₀⟩
  · simp [hEmpty]
  let Q (j : ι) := S.denominator j / g
  have hX : 0 < x.X := by linarith [x.two_le]
  have hgR : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hM : 0 < b.M := zero_lt_one.trans_le b.one_le_M
  let R := x.X ^ (1 / 2 - γ)
  have hR : 0 < R := Real.rpow_pos_of_pos hX _
  have hIndex (j : ι) (hj : j ∈ S.divisibleIndices g) :
      j ∈ S.indices ∧ 0 < Q j ∧ (Q j : ℝ) * (g : ℝ) = S.denominator j ∧
        (S.numerator j).Coprime (Q j) := by
    obtain ⟨hj, hd⟩ := mem_filter.mp hj
    obtain ⟨hq, ha, _, _⟩ := S.dirichlet j hj
    exact ⟨hj, Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp hq).1 hd) hg,
      by exact_mod_cast Nat.div_mul_cancel hd, (mem_filter.mp ha).2.of_dvd_right (Nat.div_dvd_of_dvd hd)⟩
  obtain ⟨hiS, hiQ, hiEq, hiC⟩ := hIndex i hi
  have hco : Int.gcd ((Q i : ℕ) : ℤ) ((S.numerator i : ℤ) * ((m / g : ℕ) : ℤ)) = 1 := by
    rw [← Int.natCast_mul, Int.gcd_natCast_natCast]
    exact (hiC.mul_left (coprime_of_shortGcdLayer b hg hm)).symm.gcd_eq_one
  have hDen (a : ι × ℕ) (ha : a ∈ J) : S.denominator a.1 = S.denominator a₀.1 := by
    obtain ⟨hj, _, hC⟩ := hJ a ha
    obtain ⟨hj₀, _, hC₀⟩ := hJ a₀ ha₀
    obtain ⟨hjS, _, hjEq, _⟩ := hIndex a.1 hj
    obtain ⟨hj₀S, _, hj₀Eq, _⟩ := hIndex a₀.1 hj₀
    have hClose : |(Q a.1 : ℝ) - (Q a₀.1 : ℝ)| < (Q i : ℝ) := by
      apply lt_of_mul_lt_mul_right _ hgR.le
      rw [← abs_of_pos hgR, ← abs_mul, sub_mul, hjEq, hj₀Eq, abs_of_pos hgR, hiEq]
      exact (abs_lt.mpr ⟨by linarith only [(hBlock a.1 hjS).1, (hBlock a₀.1 hj₀S).2],
        by linarith only [(hBlock a.1 hjS).2, (hBlock a₀.1 hj₀S).1]⟩ :
        |(S.denominator a.1 : ℝ) - (S.denominator a₀.1 : ℝ)| < R).trans_le (hBlock i hiS).1
    have he := gramCongruence_partnerDenominator_eq hiQ hco hC hC₀ rfl rfl hClose
    exact_mod_cast (hjEq.symm.trans ((congrArg (fun n : ℕ => (n : ℝ) * (g : ℝ)) he).trans hj₀Eq))
  apply (card_le_card_of_injOn Prod.fst (t := S.denominatorFiber (S.denominator a₀.1)) ?_ ?_).trans (hU _)
  · intro a ha
    exact mem_filter.mpr ⟨(hIndex a.1 (hJ a ha).1).1, hDen a ha⟩
  · intro a ha a' ha' he
    rcases a with ⟨j, n⟩
    rcases a' with ⟨j', n'⟩
    change j = j' at he
    subst j'
    obtain ⟨hj, hn, hC⟩ := hJ (j, n) ha
    obtain ⟨_, hn', hC'⟩ := hJ (j, n') ha'
    obtain ⟨hjS, hjQ, hjEq, hjC⟩ := hIndex j hj
    have hDiv : g ∣ n := (mem_filter.mp hn).2 ▸ Nat.gcd_dvd_left n (S.denominator j)
    have hDiv' : g ∣ n' := (mem_filter.mp hn').2 ▸ Nat.gcd_dvd_left n' (S.denominator j)
    have hEq : ((n / g : ℕ) : ℝ) * (g : ℝ) = n := by exact_mod_cast Nat.div_mul_cancel hDiv
    have hEq' : ((n' / g : ℕ) : ℝ) * (g : ℝ) = n' := by exact_mod_cast Nat.div_mul_cancel hDiv'
    have hClose : |((n / g : ℕ) : ℝ) - ((n' / g : ℕ) : ℝ)| < (Q j : ℝ) := by
      have hUpper : (n : ℝ) < 2 * b.M := Nat.lt_ceil.mp (mem_Ico.mp (mem_filter.mp hn).1).2
      have hUpper' : (n' : ℝ) < 2 * b.M := Nat.lt_ceil.mp (mem_Ico.mp (mem_filter.mp hn').1).2
      have hLower : 2 * b.M ≤ (S.denominator j : ℝ) := by linarith only [hShort, (hBlock j hjS).1, hM]
      apply lt_of_mul_lt_mul_right _ hgR.le
      rw [← abs_of_pos hgR, ← abs_mul, sub_mul, hEq, hEq', abs_of_pos hgR, hjEq]
      exact (abs_lt.mpr ⟨by linarith only [hUpper', Nat.cast_nonneg (α := ℝ) n],
        by linarith only [hUpper, Nat.cast_nonneg (α := ℝ) n']⟩ : |(n : ℝ) - (n' : ℝ)| < 2 * b.M).trans_le hLower
    have hCast : ((n / g : ℕ) : ℤ) = ((n' / g : ℕ) : ℤ) :=
      gramCongruence_second_eq hiQ hjQ hjC hC hC' rfl rfl (by
        change |(((n / g : ℕ) : ℤ) : ℝ) - (((n' / g : ℕ) : ℤ) : ℝ)| < (Q j : ℝ)
        simpa only [Int.cast_natCast] using hClose)
    have hNat : n / g = n' / g := by exact_mod_cast hCast
    exact Prod.ext rfl ((Nat.div_mul_cancel hDiv).symm.trans ((congrArg (· * g) hNat).trans (Nat.div_mul_cancel hDiv')))

end DualHeightSamples
/-- Nonzero residuals of size at most B whose gcd with m reaches the threshold G. -/
def largeRowGcdResiduals (m : ℕ) (B G : ℝ) : Finset ℤ := by
  classical
  exact (Icc (-⌊B⌋) ⌊B⌋ : Finset ℤ).filter (fun h => h ≠ 0 ∧ G ≤ (m.gcd h.natAbs : ℝ))

/-- Count large row gcds by summing the nonzero multiples of divisors of the fixed coordinate. -/
theorem largeRowGcd_residual_card_le (m : ℕ) (hm : 0 < m) {B G : ℝ} (hB : 0 ≤ B) (hG : 0 < G) :
    ((largeRowGcdResiduals m B G).card : ℝ) ≤ (m.divisors.card : ℝ) * (2 * B / G) := by
  classical
  let I := (Icc (-⌊B⌋) ⌊B⌋ : Finset ℤ).filter (fun h => h ≠ 0 ∧ G ≤ (m.gcd h.natAbs : ℝ))
  let J := m.divisors.filter (fun d : ℕ => G ≤ (d : ℝ))
  let F (d : ℕ) := (Icc (-⌊B⌋) ⌊B⌋ : Finset ℤ).filter (fun h => h ≠ 0 ∧ (d : ℤ) ∣ h)
  have hTo : I ⊆ J.biUnion F := by
    intro h hh
    obtain ⟨hRange, hne, hCut⟩ := mem_filter.mp hh
    refine mem_biUnion.mpr ⟨m.gcd h.natAbs, ?_, ?_⟩
    · exact mem_filter.mpr ⟨Nat.mem_divisors.mpr ⟨Nat.gcd_dvd_left .., hm.ne'⟩, hCut⟩
    · exact mem_filter.mpr ⟨hRange, hne, Int.natCast_dvd.mpr (Nat.gcd_dvd_right ..)⟩
  have hF (d : ℕ) (hd : d ∈ J) : ((F d).card : ℝ) ≤ 2 * B / G := by
    have hdG : G ≤ (d : ℝ) := (mem_filter.mp hd).2
    have hdR : (0 : ℝ) < d := hG.trans_le hdG
    let A := B / (d : ℝ)
    let T := (Icc (-⌊A⌋) ⌊A⌋ : Finset ℤ).erase 0
    have hA : 0 ≤ A := div_nonneg hB hdR.le
    have hf (h : ℤ) (hh : h ∈ F d) : h / (d : ℤ) * (d : ℤ) = h :=
      Int.ediv_mul_cancel (mem_filter.mp hh).2.2
    have hMap : Set.MapsTo (fun h : ℤ => h / (d : ℤ)) ↑(F d) ↑T := by
      intro h hh
      obtain ⟨hI, hne, _⟩ := mem_filter.mp hh
      obtain ⟨hlo, hhi⟩ := mem_Icc.mp hI
      have hAbs : |(h : ℝ)| ≤ B := by
        refine abs_le.mpr ⟨?_, Int.le_floor.mp hhi⟩
        have h := (show -(⌊B⌋ : ℤ) ≤ (h : ℝ) by exact_mod_cast hlo)
        linarith only [h, Int.floor_le B]
      have hn : h / (d : ℤ) ≠ 0 := by
        intro he
        apply hne
        simpa only [he, zero_mul] using (hf h hh).symm
      have hQuot : |((h / (d : ℤ) : ℤ) : ℝ)| ≤ A := by
        have he : ((h / (d : ℤ) : ℤ) : ℝ) * (d : ℝ) = h := by exact_mod_cast hf h hh
        apply (le_div_iff₀ hdR).mpr
        calc
          _ = |((h / (d : ℤ) : ℤ) : ℝ) * (d : ℝ)| := by rw [abs_mul, abs_of_pos hdR]
          _ ≤ _ := by rw [he]; exact hAbs
      obtain ⟨h₁, h₂⟩ := abs_le.mp hQuot
      refine mem_erase.mpr ⟨hn, mem_Icc.mpr ⟨?_, Int.le_floor.mpr h₂⟩⟩
      rw [neg_le]
      exact Int.le_floor.mpr (by rw [Int.cast_neg]; linarith only [h₁])
    have hCard := card_le_card_of_injOn (fun h : ℤ => h / (d : ℤ)) hMap
      (fun a ha c hc he => (hf a ha).symm.trans ((congrArg (· * (d : ℤ)) he).trans (hf c hc)))
    have hT : T.card = (2 * ⌊A⌋).toNat := by
      have h := Int.floor_nonneg.mpr hA
      rw [Finset.card_erase_of_mem (Finset.mem_Icc.mpr ⟨by omega, h⟩), Int.card_Icc]
      omega
    have hCount : ((F d).card : ℝ) ≤ 2 * (⌊A⌋ : ℤ) := by
      rw [hT] at hCard
      have h₀ := Int.floor_nonneg.mpr hA
      exact_mod_cast (show ((F d).card : ℤ) ≤ 2 * ⌊A⌋ by omega)
    calc
      _ ≤ 2 * A := hCount.trans (mul_le_mul_of_nonneg_left (Int.floor_le A) (by norm_num))
      _ = 2 * B / (d : ℝ) := by dsimp only [A]; ring
      _ ≤ _ := div_le_div_of_nonneg_left (by positivity) hG hdG
  change (I.card : ℝ) ≤ _
  calc
    _ ≤ ∑ d ∈ J, ((F d).card : ℝ) := by
      exact_mod_cast (card_le_card hTo).trans (card_biUnion_le (s := J) (t := F))
    _ ≤ ∑ _ ∈ J, 2 * B / G := sum_le_sum hF
    _ = (J.card : ℝ) * (2 * B / G) := by rw [sum_const, nsmul_eq_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (card_filter_le _ _)) (by positivity)

namespace DualHeightSamples

variable {x : Scale} {p : DualHeightParameters} {ι : Type*}
/-- Pairs in two short gcd layers discarded because the first coordinate admits a zero or large-gcd Gram residual. -/
def discardedFromFirst (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ) (B G : ℝ) (i j : ι) :
    Finset (ℕ × ℕ) := by
  classical
  exact ((shortGcdLayer b g (S.denominator i)) ×ˢ (shortGcdLayer b g (S.denominator j))).filter (fun n =>
    ∃ h ∈ insert 0 (largeRowGcdResiduals (n.1 / g) B G),
      gramCongruence (S.denominator i / g) (S.denominator j / g) (S.numerator i) (S.numerator j)
        ![((n.1 / g : ℕ) : ℤ), ((n.2 / g : ℕ) : ℤ), h])
/-- At most 2M/g short variables belong to a fixed positive gcd layer of the box. -/
private theorem shortGcdLayer_card_le (b : BilinearBox) (g q : ℕ) (hg : 0 < g) :
    ((shortGcdLayer b g q).card : ℝ) ≤ 2 * b.M / (g : ℝ) := by
  let J := Icc 1 ⌊2 * b.M / (g : ℝ)⌋₊
  have hgR : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hTo : Set.MapsTo (fun m : ℕ => m / g) ↑(shortGcdLayer b g q) ↑J := by
    intro m hm
    obtain ⟨hm, he⟩ := mem_filter.mp hm
    obtain ⟨hlo, hhi⟩ := mem_Ico.mp hm
    have hm₁ : 1 ≤ m := (Nat.ceil_pos.mpr (zero_lt_one.trans_le b.one_le_M)).trans_le hlo
    have hDiv : g ∣ m := he ▸ Nat.gcd_dvd_left m q
    have hMul : ((m / g : ℕ) : ℝ) * (g : ℝ) = m := by exact_mod_cast Nat.div_mul_cancel hDiv
    refine mem_Icc.mpr ⟨Nat.div_pos (Nat.le_of_dvd hm₁ hDiv) hg, Nat.le_floor ((le_div_iff₀ hgR).mpr ?_)⟩
    exact hMul.trans_le (Nat.lt_ceil.mp hhi).le
  have hInj : Set.InjOn (fun m : ℕ => m / g) ↑(shortGcdLayer b g q) := by
    intro m hm n hn he
    have hm₀ : g ∣ m := (mem_filter.mp hm).2 ▸ Nat.gcd_dvd_left m q
    have hn₀ : g ∣ n := (mem_filter.mp hn).2 ▸ Nat.gcd_dvd_left n q
    exact (Nat.div_mul_cancel hm₀).symm.trans ((congrArg (· * g) he).trans (Nat.div_mul_cancel hn₀))
  have hC := card_le_card_of_injOn (fun m : ℕ => m / g) hTo hInj
  have hJ : (J.card : ℝ) ≤ 2 * b.M / (g : ℝ) := by
    have hDen := div_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) (zero_le_one.trans b.one_le_M)) hgR.le
    simpa [J, Nat.card_Icc] using (Nat.floor_le hDen)
  exact (Nat.cast_le.mpr hC).trans hJ

/-- All pairs discarded at a fixed first sample are paid by the short choices,
the allowed integer residuals, and the fiber of their partner denominator. -/
theorem discardedFromFirst_sum_le (S : DualHeightSamples x p ι) (b : BilinearBox) {g : ℕ} (hg : 0 < g)
    {γ B G D : ℝ} (hBlock : S.inDenominatorBlock γ) (hShort : 4 * b.M ≤ x.X ^ (1 / 2 - γ))
    (hB : 0 ≤ B) (hG : 0 < G) (hD : 0 ≤ D) {i : ι} (hi : i ∈ S.divisibleIndices g)
    {U : ℕ} (hU : ∀ q, (S.denominatorFiber q).card ≤ U)
    (hDiv : ∀ m ∈ shortGcdLayer b g (S.denominator i), (((m / g).divisors).card : ℝ) ≤ D) :
    (∑ j ∈ S.divisibleIndices g, ((S.discardedFromFirst b g B G i j).card : ℝ)) ≤
      (2 * b.M / (g : ℝ)) * ((U : ℝ) * (1 + D * (2 * B / G))) := by
  classical
  let I := S.divisibleIndices g
  let L := shortGcdLayer b g (S.denominator i)
  let P (m : ℕ) (j : ι) (n : ℕ) (h : ℤ) :=
    gramCongruence (S.denominator i / g) (S.denominator j / g) (S.numerator i) (S.numerator j)
      ![((m / g : ℕ) : ℤ), ((n / g : ℕ) : ℤ), h]
  let H (m : ℕ) := insert 0 (largeRowGcdResiduals (m / g) B G)
  let J (m : ℕ) := (I ×ˢ b.shortIndices).filter (fun a : ι × ℕ =>
    a.2 ∈ shortGcdLayer b g (S.denominator a.1) ∧ ∃ h ∈ H m, P m a.1 a.2 h)
  let F (m : ℕ) (h : ℤ) := (I ×ˢ b.shortIndices).filter (fun a : ι × ℕ =>
    a.2 ∈ shortGcdLayer b g (S.denominator a.1) ∧ P m a.1 a.2 h)
  have hSum : (∑ j ∈ I, (S.discardedFromFirst b g B G i j).card) = ∑ m ∈ L, (J m).card := by
    simp only [discardedFromFirst, Finset.card_filter, Finset.sum_product, J]
    rw [Finset.sum_comm]
    refine sum_congr rfl (fun m _ => sum_congr rfl fun j _ => ?_)
    change (∑ n ∈ shortGcdLayer b g (S.denominator j), if (∃ h ∈ H m, P m j n h) then (1 : ℕ) else 0) = _
    simp only [shortGcdLayer, sum_filter]
    refine sum_congr rfl (fun n hn => ?_)
    simp only [mem_filter, hn, true_and]
    split_ifs <;> simp_all
  have hCount (m : ℕ) (hm : m ∈ L) : ((J m).card : ℝ) ≤ (U : ℝ) * (1 + D * (2 * B / G)) := by
    have hC : J m ⊆ (H m).biUnion (F m) := by
      intro a ha
      obtain ⟨hBox, hn, h, hh, hCong⟩ := mem_filter.mp ha
      exact mem_biUnion.mpr ⟨h, hh, mem_filter.mpr ⟨hBox, hn, hCong⟩⟩
    have hF (h : ℤ) (_ : h ∈ H m) : (F m h).card ≤ U := by
      apply S.congruencePartner_card_le b hg hBlock hShort hi hm h _ hU
      intro a ha
      obtain ⟨hBox, hn, hCong⟩ := mem_filter.mp ha
      exact ⟨(mem_product.mp hBox).1, hn, hCong⟩
    have hm₀ : 0 < m := (Nat.ceil_pos.mpr (zero_lt_one.trans_le b.one_le_M)).trans_le
      (mem_Ico.mp (mem_filter.mp hm).1).1
    have hmDiv : g ∣ m := (mem_filter.mp hm).2 ▸ Nat.gcd_dvd_left m (S.denominator i)
    have hmPos : 0 < m / g := Nat.div_pos (Nat.le_of_dvd hm₀ hmDiv) hg
    have hH : ((H m).card : ℝ) ≤ 1 + D * (2 * B / G) := by
      have h₁ : ((H m).card : ℝ) ≤ ((largeRowGcdResiduals (m / g) B G).card : ℝ) + 1 := by
        exact_mod_cast card_insert_le (a := (0 : ℤ)) (s := largeRowGcdResiduals (m / g) B G)
      have h₂ := (largeRowGcd_residual_card_le (m / g) hmPos hB hG).trans
        (mul_le_mul_of_nonneg_right (hDiv m hm) (by positivity : 0 ≤ 2 * B / G))
      linarith only [h₁, h₂]
    calc
      _ ≤ ∑ h ∈ H m, ((F m h).card : ℝ) := by
        exact_mod_cast (card_le_card hC).trans (card_biUnion_le (s := H m) (t := F m))
      _ ≤ ∑ _ ∈ H m, (U : ℝ) := sum_le_sum (fun h hh => Nat.cast_le.mpr (hF h hh))
      _ = (U : ℝ) * ((H m).card : ℝ) := by rw [sum_const, nsmul_eq_mul, mul_comm]
      _ ≤ _ := mul_le_mul_of_nonneg_left hH (Nat.cast_nonneg _)
  have hSumR : (∑ j ∈ I, ((S.discardedFromFirst b g B G i j).card : ℝ)) =
      ∑ m ∈ L, ((J m).card : ℝ) := by exact_mod_cast hSum
  rw [hSumR]
  calc
    _ ≤ ∑ _ ∈ L, ((U : ℝ) * (1 + D * (2 * B / G))) := sum_le_sum hCount
    _ = (L.card : ℝ) * ((U : ℝ) * (1 + D * (2 * B / G))) := by rw [sum_const, nsmul_eq_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right (shortGcdLayer_card_le b g (S.denominator i) hg) (by positivity)
/-- Two short multiples of sampled points are near when their circle distance is at most the frequency tolerance. -/
def nearPairAt (S : DualHeightSamples x p ι) (b : BilinearBox) (η : ℝ) (i j : ι) (m m' : ℕ) : Prop :=
  ‖m • S.point i - m' • S.point j‖ ≤ x.X ^ η / b.P
/-- The finite set of near pairs drawn from the two prescribed short gcd layers. -/
def nearPairsAt (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ) (η : ℝ) (i j : ι) :
    Finset (ℕ × ℕ) := by
  classical
  exact ((shortGcdLayer b g (S.denominator i)).product (shortGcdLayer b g (S.denominator j))).filter
    (fun n => S.nearPairAt b η i j n.1 n.2)
/-- Count near pairs by summing the cardinalities of their sets over the eligible sample indices. -/
theorem gcdLayerNearPairCount_eq_sum_card (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ) (η : ℝ) :
    S.gcdLayerNearPairCount b g η =
      ∑ i ∈ S.divisibleIndices g, ∑ j ∈ S.divisibleIndices g, (S.nearPairsAt b g η i j).card := by
  classical
  simp only [gcdLayerNearPairCount, gramNearPairCount, Finset.sum_sigma]
  apply sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro j _
  rw [nearPairsAt, Finset.card_filter]
  change _ = ∑ a ∈ shortGcdLayer b g (S.denominator i) ×ˢ shortGcdLayer b g (S.denominator j),
    if S.nearPairAt b η i j a.1 a.2 then (1 : ℕ) else 0
  simp only [Finset.sum_product, nearPairAt]
  rfl

/-- Lift a near collision to the integer residue of the full reduced modulus. -/
theorem nearPairAt_exists_residual (S : DualHeightSamples x p ι) (b : BilinearBox) {η : ℝ} {g : ℕ}
    (hg : 0 < g) {i j : ι} (hi : i ∈ S.divisibleIndices g) (hj : j ∈ S.divisibleIndices g)
    {m m' : ℕ} (hm : m ∈ shortGcdLayer b g (S.denominator i))
    (hm' : m' ∈ shortGcdLayer b g (S.denominator j)) (hNear : S.nearPairAt b η i j m m') :
    let Q := S.denominator i / g
    let Q' := S.denominator j / g
    let P := (Q : ℝ) * (Q' : ℝ)
    let u := m / g
    let u' := m' / g
    ∃ h : ℤ, Int.ModEq ((Q : ℤ) * (Q' : ℤ)) h
        ((S.numerator i : ℤ) * (Q' : ℤ) * (u : ℤ) - (S.numerator j : ℤ) * (Q : ℤ) * (u' : ℤ)) ∧
      |(h : ℝ) + (P * ((g : ℝ) * S.offset i)) * (u : ℝ) - (P * ((g : ℝ) * S.offset j)) * (u' : ℝ)| ≤
        P * (x.X ^ η / b.P) := by
  intro Q Q' P u u'
  obtain ⟨hi, hgi⟩ := mem_filter.mp hi
  obtain ⟨hj, hgj⟩ := mem_filter.mp hj
  have hQ : 0 < Q := Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp (S.dirichlet i hi).1).1 hgi) hg
  have hQ' : 0 < Q' := Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp (S.dirichlet j hj).1).1 hgj) hg
  have hP : 0 < P := mul_pos (Nat.cast_pos.mpr hQ) (Nat.cast_pos.mpr hQ')
  have hgm : g ∣ m := (mem_filter.mp hm).2 ▸ Nat.gcd_dvd_left m (S.denominator i)
  have hgm' : g ∣ m' := (mem_filter.mp hm').2 ▸ Nat.gcd_dvd_left m' (S.denominator j)
  let α := (S.numerator i : ℝ) / Q + (g : ℝ) * S.offset i
  let β := (S.numerator j : ℝ) / Q' + (g : ℝ) * S.offset j
  let z := (u : ℝ) * α - (u' : ℝ) * β
  let θ := m • S.point i - m' • S.point j
  have hθ : (z : Circle) = θ := by
    simp only [z, θ, AddCircle.coe_sub, ← nsmul_eq_mul, AddCircle.coe_nsmul]
    rw [show (α : Circle) = g • S.point i from (S.smul_point_eq_reduced hi hg hgi).symm,
      show (β : Circle) = g • S.point j from (S.smul_point_eq_reduced hj hg hgj).symm,
      smul_smul, smul_smul, show u * g = m from Nat.div_mul_cancel hgm,
      show u' * g = m' from Nat.div_mul_cancel hgm']
  let r := circleRepresentative θ
  have hz : ((z - r : ℝ) : Circle) = 0 := by
    rw [AddCircle.coe_sub, hθ, coe_circleRepresentative, sub_self]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp hz
  have hnR : (n : ℝ) = z - r := by simpa [zsmul_eq_mul] using hn
  let L : ℤ := (S.numerator i : ℤ) * (Q' : ℤ) * (u : ℤ) -
    (S.numerator j : ℤ) * (Q : ℤ) * (u' : ℤ)
  let h := L - ((Q : ℤ) * (Q' : ℤ)) * n
  refine ⟨h, Int.modEq_iff_dvd.mpr ⟨n, ?_⟩, ?_⟩
  · change L - (L - ((Q : ℤ) * (Q' : ℤ)) * n) = _
    exact sub_sub_cancel _ _
  have hZ : P * z = (L : ℝ) + (P * ((g : ℝ) * S.offset i)) * (u : ℝ) -
      (P * ((g : ℝ) * S.offset j)) * (u' : ℝ) := by
    simp only [z, P, L, α, β, Int.cast_sub, Int.cast_mul, Int.cast_natCast]
    field_simp [Nat.cast_ne_zero.mpr hQ.ne', Nat.cast_ne_zero.mpr hQ'.ne']
    ring
  have hRes : (h : ℝ) + (P * ((g : ℝ) * S.offset i)) * (u : ℝ) -
      (P * ((g : ℝ) * S.offset j)) * (u' : ℝ) = P * r := by
    simp only [h, Int.cast_sub, Int.cast_mul, Int.cast_natCast]
    change (L : ℝ) - P * (n : ℝ) + (P * ((g : ℝ) * S.offset i)) * (u : ℝ) -
        (P * ((g : ℝ) * S.offset j)) * (u' : ℝ) = P * r
    rw [hnR]
    linear_combination -hZ
  rw [hRes, abs_mul, abs_of_pos hP, abs_circleRepresentative]
  exact mul_le_mul_of_nonneg_left hNear hP.le

/-- The denominator block and product deficit bound the lifted residual. -/
theorem nearPairAt_residual_bound (S : DualHeightSamples x p ι) (b : BilinearBox) {γ η : ℝ}
    (hBlock : S.inDenominatorBlock γ) (hη : 0 ≤ η) {g : ℕ} (hg : 0 < g) {i j : ι}
    (hi : i ∈ S.divisibleIndices g) (hj : j ∈ S.divisibleIndices g) {m m' : ℕ}
    (hm : m ∈ shortGcdLayer b g (S.denominator i))
    (hm' : m' ∈ shortGcdLayer b g (S.denominator j)) (h : ℤ) :
    let Q := S.denominator i / g
    let Q' := S.denominator j / g
    let P := (Q : ℝ) * (Q' : ℝ)
    let u := m / g
    let u' := m' / g
    |(h : ℝ) + (P * ((g : ℝ) * S.offset i)) * (u : ℝ) - (P * ((g : ℝ) * S.offset j)) * (u' : ℝ)| ≤
      P * (x.X ^ η / b.P) →
    |(h : ℝ)| ≤ 20 * (b.M / (g : ℝ) ^ 2) * x.X ^ (max (-γ) (b.deficit x - 2 * γ) + η) := by
  intro Q Q' P u u' hWidth
  let s := b.deficit x
  let v := max (-γ) (s - 2 * γ)
  let R := x.X ^ (1 / 2 - γ)
  let L := b.M / (g : ℝ) ^ 2
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 < x.X := by linarith [x.two_le]
  have hgR : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hM : 0 < b.M := zero_lt_one.trans_le b.one_le_M
  have hbP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hD : (0 : ℝ) < x.D := Nat.cast_pos.mpr x.D_pos
  have hR : 0 < R := Real.rpow_pos_of_pos hX _
  have hL : 0 ≤ L := div_nonneg hM.le (sq_nonneg _)
  obtain ⟨hi, hgi⟩ := mem_filter.mp hi
  obtain ⟨hj, hgj⟩ := mem_filter.mp hj
  have hQi : (Q : ℝ) * (g : ℝ) = S.denominator i := by exact_mod_cast Nat.div_mul_cancel hgi
  have hQj : (Q' : ℝ) * (g : ℝ) = S.denominator j := by exact_mod_cast Nat.div_mul_cancel hgj
  have hP : P = (S.denominator i : ℝ) * (S.denominator j : ℝ) / (g : ℝ) ^ 2 := by
    rw [← hQi, ← hQj]
    dsimp only [P]
    field_simp [hgR.ne']
  have hRadius : R / (x.D : ℝ) ≤ 2 * x.X ^ (-γ) := by
    have hSqrt : R = x.X ^ (-γ) * Real.sqrt x.X := by
      dsimp only [R]
      rw [Real.sqrt_eq_rpow, ← Real.rpow_add hX]
      congr 1
      ring
    calc
      _ = x.X ^ (-γ) * (Real.sqrt x.X / (x.D : ℝ)) := by rw [hSqrt, mul_div_assoc]
      _ ≤ x.X ^ (-γ) * 2 := mul_le_mul_of_nonneg_left ((div_le_iff₀ hD).mpr x.sqrt_le_two_mul_D)
        (Real.rpow_nonneg hX.le _)
      _ = _ := mul_comm _ _
  have hProdLower : x.X ^ (1 - s) ≤ b.productScale := by
    have hbW : 0 < b.productScale := mul_pos hM hbP
    have hs : Real.log (x.X / b.productScale) / Real.log x.X ≤ s := le_max_right _ _
    apply (Real.log_le_log_iff (Real.rpow_pos_of_pos hX _) hbW).mp
    rw [Real.log_div hX.ne' hbW.ne'] at hs
    rw [Real.log_rpow hX]
    nlinarith only [(div_le_iff₀ (Real.log_pos hX₁)).mp hs]
  have hWidth' : P * (x.X ^ η / b.P) ≤ 4 * L * x.X ^ (v + η) := by
    have hDen := mul_le_mul (hBlock i hi).2.le (hBlock j hj).2.le (Nat.cast_nonneg _)
      (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) hR.le)
    have hPow₂ : (2 * R) * (2 * R) = 4 * x.X ^ (1 - 2 * γ) := by
      dsimp only [R]
      rw [mul_assoc (2 : ℝ), mul_left_comm _ (2 : ℝ), ← Real.rpow_add hX]
      rw [show 1 / 2 - γ + (1 / 2 - γ) = 1 - 2 * γ by ring]
      ring
    have hInv : 1 / b.productScale ≤ 1 / x.X ^ (1 - s) :=
      one_div_le_one_div_of_le (Real.rpow_pos_of_pos hX _) hProdLower
    calc
      _ ≤ ((4 * x.X ^ (1 - 2 * γ)) / (g : ℝ) ^ 2) * (x.X ^ η / b.P) := by
        rw [hP]
        apply mul_le_mul_of_nonneg_right _ (div_nonneg (Real.rpow_nonneg hX.le _) hbP.le)
        exact div_le_div_of_nonneg_right (hDen.trans_eq hPow₂) (sq_nonneg _)
      _ = (4 * L * (x.X ^ (1 - 2 * γ) * x.X ^ η)) * (1 / b.productScale) := by
        dsimp only [L, BilinearBox.productScale]
        field_simp [hM.ne', hbP.ne', hgR.ne']
      _ ≤ (4 * L * (x.X ^ (1 - 2 * γ) * x.X ^ η)) * (1 / x.X ^ (1 - s)) := by
        exact mul_le_mul_of_nonneg_left hInv
          (mul_nonneg (mul_nonneg (by norm_num) hL) (mul_nonneg (Real.rpow_nonneg hX.le _) (Real.rpow_nonneg hX.le _)))
      _ = 4 * L * x.X ^ (s - 2 * γ + η) := by
        rw [mul_assoc (4 * L), ← Real.rpow_add hX, mul_one_div, ← Real.rpow_sub hX]
        congr 2
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hX₁.le (add_le_add (le_max_right (-γ) (s - 2 * γ)) le_rfl))
        (by positivity)
  have hOffset (i j : ι) (hi : i ∈ S.indices) (hj : j ∈ S.indices)
      {m : ℕ} (hm : m ∈ shortGcdLayer b g (S.denominator i)) :
      |((S.denominator i : ℝ) * (S.denominator j : ℝ) / (g : ℝ) ^ 2) * (m : ℝ) * S.offset i| ≤
        8 * L * x.X ^ (v + η) := by
    obtain ⟨hdi, _, hβ, _⟩ := S.dirichlet i hi
    have hdiR : (0 : ℝ) < S.denominator i := Nat.cast_pos.mpr (mem_Icc.mp hdi).1
    have hmM : (m : ℝ) ≤ 2 * b.M := (Nat.lt_ceil.mp (mem_Ico.mp (mem_filter.mp hm).1).2).le
    have hPos : 0 ≤ (S.denominator i : ℝ) * (S.denominator j : ℝ) / (g : ℝ) ^ 2 * (m : ℝ) := by positivity
    rw [abs_mul, abs_of_nonneg hPos]
    calc
      _ ≤ ((S.denominator i : ℝ) * (S.denominator j : ℝ) / (g : ℝ) ^ 2) * (m : ℝ) *
          x.dirichletRadius (S.denominator i) := mul_le_mul_of_nonneg_left hβ hPos
      _ = ((S.denominator j : ℝ) * (m : ℝ) / (g : ℝ) ^ 2) / (x.D : ℝ) := by
        rw [Scale.dirichletRadius]
        field_simp [hdiR.ne', hgR.ne', hD.ne']
      _ ≤ ((2 * R) * (2 * b.M) / (g : ℝ) ^ 2) / (x.D : ℝ) := by
        refine div_le_div_of_nonneg_right (div_le_div_of_nonneg_right ?_ (sq_nonneg _)) hD.le
        exact mul_le_mul (hBlock j hj).2.le hmM (Nat.cast_nonneg _) (by positivity)
      _ = 4 * L * (R / (x.D : ℝ)) := by dsimp [L]; ring
      _ ≤ 4 * L * (2 * x.X ^ (-γ)) := mul_le_mul_of_nonneg_left hRadius (by positivity)
      _ ≤ _ := by
        rw [show 4 * L * (2 * x.X ^ (-γ)) = 8 * L * x.X ^ (-γ) by ring]
        exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁.le
          ((le_max_left _ _).trans (le_add_of_nonneg_right hη))) (by positivity)
  have huEq : (u : ℝ) * (g : ℝ) = m := by
    exact_mod_cast Nat.div_mul_cancel ((mem_filter.mp hm).2 ▸ Nat.gcd_dvd_left m (S.denominator i))
  have huEq' : (u' : ℝ) * (g : ℝ) = m' := by
    exact_mod_cast Nat.div_mul_cancel ((mem_filter.mp hm').2 ▸ Nat.gcd_dvd_left m' (S.denominator j))
  have he₁ : (P * ((g : ℝ) * S.offset i)) * (u : ℝ) = P * (m : ℝ) * S.offset i := by
    rw [← huEq]
    ring
  have he₂ : (P * ((g : ℝ) * S.offset j)) * (u' : ℝ) = P * (m' : ℝ) * S.offset j := by
    rw [← huEq']
    ring
  rw [he₁, he₂] at hWidth
  have hFirst : |P * (m : ℝ) * S.offset i| ≤ 8 * L * x.X ^ (v + η) := by
    rw [hP]
    exact hOffset i j hi hj hm
  have hSecond : |P * (m' : ℝ) * S.offset j| ≤ 8 * L * x.X ^ (v + η) := by
    rw [hP, mul_comm (S.denominator i : ℝ) (S.denominator j : ℝ)]
    exact hOffset j i hj hi hm'
  have h₁ := abs_sub ((h : ℝ) + P * (m : ℝ) * S.offset i) (P * (m : ℝ) * S.offset i)
  have h₂ := abs_add_le ((h : ℝ) + P * (m : ℝ) * S.offset i - P * (m' : ℝ) * S.offset j)
    (P * (m' : ℝ) * S.offset j)
  rw [add_sub_cancel_right] at h₁
  rw [sub_add_cancel] at h₂
  change |(h : ℝ)| ≤ 20 * L * x.X ^ (v + η)
  linarith only [h₁, h₂, hWidth, hWidth', hFirst, hSecond]

/-- A near collision with nonzero residual and both row gcds below the cutoff belongs to the Gram box. -/
theorem collisionRows_mem_of_residual (S : DualHeightSamples x p ι) (b : BilinearBox) {η B G : ℝ} {g : ℕ}
    (hg : 0 < g) {i j : ι} {m m' : ℕ}
    (hm : m ∈ shortGcdLayer b g (S.denominator i)) (hm' : m' ∈ shortGcdLayer b g (S.denominator j))
    {h : ℤ} (h₀ : h ≠ 0) (hB : |(h : ℝ)| ≤ B)
    (hG : (((m / g).gcd h.natAbs : ℕ) : ℝ) < G)
    (hG' : (((m' / g).gcd h.natAbs : ℕ) : ℝ) < G)
    (hCong : gramCongruence (S.denominator i / g) (S.denominator j / g) (S.numerator i) (S.numerator j)
      ![((m / g : ℕ) : ℤ), ((m' / g : ℕ) : ℤ), h])
    (hShear :
      let P := ((S.denominator i / g : ℕ) : ℝ) * ((S.denominator j / g : ℕ) : ℝ)
      |(h : ℝ) + (P * ((g : ℝ) * S.offset i)) * ((m / g : ℕ) : ℝ) -
        (P * ((g : ℝ) * S.offset j)) * ((m' / g : ℕ) : ℝ)| ≤ P * (x.X ^ η / b.P)) :
    ![((m / g : ℕ) : ℤ), ((m' / g : ℕ) : ℤ), h] ∈ S.collisionRows b g B G η i j := by
  classical
  let v : GramRow := ![((m / g : ℕ) : ℤ), ((m' / g : ℕ) : ℤ), h]
  have hv₀ : v 0 = (m / g : ℕ) := rfl
  have hv₁ : v 1 = (m' / g : ℕ) := rfl
  have hv₂ : v 2 = h := rfl
  have hBounds (q n : ℕ) (hn : n ∈ shortGcdLayer b g q) :
      ((n / g : ℕ) : ℤ) ∈ Ico ⌈b.M / (g : ℝ)⌉ ⌈2 * (b.M / (g : ℝ))⌉ := by
    have hng : g ∣ n := (mem_filter.mp hn).2 ▸ Nat.gcd_dvd_left n q
    have hnR : ((n / g : ℕ) : ℝ) * (g : ℝ) = n := by exact_mod_cast Nat.div_mul_cancel hng
    have hgR : (0 : ℝ) < g := Nat.cast_pos.mpr hg
    obtain ⟨hlo, hhi⟩ := mem_Ico.mp (mem_filter.mp hn).1
    refine mem_Ico.mpr ⟨Int.ceil_le.mpr ?_, Int.lt_ceil.mpr ?_⟩
    · rw [Int.cast_natCast, div_le_iff₀ hgR, hnR]
      exact Nat.ceil_le.mp hlo
    · rw [Int.cast_natCast, ← mul_div_assoc, lt_div_iff₀ hgR, hnR]
      exact Nat.lt_ceil.mp hhi
  have hRes : v 2 ∈ Icc (-⌊B⌋) ⌊B⌋ := by
    rw [hv₂]
    obtain ⟨hlo, hhi⟩ := abs_le.mp hB
    refine mem_Icc.mpr ⟨?_, Int.le_floor.mpr hhi⟩
    rw [neg_le]
    exact Int.le_floor.mpr (by rw [Int.cast_neg]; linarith only [hlo])
  change v ∈ S.collisionRows b g B G η i j
  unfold collisionRows gramRows
  refine mem_filter.mpr ⟨Fintype.mem_piFinset.mpr ?_, h₀, ?_, ?_, ?_, ?_, hCong, ?_⟩
  · intro t
    fin_cases t
    · simpa [hv₀] using hBounds _ _ hm
    · simpa [hv₁] using hBounds _ _ hm'
    · simpa using hRes
  · simpa only [hv₀, Int.natAbs_natCast] using coprime_of_shortGcdLayer b hg hm
  · simpa only [hv₁, Int.natAbs_natCast] using coprime_of_shortGcdLayer b hg hm'
  · simpa only [hv₀, hv₂, Int.natAbs_natCast] using hG
  · simpa only [hv₁, hv₂, Int.natAbs_natCast] using hG'
  · simpa only [hv₀, hv₁, hv₂, Int.cast_natCast] using hShear

/-- Pay every selected near pair either as a discarded pair or as a distinct Gram row. -/
theorem nearPairsAt_card_le_bad_add_rows (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ)
    (η B G : ℝ) (i j : ι) (bad : Finset (ℕ × ℕ))
    (hCover : ∀ a ∈ S.nearPairsAt b g η i j, a ∉ bad → ∃ v ∈ S.collisionRows b g B G η i j,
      v 0 = ((a.1 / g : ℕ) : ℤ) ∧ v 1 = ((a.2 / g : ℕ) : ℤ)) :
    (S.nearPairsAt b g η i j).card ≤ bad.card + (S.collisionRows b g B G η i j).card := by
  classical
  let T := S.nearPairsAt b g η i j
  let I := T \ bad
  have hSelect (a : ℕ × ℕ) (ha : a ∈ I) : ∃ v ∈ S.collisionRows b g B G η i j,
      v 0 = ((a.1 / g : ℕ) : ℤ) ∧ v 1 = ((a.2 / g : ℕ) : ℤ) :=
    hCover a (mem_sdiff.mp ha).1 (mem_sdiff.mp ha).2
  let lift (a : ↑I) := (hSelect a.1 a.2).choose
  have hLift (a : ↑I) := (hSelect a.1 a.2).choose_spec
  have hDiv (a : ↑I) : g ∣ a.1.1 ∧ g ∣ a.1.2 := by
    obtain ⟨hm, hm'⟩ := mem_product.mp (mem_filter.mp (mem_sdiff.mp a.2).1).1
    exact ⟨(mem_filter.mp hm).2 ▸ Nat.gcd_dvd_left _ _, (mem_filter.mp hm').2 ▸ Nat.gcd_dvd_left _ _⟩
  have hInj : Function.Injective lift := by
    intro a c he
    have h₀ : a.1.1 / g = c.1.1 / g := by
      exact_mod_cast ((hLift a).2.1.symm.trans ((congrArg (fun v : GramRow => v 0) he).trans (hLift c).2.1))
    have h₁ : a.1.2 / g = c.1.2 / g := by
      exact_mod_cast ((hLift a).2.2.symm.trans ((congrArg (fun v : GramRow => v 1) he).trans (hLift c).2.2))
    refine Subtype.ext (Prod.ext ?_ ?_)
    · exact (Nat.div_mul_cancel (hDiv a).1).symm.trans ((congrArg (· * g) h₀).trans (Nat.div_mul_cancel (hDiv c).1))
    · exact (Nat.div_mul_cancel (hDiv a).2).symm.trans ((congrArg (· * g) h₁).trans (Nat.div_mul_cancel (hDiv c).2))
  have hCard : I.card ≤ (S.collisionRows b g B G η i j).card := by
    simpa only [Finset.card_attach] using
      (card_le_card_of_injOn (s := I.attach) lift (fun a _ => (hLift a).1) hInj.injOn)
  have hSub : T ⊆ bad ∪ I := by
    intro a ha
    by_cases hb : a ∈ bad
    · exact mem_union_left _ hb
    · exact mem_union_right _ (mem_sdiff.mpr ⟨ha, hb⟩)
  exact (card_le_card hSub).trans ((card_union_le bad I).trans (Nat.add_le_add_left hCard _))
/-- Discard a pair when it fails the residual test from either of its two coordinates. -/
def discardedPairs (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ) (B G : ℝ) (i j : ι) :
    Finset (ℕ × ℕ) := S.discardedFromFirst b g B G i j ∪ (S.discardedFromFirst b g B G j i).image Prod.swap
/-- An integer of absolute value at most B is in the interval with endpoints given by the integer floor of B. -/
private theorem mem_residualInterval_of_abs_le {B : ℝ} {h : ℤ} (hB : |(h : ℝ)| ≤ B) :
    h ∈ Icc (-⌊B⌋) ⌊B⌋ := by
  obtain ⟨hlo, hhi⟩ := abs_le.mp hB
  refine mem_Icc.mpr ⟨?_, Int.le_floor.mpr hhi⟩
  rw [neg_le]
  exact Int.le_floor.mpr (by rw [Int.cast_neg]; linarith only [hlo])
/-- Swapping the sample coordinates and negating the residual preserves the Gram congruence. -/
private theorem gramCongruence_swap_coordinates {Q Q' a a' : ℕ} {u u' h : ℤ}
    (hC : gramCongruence Q Q' a a' ![u, u', h]) : gramCongruence Q' Q a' a ![u', u, -h] := by
  obtain ⟨n, hn⟩ := hC.dvd
  change (a : ℤ) * (Q' : ℤ) * u - (a' : ℤ) * (Q : ℤ) * u' - h = (Q : ℤ) * (Q' : ℤ) * n at hn
  apply Int.modEq_iff_dvd.mpr
  refine ⟨-n, ?_⟩
  change (a' : ℤ) * (Q : ℤ) * u' - (a : ℤ) * (Q' : ℤ) * u - (-h) = (Q' : ℤ) * (Q : ℤ) * (-n)
  linear_combination -hn

/-- Zero residuals and either large row gcd are the only losses in passing to the Gram rows. -/
theorem nearPairsAt_card_le_discarded_add_rows (S : DualHeightSamples x p ι) (b : BilinearBox)
    {γ η B G : ℝ} (hBlock : S.inDenominatorBlock γ) (hη : 0 ≤ η) {g : ℕ} (hg : 0 < g)
    {i j : ι} (hi : i ∈ S.divisibleIndices g) (hj : j ∈ S.divisibleIndices g)
    (hC : 20 * (b.M / (g : ℝ) ^ 2) * x.X ^ (max (-γ) (b.deficit x - 2 * γ) + η) ≤ B) :
    (S.nearPairsAt b g η i j).card ≤ (S.discardedPairs b g B G i j).card + (S.collisionRows b g B G η i j).card := by
  classical
  apply S.nearPairsAt_card_le_bad_add_rows b g η B G i j (S.discardedPairs b g B G i j)
  intro n hn hBad
  obtain ⟨hnm, hNear⟩ := mem_filter.mp hn
  obtain ⟨hm, hm'⟩ := mem_product.mp hnm
  obtain ⟨h, hCong, hShear⟩ := S.nearPairAt_exists_residual b hg hi hj hm hm' hNear
  let v : GramRow := ![((n.1 / g : ℕ) : ℤ), ((n.2 / g : ℕ) : ℤ), h]
  have hv : gramCongruence (S.denominator i / g) (S.denominator j / g) (S.numerator i) (S.numerator j) v := hCong
  have hAbs := (S.nearPairAt_residual_bound b hBlock hη hg hi hj hm hm' h hShear).trans hC
  have hLeft : ∀ k ∈ insert 0 (largeRowGcdResiduals (n.1 / g) B G),
      gramCongruence (S.denominator i / g) (S.denominator j / g) (S.numerator i) (S.numerator j)
        ![((n.1 / g : ℕ) : ℤ), ((n.2 / g : ℕ) : ℤ), k] → False := by
    intro k hk hK
    exact hBad (mem_union_left _ (mem_filter.mpr ⟨hnm, k, hk, hK⟩))
  have h₀ : h ≠ 0 := fun he => hLeft h (mem_insert.mpr (Or.inl he)) hv
  have hG : (((n.1 / g).gcd h.natAbs : ℕ) : ℝ) < G := by
    by_contra! hf
    exact hLeft h (mem_insert_of_mem (mem_filter.mpr ⟨mem_residualInterval_of_abs_le hAbs, h₀, hf⟩)) hv
  have hG' : (((n.2 / g).gcd h.natAbs : ℕ) : ℝ) < G := by
    by_contra! hf
    have hNeg : -h ∈ largeRowGcdResiduals (n.2 / g) B G := mem_filter.mpr ⟨
      mem_residualInterval_of_abs_le (by simpa only [Int.cast_neg, abs_neg] using hAbs), neg_ne_zero.mpr h₀,
      by simpa only [Int.natAbs_neg] using hf⟩
    have hSwap : n.swap ∈ S.discardedFromFirst b g B G j i := mem_filter.mpr
      ⟨mem_product.mpr ⟨hm', hm⟩, -h, mem_insert_of_mem hNeg, gramCongruence_swap_coordinates hv⟩
    exact hBad (mem_union_right _ (mem_image.mpr ⟨n.swap, hSwap, Prod.swap_swap n⟩))
  exact ⟨v, S.collisionRows_mem_of_residual b hg hm hm' h₀ hAbs hG hG' hv hShear, rfl, rfl⟩

/-- Sum the two discarded-pair orientations before normalizing by the Gram budget. -/
theorem discardedPairs_total_card_le (S : DualHeightSamples x p ι) (b : BilinearBox) {g : ℕ} (hg : 0 < g)
    {γ B G D : ℝ} (hBlock : S.inDenominatorBlock γ) (hShort : 4 * b.M ≤ x.X ^ (1 / 2 - γ))
    (hB : 0 ≤ B) (hG : 0 < G) (hD : 0 ≤ D) {U : ℕ} (hU : ∀ q, (S.denominatorFiber q).card ≤ U)
    (hDiv : ∀ i ∈ S.divisibleIndices g, ∀ m ∈ shortGcdLayer b g (S.denominator i), (((m / g).divisors).card : ℝ) ≤ D) :
    (∑ i ∈ S.divisibleIndices g, ∑ j ∈ S.divisibleIndices g, ((S.discardedPairs b g B G i j).card : ℝ)) ≤
      2 * ((S.divisibleIndices g).card : ℝ) * ((2 * b.M / (g : ℝ)) * ((U : ℝ) * (1 + D * (2 * B / G)))) := by
  classical
  let I := S.divisibleIndices g
  let F (i j : ι) := ((S.discardedFromFirst b g B G i j).card : ℝ)
  let K := (2 * b.M / (g : ℝ)) * ((U : ℝ) * (1 + D * (2 * B / G)))
  have hOne : (∑ i ∈ I, ∑ j ∈ I, F i j) ≤ (I.card : ℝ) * K := by
    calc
      _ ≤ ∑ _ ∈ I, K := sum_le_sum (fun i hi => S.discardedFromFirst_sum_le b hg hBlock hShort hB hG hD hi hU (hDiv i hi))
      _ = _ := by rw [sum_const, nsmul_eq_mul]
  calc
    _ ≤ ∑ i ∈ I, ∑ j ∈ I, (F i j + F j i) := by
      refine sum_le_sum (fun i _ => sum_le_sum fun j _ => ?_)
      dsimp only [F, discardedPairs]
      exact_mod_cast (card_union_le _ _).trans (Nat.add_le_add_left card_image_le _)
    _ = (∑ i ∈ I, ∑ j ∈ I, F i j) + (∑ i ∈ I, ∑ j ∈ I, F i j) := by
      simp only [Finset.sum_add_distrib]
      rw [show (∑ i ∈ I, ∑ j ∈ I, F j i) = ∑ i ∈ I, ∑ j ∈ I, F i j from Finset.sum_comm]
    _ ≤ (I.card : ℝ) * K + (I.card : ℝ) * K := add_le_add hOne hOne
    _ = _ := by ring

/-- A common lower endpoint for the rank-one row count gives uniform multiplier
length and radius throughout that layer. -/
theorem rankOne_actualPhases_atLevel (S : DualHeightSamples x p ι) (b : BilinearBox) {g : ℕ}
    (hg : 0 < g) {i j : ι} (hi : i ∈ S.divisibleIndices g) (hj : j ∈ S.divisibleIndices g)
    {η B G J₀ : ℝ} (hJ₀ : 0 < J₀) (hP : 1024 * x.X ^ η ≤ b.P * J₀)
    (hProduct : b.productScale ≤ x.X * x.X ^ η) :
    let rows := S.collisionRows b g B G η i j
    let r := Real.sqrt (x.X ^ η / (b.P * J₀))
    let K := 8 * (b.M / (g : ℝ)) / (J₀ * r)
    let Z := 16 * r
    rowRank rows = 1 → J₀ ≤ (rows.card : ℝ) →
      0 < K ∧ 0 < Z ∧ Z ≤ 1 / 2 ∧ K * Z = 128 * (b.M / (g : ℝ)) / J₀ ∧
      (g : ℝ) * K / x.X ≤ Z ∧
      ∃ k : ℕ, 0 < k ∧ (k : ℝ) ≤ K ∧ max ‖(g * k) • S.point i‖ ‖(g * k) • S.point j‖ ≤ Z := by
  intro rows r K Z hRank hJ
  let J : ℝ := rows.card
  let s := Real.sqrt (x.X ^ η / (b.P * J))
  have hX : 0 < x.X := by linarith [x.two_le]
  have hPower : 0 < x.X ^ η := Real.rpow_pos_of_pos hX _
  have hbP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hgR : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hN : 0 < 8 * (b.M / (g : ℝ)) :=
    mul_pos (by norm_num) (div_pos (zero_lt_one.trans_le b.one_le_M) hgR)
  have hJpos : 0 < J := hJ₀.trans_le hJ
  have hr : 0 < r := Real.sqrt_pos_of_pos (div_pos hPower (mul_pos hbP hJ₀))
  have hs : 0 < s := Real.sqrt_pos_of_pos (div_pos hPower (mul_pos hbP hJpos))
  have hrEq : r ^ 2 = x.X ^ η / (b.P * J₀) := Real.sq_sqrt (div_nonneg hPower.le (mul_nonneg hbP.le hJ₀.le))
  have hsEq : s ^ 2 = x.X ^ η / (b.P * J) := Real.sq_sqrt (div_nonneg hPower.le (mul_nonneg hbP.le hJpos.le))
  have hSmall : 16 * x.X ^ η ≤ b.P * J :=
    ((mul_le_mul_of_nonneg_right (by norm_num : (16 : ℝ) ≤ 1024) hPower.le).trans hP).trans
      (mul_le_mul_of_nonneg_left hJ hbP.le)
  obtain ⟨k, hk, hK, hZ⟩ := S.rankOne_actualPhases b hg hi hj hRank hSmall
  have hRatio : s ≤ r := by
    dsimp only [s, r]
    exact Real.sqrt_le_sqrt (div_le_div_of_nonneg_left hPower.le (mul_pos hbP hJ₀)
      (mul_le_mul_of_nonneg_left hJ hbP.le))
  have hJR : J₀ * r ≤ J * s := by
    apply (sq_le_sq₀ (mul_nonneg hJ₀.le hr.le) (mul_nonneg hJpos.le hs.le)).mp
    rw [mul_pow, mul_pow, hrEq, hsEq]
    have hSq (T : ℝ) (hT : 0 < T) : T ^ 2 * (x.X ^ η / (b.P * T)) = T * x.X ^ η / b.P := by
      field_simp [hT.ne', hbP.ne']
    rw [hSq J₀ hJ₀, hSq J hJpos]
    exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hJ hPower.le) hbP.le
  refine ⟨div_pos hN (mul_pos hJ₀ hr), by dsimp only [Z]; positivity, ?_, ?_, ?_, ⟨k, hk, ?_, ?_⟩⟩
  · change 16 * r ≤ 1 / 2
    apply (sq_le_sq₀ (by positivity) (by norm_num)).mp
    rw [mul_pow, hrEq, show (1 / 2 : ℝ) ^ (2 : ℕ) = 1 / 4 by norm_num]
    rw [← mul_div_assoc, div_le_iff₀ (mul_pos hbP hJ₀)]
    linarith only [hP]
  · dsimp only [K, Z]
    field_simp [hgR.ne', hJ₀.ne', hr.ne']
    ring
  · change (g : ℝ) * (8 * (b.M / (g : ℝ)) / (J₀ * r)) / x.X ≤ 16 * r
    have h₁ : (g : ℝ) * (8 * (b.M / (g : ℝ))) = 8 * b.M := by field_simp [hgR.ne']
    rw [← mul_div_assoc, h₁, div_div, div_le_iff₀ (mul_pos (mul_pos hJ₀ hr) hX)]
    have hEq : 16 * r * (J₀ * r * x.X) = 16 * (x.X * x.X ^ η) / b.P := by
      rw [show 16 * r * (J₀ * r * x.X) = 16 * J₀ * r ^ 2 * x.X by ring, hrEq]
      field_simp [hbP.ne', hJ₀.ne']
    rw [hEq, le_div_iff₀ hbP]
    unfold BilinearBox.productScale at hProduct
    nlinarith only [hProduct, mul_nonneg hX.le hPower.le]
  · exact hK.trans (div_le_div_of_nonneg_left hN.le (mul_pos hJ₀ hr) hJR)
  · exact hZ.trans (mul_le_mul_of_nonneg_left hRatio (by norm_num))
/-- Total number of collision rows from sample pairs whose row family has rank one. -/
def rankOneRows (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ) (B G η : ℝ) : ℕ := by
  classical
  exact ∑ i ∈ S.divisibleIndices g, ∑ j ∈ S.divisibleIndices g,
    let rows := S.collisionRows b g B G η i j
    if rowRank rows = 1 then rows.card else 0
/-- Total number of collision rows from sample pairs whose row family has rank three. -/
def rankThreeRowCount (S : DualHeightSamples x p ι) (b : BilinearBox) (g : ℕ) (B G η : ℝ) : ℕ := by
  classical
  exact ∑ i ∈ S.divisibleIndices g, ∑ j ∈ S.divisibleIndices g,
    let rows := S.collisionRows b g B G η i j
    if rowRank rows = 3 then rows.card else 0

/-- Nonzero residual rows lie in exactly one of the three positive ranks. -/
theorem collisionRows_card_sum_eq_rankSums (S : DualHeightSamples x p ι) (b : BilinearBox)
    (g : ℕ) (B G η : ℝ) :
    (∑ i ∈ S.divisibleIndices g, ∑ j ∈ S.divisibleIndices g, (S.collisionRows b g B G η i j).card) =
      S.rankOneRows b g B G η + S.rankTwoRows b g B G η + S.rankThreeRowCount b g B G η := by
  classical
  simp only [rankOneRows, rankTwoRows, rankThreeRowCount, Finset.sum_filter, ← Finset.sum_add_distrib]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  let rows := S.collisionRows b g B G η i j
  change rows.card = (if rowRank rows = 1 then rows.card else 0) +
    (if rowRank rows = 2 then rows.card else 0) + (if rowRank rows = 3 then rows.card else 0)
  rcases rows.eq_empty_or_nonempty with hEmpty | ⟨v, hv⟩
  · simp [hEmpty]
  · let M := Submodule.span ℚ ((fun v : GramRow => fun k : Fin 3 => (v k : ℚ)) '' (rows : Set GramRow))
    have hRank : rowRank rows = Module.finrank ℚ M := rfl
    have hRank₃ : rowRank rows ≤ 3 := hRank.trans_le (M.finrank_le.trans_eq (by simp))
    have hv₂ : v 2 ≠ 0 := by
      change v ∈ S.collisionRows b g B G η i j at hv
      unfold collisionRows gramRows at hv
      exact (mem_filter.mp hv).2.1
    let V : M := ⟨fun k => (v k : ℚ), Submodule.subset_span ⟨v, hv, rfl⟩⟩
    have hV : V ≠ 0 := by
      intro he
      have h := congrArg (fun w : M => (w : Fin 3 → ℚ) 2) he
      apply hv₂
      exact_mod_cast (show (v 2 : ℚ) = 0 from h)
    have hRank₀ : 0 < rowRank rows := hRank.symm ▸ Module.finrank_pos_iff_exists_ne_zero.mpr ⟨V, hV⟩
    have hCases : rowRank rows = 1 ∨ rowRank rows = 2 ∨ rowRank rows = 3 := by omega
    rcases hCases with h | h | h <;> simp [h]

/-- The total full-rank contribution has a power saving throughout the cube-root window. -/
theorem has_rankThreeRowCount_sum_bound (p : DualHeightParameters) {η : ℝ}
    (hη : 0 < η) (hησ : η ≤ p.sigma / 8) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type*} (S : DualHeightSamples x p ι) (b : BilinearBox) (I : Finset ℕ)
        (B G : ℕ → ℝ), X₀ ≤ x.X → (∀ g ∈ I, 0 < g) →
        b.productScale ≤ x.X * x.log ^ 2 → b.cubeRootWindow x p →
        (∑ g ∈ I, Real.sqrt (S.rankThreeRowCount b g (B g) (G g) η : ℝ)) ≤
          C * S.indices.card * (x.dualHeight S.layer.a / b.P) * x.X ^ (-p.sigma / 4) := by
  classical
  obtain ⟨D, hD, hRank⟩ := has_rankThree_collisionRows_bound
  obtain ⟨A, hA, hLayers⟩ := has_sum_divisibleIndices_card_le hη
  obtain ⟨X₀, hX₀, hLog⟩ := Scale.eventually_log_pow_le_rpow 2 η hη
  refine ⟨Real.sqrt D * A, X₀, mul_pos (Real.sqrt_pos_of_pos hD) hA, hX₀, ?_⟩
  intro x ι S b I B G hx hPos hProd hWindow
  let Z := Real.sqrt (x.X ^ η / b.P)
  let H := x.dualHeight S.layer.a
  let R : ℝ := S.indices.card
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hZ : 0 ≤ Z := Real.sqrt_nonneg _
  have hSq : Z ^ 2 = x.X ^ η / b.P := Real.sq_sqrt (div_nonneg (Real.rpow_nonneg hX.le _) hP.le)
  have hM : 0 ≤ b.M := zero_le_one.trans b.one_le_M
  have hH : 0 ≤ H := (x.dualHeight_pos _).le
  have hEnergy : b.M * Z * x.X ^ η ≤ (H / b.P) * x.X ^ (-p.sigma / 4) := by
    apply (sq_le_sq₀ (mul_nonneg (mul_nonneg hM hZ) (Real.rpow_nonneg hX.le _))
      (mul_nonneg (div_nonneg hH hP.le) (Real.rpow_nonneg hX.le _))).mp
    rw [mul_pow, mul_pow b.M Z, hSq, mul_pow (H / b.P), div_pow]
    dsimp only [H]
    rw [x.dualHeight_sq]
    have hCost : (b.M * b.productScale) * x.X ^ (3 * η) ≤ x.X ^ ((3 / 2 - S.layer.a) + (-p.sigma / 2)) := by
      have hW : b.productScale ≤ x.X ^ (1 + η) := by
        rw [Real.rpow_add hX, Real.rpow_one]
        exact hProd.trans (mul_le_mul_of_nonneg_left (hLog x hx) hX.le)
      calc
        _ ≤ (x.X ^ p.upper * x.X ^ (1 + η)) * x.X ^ (3 * η) := by
          apply mul_le_mul_of_nonneg_right _ (Real.rpow_nonneg hX.le _)
          exact mul_le_mul hWindow.2 hW (mul_nonneg hM hP.le) (Real.rpow_nonneg hX.le _)
        _ = x.X ^ ((p.upper + (1 + η)) + 3 * η) := by
          rw [Real.rpow_add hX (p.upper + (1 + η)) (3 * η), Real.rpow_add hX p.upper (1 + η)]
        _ ≤ _ := by
          apply Real.rpow_le_rpow_of_exponent_le hX₁
          unfold DualHeightParameters.upper
          linarith only [hησ, S.layer.a_le_delta]
    have hE : (x.X ^ η) ^ 2 = x.X ^ (2 * η) := by
      rw [← Real.rpow_mul_natCast hX.le]
      norm_num
      congr 1
      ring
    have hE' : (x.X ^ (-p.sigma / 4)) ^ 2 = x.X ^ (-p.sigma / 2) := by
      rw [← Real.rpow_mul_natCast hX.le]
      congr 1
      push_cast
      ring
    rw [hE, hE']
    apply le_of_mul_le_mul_right _ (sq_pos_of_pos hP)
    calc
      _ = (b.M * b.productScale) * x.X ^ (3 * η) := by
        rw [show 3 * η = η + 2 * η by ring, Real.rpow_add hX]
        unfold BilinearBox.productScale
        field_simp
      _ ≤ x.X ^ ((3 / 2 - S.layer.a) + (-p.sigma / 2)) := hCost
      _ = _ := by rw [Real.rpow_add hX]; field_simp
  have hLocal (g : ℕ) (hg : g ∈ I) : Real.sqrt (S.rankThreeRowCount b g (B g) (G g) η : ℝ) ≤
      (Real.sqrt D * b.M * Z) * ((S.divisibleIndices g).card : ℝ) := by
    let J := S.divisibleIndices g
    let L := D * b.M ^ 2 * (x.X ^ η / b.P)
    have hL : 0 ≤ L := by dsimp [L]; positivity
    apply (Real.sqrt_le_iff).mpr ⟨by positivity, ?_⟩
    calc
      _ ≤ ∑ _ ∈ J, ∑ _ ∈ J, L := by
        unfold rankThreeRowCount
        push_cast
        refine sum_le_sum (fun i hi => sum_le_sum fun j hj => ?_)
        split_ifs with hRk
        · refine (hRank x p S b (hPos g hg) hi hj (B g) (G g) η hRk).trans ?_
          have hgR : (1 : ℝ) ≤ g := by exact_mod_cast hPos g hg
          have hDiv := div_le_self hM hgR
          dsimp only [L]
          exact mul_le_mul_of_nonneg_right
            (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hDiv 2) hD.le) (by positivity)
        · simpa only [Nat.cast_zero] using hL
      _ = _ := by
        simp only [Finset.sum_const, nsmul_eq_mul, mul_pow, Real.sq_sqrt hD.le, hSq, L, J]
        ring
  calc
    _ ≤ ∑ g ∈ I, (Real.sqrt D * b.M * Z) * ((S.divisibleIndices g).card : ℝ) := sum_le_sum hLocal
    _ = (Real.sqrt D * b.M * Z) * (∑ g ∈ I, ((S.divisibleIndices g).card : ℝ)) := by rw [Finset.mul_sum]
    _ ≤ (Real.sqrt D * b.M * Z) * (A * R * x.X ^ η) :=
      mul_le_mul_of_nonneg_left (hLayers x p S I) (by positivity)
    _ = (Real.sqrt D * A * R) * (b.M * Z * x.X ^ η) := by ring
    _ ≤ (Real.sqrt D * A * R) * ((H / b.P) * x.X ^ (-p.sigma / 4)) :=
      mul_le_mul_of_nonneg_left hEnergy (by dsimp [R]; positivity)
    _ = _ := by ring

end DualHeightSamples

end LeanGoldbach
