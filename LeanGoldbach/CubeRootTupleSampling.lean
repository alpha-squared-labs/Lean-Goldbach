/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSeparatedSampling
import LeanGoldbach.CubeRootActualSampling

/-! Finite subproduct windows after a designated subset is placed on one side of a bilinear sum. -/

noncomputable section

open Finset

namespace LeanGoldbach

/-- A fixed scalar preserves a sample mean saving. -/
theorem HasDualHeightMeanSaving.const_mul {s : DualHeightParameters} {F : Scale → Circle → ℂ}
    (hF : HasDualHeightMeanSaving s F) (c : ℂ) : HasDualHeightMeanSaving s (fun x θ => c * F x θ) := by
  by_cases hc : c = 0
  · simpa only [hc, zero_mul] using HasDualHeightMeanSaving.zero s
  intro ε hε
  have hc₀ : 0 < ‖c‖ := norm_pos_iff.mpr hc
  obtain ⟨η, hη, hBound⟩ := hF (ε / ‖c‖) (div_pos hε hc₀)
  refine ⟨η, hη, fun A hA => ?_⟩
  obtain ⟨Y, hY, hBound⟩ := hBound A hA
  refine ⟨Y, hY, fun x ι S γ hx hBlock hCut hSamples => ?_⟩
  simp only [norm_mul, ← mul_sum]
  refine (mul_le_mul_of_nonneg_left (hBound x S γ hx hBlock hCut hSamples) hc₀.le).trans_eq ?_
  calc
    _ = (‖c‖ * (ε / ‖c‖)) * S.indices.card * x.dualHeight S.layer.a := by ring
    _ = _ := by rw [mul_comm ‖c‖, div_mul_cancel₀ _ hc₀.ne']
/-- Inclusion-exclusion expansion of one minus a product of complementary weights. -/
theorem one_sub_prod_one_sub_eq_sum_nonempty_powerset {ι R : Type*} [DecidableEq ι] [CommRing R]
    (I : Finset ι) (f : ι → R) :
    1 - ∏ i ∈ I, (1 - f i) =
      ∑ J ∈ I.powerset.erase ∅, -((-1 : R) ^ J.card) * ∏ i ∈ J, f i := by
  rw [Finset.prod_sub (fun _ => 1) f, ← Finset.add_sum_erase _ _ (Finset.empty_mem_powerset I)]
  simp only [Finset.prod_const_one, Finset.card_empty, pow_zero, mul_one, Finset.prod_empty,
    sub_add_cancel_left, ← neg_mul, ← Finset.sum_neg_distrib]

/-- Tuples of positive integers whose product lies in the frequency cutoff. -/
def sampledAtomTuples (k N : ℕ) : Finset (Fin k → ℕ) :=
  (Fintype.piFinset (fun _ : Fin k => Icc 1 N)).filter fun t => (∏ i, t i) ≤ N
/-- Reindexes sums over all ordered factorizations up to N by bounded atom tuples. -/
theorem sum_orderedDivisorTuples_eq_sampledAtomTuples {R : Type*} [AddCommMonoid R] (k N : ℕ)
    (F : (Fin k → ℕ) → R) :
    (∑ n ∈ Icc 1 N, ∑ t ∈ orderedDivisorTuples k n, F t) = ∑ t ∈ sampledAtomTuples k N, F t := by
  rw [Finset.sum_sigma' _ _ (fun _ => F)]
  refine Finset.sum_bij' (fun t _ => t.2) (fun t _ => ⟨∏ i, t i, t⟩) ?_ ?_ ?_ (fun _ _ => rfl) (fun _ _ => rfl)
  · intro t ht
    obtain ⟨hN, hT⟩ := mem_sigma.mp ht
    obtain ⟨hPos, hProd⟩ := mem_orderedDivisorTuples.mp hT
    refine mem_filter.mpr ⟨Fintype.mem_piFinset.mpr (fun i => ?_), hProd ▸ (mem_Icc.mp hN).2⟩
    have hD := Fintype.mem_piFinset.mp (mem_filter.mp hT).1 i
    exact mem_Icc.mpr ⟨Nat.pos_of_mem_divisors hD,
      (Nat.le_of_dvd (Nat.pos_of_ne_zero hPos) (Nat.dvd_of_mem_divisors hD)).trans (mem_Icc.mp hN).2⟩
  · intro t ht
    obtain ⟨hRange, hProd⟩ := mem_filter.mp ht
    have hPos : 0 < ∏ i, t i := Finset.prod_pos fun i _ => (mem_Icc.mp (Fintype.mem_piFinset.mp hRange i)).1
    exact mem_sigma.mpr ⟨mem_Icc.mpr ⟨hPos, hProd⟩, mem_orderedDivisorTuples.mpr ⟨hPos.ne', rfl⟩⟩
  · rintro ⟨n, t⟩ ht
    have hProd := (mem_orderedDivisorTuples.mp (mem_sigma.mp ht).2).2
    rw [hProd]

/-- Atom tuples for one side of a split, with the other coordinates set to one. -/
def oneSideAtomTuples {k : ℕ} (N : ℕ) (S : Finset (Fin k)) : Finset (Fin k → ℕ) :=
  (sampledAtomTuples k N).filter fun t => ∀ i ∉ S, t i = 1
/-- A one-sided tuple has positive entries, equals one off its support, and has product at most N. -/
theorem oneSideAtomTuples_data {k N : ℕ} {S : Finset (Fin k)} {t : Fin k → ℕ}
    (h : t ∈ oneSideAtomTuples N S) : (∀ i, 1 ≤ t i) ∧ (∀ i ∉ S, t i = 1) ∧ (∏ i, t i) ≤ N := by
  obtain ⟨ht, hOut⟩ := mem_filter.mp h
  obtain ⟨hRange, hProd⟩ := mem_filter.mp ht
  exact ⟨fun i => (mem_Icc.mp (Fintype.mem_piFinset.mp hRange i)).1, hOut, hProd⟩
/-- Splits a bounded product tuple into complementary coordinate blocks with the joint product cutoff. -/
private theorem sum_atomTuples_split {R : Type*} [AddCommMonoid R] {k : ℕ} (N : ℕ) (S : Finset (Fin k))
    (F : (Fin k → ℕ) → R) :
    (∑ t ∈ sampledAtomTuples k N, F t) = ∑ a ∈ oneSideAtomTuples N S,
      ∑ b ∈ oneSideAtomTuples N (univ \ S),
        if (∏ i, a i) * (∏ i, b i) ≤ N then F (fun i => a i * b i) else 0 := by
  let A := oneSideAtomTuples N S
  let B := oneSideAtomTuples N (univ \ S)
  let T := (A ×ˢ B).filter fun t => (∏ i, t.1 i) * (∏ i, t.2 i) ≤ N
  let L (t : Fin k → ℕ) (i : Fin k) := if i ∈ S then t i else 1
  let R' (t : Fin k → ℕ) (i : Fin k) := if i ∈ S then 1 else t i
  let merge (p : (Fin k → ℕ) × (Fin k → ℕ)) (i : Fin k) := p.1 i * p.2 i
  have hOne (t : Fin k → ℕ) (ht : t ∈ sampledAtomTuples k N) : 1 ≤ N :=
    (Finset.one_le_prod₀ fun i _ => (mem_Icc.mp (Fintype.mem_piFinset.mp (mem_filter.mp ht).1 i)).1).trans
      (mem_filter.mp ht).2
  have hL (t : Fin k → ℕ) (ht : t ∈ sampledAtomTuples k N) : L t ∈ A := by
    obtain ⟨hRange, hProd⟩ := mem_filter.mp ht
    refine mem_filter.mpr ⟨mem_filter.mpr ⟨Fintype.mem_piFinset.mpr (fun i => ?_), ?_⟩,
      fun i hi => ite_eq_right hi⟩
    · by_cases hi : i ∈ S
      · simpa only [L, ite_eq_left hi] using Fintype.mem_piFinset.mp hRange i
      · exact mem_Icc.mpr (by simp only [L, ite_eq_right hi]; exact ⟨le_rfl, hOne t ht⟩)
    · exact (Finset.prod_le_prod (fun i _ => by
        by_cases hi : i ∈ S
        · simp only [L, ite_eq_left hi, le_refl]
        · simpa only [L, ite_eq_right hi] using (mem_Icc.mp (Fintype.mem_piFinset.mp hRange i)).1)).trans hProd
  have hR (t : Fin k → ℕ) (ht : t ∈ sampledAtomTuples k N) : R' t ∈ B := by
    obtain ⟨hRange, hProd⟩ := mem_filter.mp ht
    refine mem_filter.mpr ⟨mem_filter.mpr ⟨Fintype.mem_piFinset.mpr (fun i => ?_), ?_⟩, fun i hi => ?_⟩
    · by_cases hi : i ∈ S
      · exact mem_Icc.mpr (by simp only [R', ite_eq_left hi]; exact ⟨le_rfl, hOne t ht⟩)
      · simpa only [R', ite_eq_right hi] using Fintype.mem_piFinset.mp hRange i
    · exact (Finset.prod_le_prod (fun i _ => by
        by_cases hi : i ∈ S
        · simpa only [R', ite_eq_left hi] using (mem_Icc.mp (Fintype.mem_piFinset.mp hRange i)).1
        · simp only [R', ite_eq_right hi, le_refl])).trans hProd
    · exact ite_eq_left (not_not.mp (by simpa only [Finset.mem_sdiff, Finset.mem_univ, true_and] using hi))
  have hMergeL (t : Fin k → ℕ) : merge (L t, R' t) = t := by
    funext i
    by_cases hi : i ∈ S <;> simp [merge, L, R', hi]
  calc
    _ = ∑ t ∈ T, F (merge t) := by
      refine Finset.sum_bij' (fun t _ => (L t, R' t)) (fun t _ => merge t) ?_ ?_ ?_ ?_ ?_
      · intro t ht
        refine mem_filter.mpr ⟨mem_product.mpr ⟨hL t ht, hR t ht⟩, ?_⟩
        change (∏ i, L t i) * (∏ i, R' t i) ≤ N
        rw [← Finset.prod_mul_distrib]
        simpa only [show (fun i => L t i * R' t i) = t from hMergeL t] using (mem_filter.mp ht).2
      · intro t ht
        obtain ⟨hPair, hProd⟩ := mem_filter.mp ht
        obtain ⟨ha, hb⟩ := mem_product.mp hPair
        have hPos (i : Fin k) : 1 ≤ merge t i := Nat.one_le_iff_ne_zero.mpr
          (Nat.mul_pos ((oneSideAtomTuples_data ha).1 i) ((oneSideAtomTuples_data hb).1 i)).ne'
        have hTop : (∏ i, merge t i) ≤ N := by simpa only [merge, Finset.prod_mul_distrib] using hProd
        exact mem_filter.mpr ⟨Fintype.mem_piFinset.mpr (fun i => mem_Icc.mpr ⟨hPos i,
          (Nat.le_of_dvd (Finset.prod_pos fun j _ => hPos j) (Finset.dvd_prod_of_mem (merge t) (mem_univ i))).trans
            hTop⟩), hTop⟩
      · exact fun t _ => hMergeL t
      · intro t ht
        obtain ⟨ha, hb⟩ := mem_product.mp (mem_filter.mp ht).1
        apply Prod.ext <;> funext i
        · by_cases hi : i ∈ S
          · have hbi := (oneSideAtomTuples_data hb).2.1 i (fun h => (mem_sdiff.mp h).2 hi)
            simp only [L, ite_eq_left hi, merge, hbi, mul_one]
          · simp only [L, ite_eq_right hi, (oneSideAtomTuples_data ha).2.1 i hi]
        · by_cases hi : i ∈ S
          · have hbi := (oneSideAtomTuples_data hb).2.1 i (fun h => (mem_sdiff.mp h).2 hi)
            simp only [R', ite_eq_left hi, hbi]
          · simp only [R', ite_eq_right hi, merge, (oneSideAtomTuples_data ha).2.1 i hi, one_mul]
      · exact fun t _ => congrArg F (hMergeL t).symm
    _ = _ := by rw [Finset.sum_filter, Finset.sum_product]

/-- The sum before grouping a designated atom subset, with the common logarithm
and radial weight at the full product. -/
def sampledAtomWindowSum (x : Scale) {k : ℕ} (a : Fin k → ℕ → ℂ)
    (W : (Fin k → ℕ) → ℂ) (θ : Circle) : ℂ :=
  ∑ t ∈ sampledAtomTuples k x.H0,
    let n := ∏ i, t i
    (∏ i, a i (t i)) * W t *
      (Real.log n : ℂ) * (roughProductWindow x n : ℂ) * (x.damping n : ℂ) * frequency n θ
/-- Inserting a finite sum of windows adds the corresponding sampled atom sums. -/
theorem sampledAtomWindowSum_sum (x : Scale) {k : ℕ} {ι : Type*} (a : Fin k → ℕ → ℂ)
    (I : Finset ι) (W : ι → (Fin k → ℕ) → ℂ) (θ : Circle) :
    sampledAtomWindowSum x a (fun t => ∑ i ∈ I, W i t) θ =
      ∑ i ∈ I, sampledAtomWindowSum x a (W i) θ := by
  unfold sampledAtomWindowSum
  simp only [Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_comm
/-- A scalar factor in the window pulls out of the sampled atom sum. -/
theorem sampledAtomWindowSum_const_mul (x : Scale) {k : ℕ} (a : Fin k → ℕ → ℂ)
    (e : ℂ) (W : (Fin k → ℕ) → ℂ) (θ : Circle) :
    sampledAtomWindowSum x a (fun t => e * W t) θ = e * sampledAtomWindowSum x a W θ := by
  unfold sampledAtomWindowSum
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by dsimp only; ring
/-- The fibre of a fixed one-sided product is bounded by a power of its divisor count. -/
private theorem oneSideAtomTuple_fiber_card {k : ℕ} (N : ℕ) (S : Finset (Fin k)) (m : ℕ) :
    ((oneSideAtomTuples N S).filter (fun t => (∏ i, t i) = m)).card ≤ m.divisors.card ^ k := by
  calc
    _ ≤ (Fintype.piFinset (fun _ : Fin k => m.divisors)).card := by
      refine Finset.card_le_card (fun t ht => Fintype.mem_piFinset.mpr fun i => ?_)
      obtain ⟨ht, hProd⟩ := mem_filter.mp ht
      exact Nat.mem_divisors.mpr ⟨hProd ▸ Finset.dvd_prod_of_mem t (mem_univ i),
        (hProd ▸ Finset.prod_pos (fun j _ => (oneSideAtomTuples_data ht).1 j)).ne'⟩
    _ = _ := by simp
/-- Bounds the total absolute one-sided coefficient at a given product by a divisor-count power. -/
private theorem groupedAtomWeights_le {k : ℕ} (N : ℕ) (S : Finset (Fin k)) (a : Fin k → ℕ → ℂ)
    (hA : ∀ i n, ‖a i n‖ ≤ 1) (m : ℕ) :
    (∑ t ∈ oneSideAtomTuples N S with (∏ i, t i) = m, ‖∏ i ∈ S, a i (t i)‖) ≤
      (m.divisors.card : ℝ) ^ k := by
  calc
    _ ≤ ∑ _t ∈ oneSideAtomTuples N S with (∏ i, _t i) = m, (1 : ℝ) := by
      refine Finset.sum_le_sum fun t _ => ?_
      rw [norm_prod]
      exact Finset.prod_le_one₀ (fun _ _ => norm_nonneg _) (fun i _ => hA i (t i))
    _ ≤ _ := by
      simp only [sum_const, nsmul_eq_mul, mul_one]
      exact_mod_cast oneSideAtomTuple_fiber_card N S m
/-- The logarithm of a natural number is monotone in its argument. -/
private theorem monotone_natLog : Monotone (fun n : ℕ => Real.log n) := by
  intro a b hab
  by_cases ha : a = 0
  · simpa only [ha, Nat.cast_zero, Real.log_zero] using Real.log_natCast_nonneg b
  · exact Real.log_le_log (Nat.cast_pos.mpr (Nat.pos_of_ne_zero ha)) (Nat.cast_le.mpr hab)

set_option maxHeartbeats 1000000 in
/-- Combine the separated frequency cutoff and monotone subproduct gates
with an additional weight having a uniform separation bound. -/
theorem hasDualHeightMeanSaving_sampledAtomWindows_of_separated {k : ℕ} {ι : Type}
    (s : DualHeightParameters) (hBilinear : HasCubeRootBilinearEstimate s)
    (S : Finset (Fin k)) (I : Finset ι) (block : ι → Finset (Fin k))
    (a : Scale → Fin k → ℕ → ℂ) (W : Scale → ι → ℕ → ℝ)
    (hA : ∀ x i n, ‖a x i n‖ ≤ 1)
    (hMono : ∀ x i, i ∈ I → Monotone (W x i) ∨ Antitone (W x i))
    (hW : ∀ x i, i ∈ I → ∀ n, W x i n ∈ Set.Icc 0 1)
    (extra : Scale → (Fin k → ℕ) → ℂ) {A : ℝ}
    (hExtra : ∀ x, ∃ E : FiniteBilinearWeight (oneSideAtomTuples x.H0 S)
      (oneSideAtomTuples x.H0 (univ \ S)) (fun l r => extra x (fun i => l i * r i)), E.amplitudeSum ≤ A)
    (hWindow : ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ t : Fin k → ℕ,
      (∀ i, 0 < t i) → (∏ i, t i) ≤ x.H0 →
      (∏ j ∈ I, (W x j (∏ i ∈ block j, t i) : ℂ)) ≠ 0 →
        2 * x.X ^ s.lower ≤ ((∏ i ∈ S, t i : ℕ) : ℝ) ∧ ((∏ i ∈ S, t i : ℕ) : ℝ) ≤ x.X ^ s.upper) :
    HasDualHeightMeanSaving s (fun x θ => sampledAtomWindowSum x (a x)
      (fun t => (∏ j ∈ I, (W x j (∏ i ∈ block j, t i) : ℂ)) * extra x t) θ) := by
  classical
  apply hasDualHeightMeanSaving_of_bilinearExpansion s hBilinear
  intro η τ hη hτ
  let d := I.card + 4
  let τ' := τ / (3 * (d : ℝ))
  have hτ' : 0 < τ' := by dsimp only [τ', d]; positivity
  obtain ⟨Y, hY, hWindow⟩ := hWindow
  obtain ⟨T, _, hDiv⟩ := Scale.eventually_divisors_card_pow_le k hη
  obtain ⟨Yτ, _, hBits⟩ := eventually_hardSeparation_amplitude_le_rpow hτ'
  have hThird : 0 < τ / 3 := div_pos hτ (by norm_num)
  obtain ⟨Zτ, _, hLogτ⟩ := Scale.eventually_log_pow_le_rpow 2 (τ / 3) hThird
  obtain ⟨U, hExtraBound⟩ := Filter.eventually_atTop.mp ((tendsto_rpow_atTop hThird).eventually_ge_atTop A)
  obtain ⟨Y₀, _, hLog₀⟩ := Scale.eventually_log_pow_le_rpow 2 1 one_pos
  refine ⟨max Y (max T (max Yτ (max Zτ (max U (max Y₀ (Real.exp 2)))))), hY.trans (le_max_left _ _),
    fun x _ _ hx => ?_⟩
  simp only [max_le_iff] at hx
  obtain ⟨hxY, hxT, hxYτ, hxZτ, hxU, hxY₀, hx₂⟩ := hx
  let N := x.H0
  let K : ℝ := (Nat.log 2 (N + 2) + 1 : ℕ)
  let L := oneSideAtomTuples N S
  let R := oneSideAtomTuples N (univ \ S)
  let m (t : Fin k → ℕ) := ∏ i, t i
  let r (j : ι) (t : Fin k → ℕ) := ∏ i ∈ block j, t i
  let u (t : Fin k → ℕ) := ∏ i ∈ S, a x i (t i)
  let v (t : Fin k → ℕ) := ∏ i ∈ univ \ S, a x i (t i)
  obtain ⟨E, hE⟩ := hExtra x
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := one_le_two.trans x.two_le
  have hlog : 2 ≤ x.log := by
    simpa only [Scale.log, Real.log_exp] using
      Real.log_le_log (Real.exp_pos (2 : ℝ)) (hx₂.trans (by linarith [x.two_le] : x.X ≤ 2 * x.X))
  have hlog₁ : 1 ≤ x.log := one_le_two.trans hlog
  have hN : 0 < N := Nat.le_floor (by
    simpa only [Nat.cast_one] using
      (show (1 : ℝ) ≤ x.X * x.log ^ 2 from hX₁.trans (le_mul_of_one_le_right hX.le (one_le_pow₀ hlog₁))))
  have hLogN : Real.log (N : ℕ) ≤ x.log ^ 2 := by
    have hN' : (N : ℝ) ≤ x.X ^ 2 := calc
      _ ≤ x.X * x.log ^ 2 := Nat.floor_le (by positivity)
      _ ≤ x.X * x.X := mul_le_mul_of_nonneg_left (by simpa only [Real.rpow_one] using hLog₀ x hxY₀) hX.le
      _ = _ := (pow_two _).symm
    calc
      _ ≤ Real.log (x.X ^ 2) := Real.log_le_log (Nat.cast_pos.mpr hN) hN'
      _ = 2 * Real.log x.X := by rw [Real.log_pow]; norm_num
      _ ≤ 2 * x.log := mul_le_mul_of_nonneg_left (Real.log_le_log hX (by linarith [x.two_le])) (by norm_num)
      _ ≤ _ := by rw [pow_two]; exact mul_le_mul_of_nonneg_right hlog (zero_le_one.trans hlog₁)
  have hK : 0 ≤ K := Nat.cast_nonneg _
  have hPos {J : Finset (Fin k)} {t : Fin k → ℕ} (ht : t ∈ oneSideAtomTuples N J) : 0 < m t ∧ m t ≤ N :=
    ⟨Finset.prod_pos (fun i _ => (oneSideAtomTuples_data ht).1 i), (oneSideAtomTuples_data ht).2.2⟩
  have hSub {J : Finset (Fin k)} (j : ι) {t : Fin k → ℕ} (ht : t ∈ oneSideAtomTuples N J) :
      0 < r j t ∧ r j t ≤ m t :=
    ⟨Finset.prod_pos (fun i _ => (oneSideAtomTuples_data ht).1 i), Nat.le_of_dvd (hPos ht).1
      (Finset.prod_dvd_prod_of_subset _ _ _ (Finset.subset_univ _))⟩
  let gate (j : ι) (l b : Fin k → ℕ) : ℂ := if Monotone (W x j) then
      (W x j (min N (r j l * r j b)) : ℂ) else
      ((if r j l * r j b ≤ N then W x j (r j l * r j b) else 0 : ℝ) : ℂ)
  have hGate j (hj : j ∈ I) : ∃ G : FiniteBilinearWeight L R (gate j), G.amplitudeSum ≤ K := by
    have hm (l : Fin k → ℕ) (hl : l ∈ L) := (hSub j hl).1
    have hn (b : Fin k → ℕ) (hb : b ∈ R) : 0 < r j b ∧ r j b ≤ N :=
      ⟨(hSub j hb).1, (hSub j hb).2.trans (hPos hb).2⟩
    by_cases h : Monotone (W x j)
    · refine ⟨(FiniteBilinearWeight.increasingProduct (W x j) N (r j) (r j) hm hn).congr
        (fun _ _ _ _ => (ite_eq_left h).symm), ?_⟩
      change (FiniteBilinearWeight.increasingProduct (W x j) N (r j) (r j) hm hn).amplitudeSum ≤ K
      rw [FiniteBilinearWeight.amplitudeSum_increasingProduct _ hN h (hW x j hj 1).1]
      exact mul_le_of_le_one_left hK (hW x j hj N).2
    · have hAnti := (hMono x j hj).resolve_left h
      refine ⟨(FiniteBilinearWeight.decreasingProduct (W x j) N (r j) (r j) hm hn).congr
        (fun _ _ _ _ => (ite_eq_right h).symm), ?_⟩
      change (FiniteBilinearWeight.decreasingProduct (W x j) N (r j) (r j) hm hn).amplitudeSum ≤ K
      rw [FiniteBilinearWeight.amplitudeSum_decreasingProduct _ hN hAnti (hW x j hj N).1]
      exact mul_le_of_le_one_left hK (hW x j hj 1).2
  obtain ⟨G, hG⟩ := FiniteBilinearWeight.exists_prod I gate (fun _ => K) hGate
  let cut (l b : Fin k → ℕ) : ℂ := ((if m l * m b ≤ N then roughProductWindow x (m l * m b : ℕ) else 0 : ℝ) : ℂ)
  let logTerm (l b : Fin k → ℕ) : ℂ := (Real.log (min N (m l * m b) : ℕ) : ℂ)
  let Cut : FiniteBilinearWeight L R cut := FiniteBilinearWeight.decreasingProduct
    (fun t => roughProductWindow x (t : ℕ)) N m m (fun l hl => (hPos hl).1) (fun b hb => hPos hb)
  let Log : FiniteBilinearWeight L R logTerm := FiniteBilinearWeight.increasingProduct
    (fun t : ℕ => Real.log t) N m m (fun l hl => (hPos hl).1) (fun b hb => hPos hb)
  let F (l b : Fin k → ℕ) := cut l b * logTerm l b * (∏ j ∈ I, gate j l b) * extra x (fun i => l i * b i)
  let Sep : FiniteBilinearWeight L R F := ((Cut.mul Log).mul G).mul E
  have hCut : Cut.amplitudeSum ≤ K := by
    rw [show Cut.amplitudeSum = roughProductWindow x 1 * K by
      simpa only [Nat.cast_one] using FiniteBilinearWeight.amplitudeSum_decreasingProduct _ hN
        (antitone_roughProductWindow_nat x) (Real.smoothTransition.nonneg _) m m
        (fun l hl => (hPos hl).1) (fun b hb => hPos hb)]
    exact mul_le_of_le_one_left hK (Real.smoothTransition.le_one _)
  have hLog : Log.amplitudeSum ≤ x.log ^ 2 * K := by
    rw [show Log.amplitudeSum = Real.log (N : ℕ) * K from
      FiniteBilinearWeight.amplitudeSum_increasingProduct _ hN monotone_natLog (Real.log_natCast_nonneg _) _ _ _ _]
    exact mul_le_mul_of_nonneg_right hLogN hK
  have hBaseAmp : ((Cut.mul Log).mul G).amplitudeSum ≤ x.log ^ 2 * K ^ (I.card + 2) := by
    rw [FiniteBilinearWeight.amplitudeSum_mul, FiniteBilinearWeight.amplitudeSum_mul]
    simp only [Finset.prod_const] at hG
    calc
      _ ≤ (K * (x.log ^ 2 * K)) * K ^ I.card :=
        mul_le_mul (mul_le_mul hCut hLog Log.amplitudeSum_nonneg hK) hG G.amplitudeSum_nonneg (by positivity)
      _ = _ := by rw [pow_add, pow_two]; ring
  have hAmp : Sep.amplitudeSum ≤ (x.log ^ 2 * K ^ (I.card + 2)) * A := by
    change (((Cut.mul Log).mul G).mul E).amplitudeSum ≤ _
    rw [FiniteBilinearWeight.amplitudeSum_mul]
    exact mul_le_mul hBaseAmp hE E.amplitudeSum_nonneg (by positivity)
  have hGateValue (l : Fin k → ℕ) (hl : l ∈ L) (b : Fin k → ℕ) (hb : b ∈ R)
      (h : m l * m b ≤ N) :
      (∏ j ∈ I, gate j l b) = ∏ j ∈ I, (W x j (∏ i ∈ block j, l i * b i) : ℂ) := by
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [Finset.prod_mul_distrib]
    have hj : r j l * r j b ≤ N := (Nat.mul_le_mul (hSub j hl).2 (hSub j hb).2).trans h
    by_cases hM : Monotone (W x j)
    · simp only [gate, ite_eq_left hM, min_eq_right hj, r]
    · simp only [gate, ite_eq_right hM, ite_eq_left hj, r]
  have hSupport (l : Fin k → ℕ) (hl : l ∈ L) (b : Fin k → ℕ) (hb : b ∈ R) (hF : F l b ≠ 0) :
      2 * x.X ^ s.lower ≤ (m l : ℝ) ∧ (m l : ℝ) ≤ x.X ^ s.upper ∧ m l * m b ≤ N := by
    have h : m l * m b ≤ N := by
      by_contra h
      exact hF (by simp only [F, cut, ite_eq_right h, Complex.ofReal_zero, zero_mul])
    have hPos' (i : Fin k) : 0 < l i * b i := Nat.mul_pos
      ((oneSideAtomTuples_data hl).1 i) ((oneSideAtomTuples_data hb).1 i)
    have hProd : (∏ i, l i * b i) ≤ N := by rw [Finset.prod_mul_distrib]; exact h
    have hGateNZ : (∏ j ∈ I, (W x j (∏ i ∈ block j, l i * b i) : ℂ)) ≠ 0 := by
      rw [← hGateValue l hl b hb h]
      exact (mul_ne_zero_iff.mp (mul_ne_zero_iff.mp hF).1).2
    have hLeft : (∏ i ∈ S, l i * b i) = m l := by
      rw [Finset.prod_mul_distrib, Finset.prod_eq_one (fun i hi =>
        (oneSideAtomTuples_data hb).2.1 i (fun h => (mem_sdiff.mp h).2 hi)), mul_one]
      exact Finset.prod_subset (Finset.subset_univ S) (fun i _ hi => (oneSideAtomTuples_data hl).2.1 i hi)
    obtain ⟨hLower, hUpper⟩ := hWindow x hxY (fun i => l i * b i) hPos' hProd hGateNZ
    exact ⟨hLeft ▸ hLower, hLeft ▸ hUpper, h⟩
  obtain ⟨J, boxes, coefL, coefR, amp, hBoxes, hAmpSum, hValue⟩ := finiteBilinearWeight_box_expansion
    x s L R m m u v F Sep (fun _ hl => hPos hl) (fun _ hb => hPos hb)
    (fun m hm => (groupedAtomWeights_le N S (a x) (hA x) m).trans (hDiv x hxT m hm))
    (fun m hm => (groupedAtomWeights_le N (univ \ S) (a x) (hA x) m).trans (hDiv x hxT m hm)) hSupport
  refine ⟨J, boxes, coefL, coefR, amp, fun j hj =>
    ⟨(hBoxes j hj).1, (hBoxes j hj).2.1, Or.inr (hBoxes j hj).2.2⟩, ?_, ?_⟩
  · have hCount : ((Nat.log 2 N + 1 : ℕ) : ℝ) ≤ K := Nat.cast_le.mpr
      (Nat.succ_le_succ (Nat.log_mono_right (show N ≤ N + 2 by omega)))
    calc
      _ ≤ K ^ 2 * ((x.log ^ 2 * K ^ (I.card + 2)) * A) :=
        hAmpSum.trans (by gcongr; exact Sep.amplitudeSum_nonneg)
      _ = (x.log ^ 2 * K ^ d) * A := by dsimp only [d]; rw [pow_add, pow_add]; ring
      _ ≤ (x.X ^ (τ / 3) * (x.X ^ τ') ^ d) * x.X ^ (τ / 3) := by
        refine mul_le_mul (mul_le_mul (hLogτ x hxZτ) (pow_le_pow_left₀ hK (hBits x hxYτ) _)
          (pow_nonneg hK _) (Real.rpow_nonneg hX.le _)) (hExtraBound x.X hxU)
          (E.amplitudeSum_nonneg.trans hE) (by positivity)
      _ = x.X ^ τ := by
        rw [← Real.rpow_mul_natCast hX.le, ← Real.rpow_add hX, ← Real.rpow_add hX]
        congr 1
        dsimp only [τ']
        have hd : 0 < (d : ℝ) := by dsimp only [d]; positivity
        field_simp [hd.ne']
        ring
  · intro θ
    rw [← hValue θ]
    unfold sampledAtomWindowSum
    rw [sum_atomTuples_split _ S]
    refine Finset.sum_congr rfl fun l hl => Finset.sum_congr rfl fun b hb => ?_
    have hProd : (∏ i, l i * b i) = m l * m b := Finset.prod_mul_distrib
    by_cases h : m l * m b ≤ N
    · have h' : (∏ i, l i) * (∏ i, b i) ≤ x.H0 := h
      have hAtoms : (∏ i, a x i (l i * b i)) = u l * v b := by
        rw [mul_comm]
        change _ = (∏ i ∈ univ \ S, a x i (b i)) * (∏ i ∈ S, a x i (l i))
        rw [← Finset.prod_sdiff (Finset.subset_univ S) (f := fun i => a x i (l i * b i))]
        congr 1
        · exact Finset.prod_congr rfl fun i hi => by rw [(oneSideAtomTuples_data hl).2.1 i (mem_sdiff.mp hi).2, one_mul]
        · exact Finset.prod_congr rfl fun i hi => by
            rw [(oneSideAtomTuples_data hb).2.1 i (fun h => (mem_sdiff.mp h).2 hi), mul_one]
      simp only [hProd, ite_eq_left h, ite_eq_left h', hAtoms, F, cut, logTerm, min_eq_right h, hGateValue l hl b hb h]
      ring
    · have h' : ¬(∏ i, l i) * (∏ i, b i) ≤ x.H0 := h
      simp only [hProd, F, cut, ite_eq_right h, ite_eq_right h', Complex.ofReal_zero, mul_zero, zero_mul]

/-- The atom-window estimate with only monotone subproduct gates. -/
theorem hasDualHeightMeanSaving_sampledAtomWindows {k : ℕ} {ι : Type}
    (s : DualHeightParameters) (hBilinear : HasCubeRootBilinearEstimate s)
    (S : Finset (Fin k)) (I : Finset ι) (block : ι → Finset (Fin k))
    (a : Scale → Fin k → ℕ → ℂ) (W : Scale → ι → ℕ → ℝ)
    (hA : ∀ x i n, ‖a x i n‖ ≤ 1)
    (hMono : ∀ x i, i ∈ I → Monotone (W x i) ∨ Antitone (W x i))
    (hW : ∀ x i, i ∈ I → ∀ n, W x i n ∈ Set.Icc 0 1)
    (hWindow : ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ t : Fin k → ℕ,
      (∀ i, 0 < t i) → (∏ i, t i) ≤ x.H0 →
      (∏ j ∈ I, (W x j (∏ i ∈ block j, t i) : ℂ)) ≠ 0 →
        2 * x.X ^ s.lower ≤ ((∏ i ∈ S, t i : ℕ) : ℝ) ∧ ((∏ i ∈ S, t i : ℕ) : ℝ) ≤ x.X ^ s.upper) :
    HasDualHeightMeanSaving s (fun x θ => sampledAtomWindowSum x (a x)
      (fun t => ∏ j ∈ I, (W x j (∏ i ∈ block j, t i) : ℂ)) θ) := by
  simpa only [mul_one] using
    (hasDualHeightMeanSaving_sampledAtomWindows_of_separated s hBilinear S I block a W hA hMono hW
      (fun _ _ => 1) (A := 1) (fun _ => ⟨FiniteBilinearWeight.one _ _, by simp⟩) hWindow)

end LeanGoldbach
