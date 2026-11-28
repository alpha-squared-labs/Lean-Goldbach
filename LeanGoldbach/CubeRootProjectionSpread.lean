/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootOrderedBox
import LeanGoldbach.CubeRootMarkRegions

/-! Harmonic projection bounds from the spread of marked exponents. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- The first coordinate lies in `[l,u]` and the others form an ordered
box of width `δ` above it. -/
def cubeRootOrderedSpread (m : ℕ) (l u δ : ℝ) : Set (Fin (m+1) → ℝ) :=
  {a | a 0 ∈ Set.Icc l u ∧ (fun i : Fin m => a i.succ) ∈ cubeRootOrderedBox m (a 0) (a 0 + δ)}
/-- The ordered coordinate box with bounded spread is compact. -/
private theorem isCompact_cubeRootOrderedSpread (m : ℕ) (l u δ : ℝ) (hδ : 0 ≤ δ) :
    IsCompact (cubeRootOrderedSpread m l u δ) := by
  have hStart : IsClosed {a : Fin (m+1) → ℝ | a 0 ∈ Set.Icc l u} :=
    isClosed_Icc.preimage (continuous_apply 0)
  have hOrder : IsClosed {a : Fin (m+1) → ℝ | Monotone (fun i : Fin m => a i.succ)} :=
    isClosed_monotone.preimage (continuous_pi (fun i => continuous_apply i.succ))
  have hLo : IsClosed {a : Fin (m+1) → ℝ | ∀ i : Fin m, a 0 ≤ a i.succ} := by
    rw [Set.ofPred_forall]
    exact isClosed_iInter fun i => isClosed_le (continuous_apply 0) (continuous_apply i.succ)
  have hHi : IsClosed {a : Fin (m+1) → ℝ | ∀ i : Fin m, a i.succ ≤ a 0 + δ} := by
    rw [Set.ofPred_forall]
    exact isClosed_iInter fun i => isClosed_le (continuous_apply i.succ) ((continuous_apply 0).add continuous_const)
  have hClosed : IsClosed (cubeRootOrderedSpread m l u δ) :=
    hStart.inter (hOrder.inter (hLo.inter hHi))
  refine (isCompact_Icc (a := fun _ : Fin (m+1) => l) (b := fun _ => u + δ)).of_isClosed_subset hClosed ?_
  intro a ha
  exact ⟨Fin.cases ha.1.1 (fun i => ha.1.1.trans (ha.2.2.1 i)),
    Fin.cases (ha.1.2.trans (le_add_of_nonneg_right hδ))
      (fun i => (ha.2.2.2 i).trans (by linarith only [ha.1.2]))⟩

/-- The harmonic mass of an ordered block with bounded spread. Fixing the
initial coordinate gives the `1/m!` from the ordered tail. -/
theorem cubeRootOrderedSpread_harmonic_le (m : ℕ) {l u δ : ℝ}
    (hl : 0 < l) (hlu : l ≤ u) (hδ : 0 ≤ δ) :
    (∫ a in cubeRootOrderedSpread m l u δ, ∏ i, (a i)⁻¹) ≤
      (u-l) * (l⁻¹ * ((δ/l)^m / (m.factorial : ℝ))) := by
  let K := cubeRootOrderedSpread m l u δ
  let H (a : Fin (m+1) → ℝ) := ∏ i, (a i)⁻¹
  let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (m+1) => ℝ) 0
  let G (z : ℝ × (Fin m → ℝ)) := K.indicator H (e.symm z)
  have hK := isCompact_cubeRootOrderedSpread m l u δ hδ
  have hPositive (a : Fin (m+1) → ℝ) (ha : a ∈ K) (i : Fin (m+1)) : 0 < a i :=
    Fin.cases (hl.trans_le ha.1.1) (fun j => (hl.trans_le ha.1.1).trans_le (ha.2.2.1 j)) i
  have hH : IntegrableOn H K := by
    have hCont : ContinuousOn H K := continuousOn_finsetProd _ (fun i _ =>
      (continuous_apply i).continuousOn.inv₀ (fun a ha => (hPositive a ha i).ne'))
    exact hCont.integrableOn_compact hK
  have hPres : MeasurePreserving e.symm ((volume : Measure ℝ).prod (volume : Measure (Fin m → ℝ))) volume :=
    (volume_preserving_piFinSuccAbove _ _).symm
  have hG : Integrable G ((volume : Measure ℝ).prod (volume : Measure (Fin m → ℝ))) :=
    (hPres.integrable_comp_emb e.symm.measurableEmbedding).mpr
      ((integrable_indicator_iff hK.measurableSet).mpr hH)
  have hCons (t : ℝ) (y : Fin m → ℝ) : e.symm (t, y) = Fin.cons t y := by
    simp [e, MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv]
  have hSlice (t : ℝ) (y : Fin m → ℝ) :
      e.symm (t, y) ∈ K ↔ t ∈ Set.Icc l u ∧ y ∈ cubeRootOrderedBox m t (t + δ) := by
    rw [hCons]
    simp only [K, cubeRootOrderedSpread, Set.mem_ofPred_eq, Fin.cons_zero, Fin.cons_succ]
  let C := l⁻¹ * ((δ/l)^m / (m.factorial : ℝ))
  have hLimit (t : ℝ) :
      (∫ y : Fin m → ℝ, G (t, y)) ≤ (Set.Icc l u).indicator (fun _ => C) t := by
    by_cases ht : t ∈ Set.Icc l u
    · rw [Set.indicator_of_mem ht]
      have hSliceWeight (y : Fin m → ℝ) :
          G (t, y) = (cubeRootOrderedBox m t (t+δ)).indicator (fun y => t⁻¹ * ∏ i, (y i)⁻¹) y := by
        unfold G
        by_cases hy : y ∈ cubeRootOrderedBox m t (t+δ)
        · rw [Set.indicator_of_mem ((hSlice t y).mpr ⟨ht, hy⟩), Set.indicator_of_mem hy, hCons]
          simp only [H, Fin.prod_univ_succ, Fin.cons_zero, Fin.cons_succ]
        · rw [Set.indicator_of_notMem (fun h => hy ((hSlice t y).mp h).2), Set.indicator_of_notMem hy]
      have ht₀ := hl.trans_le ht.1
      have hTop : t ≤ t + δ := le_add_of_nonneg_right hδ
      have hLog : Real.log (t+δ) - Real.log t ≤ δ/l := calc
        _ = Real.log ((t+δ)/t) := (Real.log_div (ht₀.trans_le hTop).ne' ht₀.ne').symm
        _ ≤ (t+δ)/t - 1 := Real.log_le_sub_one_of_pos (div_pos (ht₀.trans_le hTop) ht₀)
        _ = δ/t := by rw [add_div, div_self ht₀.ne']; ring
        _ ≤ _ := div_le_div_of_nonneg_left hδ hl ht.1
      simp_rw [hSliceWeight]
      rw [integral_indicator (isCompact_cubeRootOrderedBox _ _ _).measurableSet, integral_const_mul,
        integral_cubeRootOrderedBox_harmonic m ht₀ hTop]
      apply mul_le_mul (inv_anti₀ hl ht.1)
        (div_le_div_of_nonneg_right (pow_le_pow_left₀ (sub_nonneg.mpr (Real.log_le_log ht₀ hTop)) hLog m)
          (Nat.cast_nonneg _)) _ (inv_nonneg.mpr hl.le)
      exact div_nonneg (pow_nonneg (sub_nonneg.mpr (Real.log_le_log ht₀ hTop)) _) (Nat.cast_nonneg _)
    · rw [Set.indicator_of_notMem ht]
      have hZero (y : Fin m → ℝ) : G (t, y) = 0 :=
        Set.indicator_of_notMem (fun h => ht ((hSlice t y).mp h).1) _
      simp_rw [hZero, integral_zero, le_refl]
  have hC : Integrable ((Set.Icc l u).indicator (fun _ => C)) :=
    (integrable_indicator_iff measurableSet_Icc).mpr (integrableOn_const measure_Icc_lt_top.ne)
  change (∫ a in K, H a) ≤ _
  rw [← integral_indicator hK.measurableSet, ← hPres.integral_comp e.symm.measurableEmbedding (K.indicator H),
    integral_prod (fun z => G z) hG]
  refine (integral_mono hG.integral_prod_left hC hLimit).trans_eq ?_
  rw [integral_indicator measurableSet_Icc, setIntegral_const, smul_eq_mul, Real.volume_real_Icc_of_le hlu]
/-- Bounds the harmonic mass of a projection by its endpoint interval and the allowed coordinate spread. -/
theorem cubeRootProjection_harmonic_le_of_spread {k : ℕ} (hk : 0 < k)
    {P : Set (Fin k → ℝ)} {l u δ : ℝ} (hl : 0 < l) (hlu : l ≤ u) (hδ : 0 ≤ δ)
    (hRange : ∀ a ∈ P, ∀ i, a i ∈ Set.Icc l u)
    (hOrder : ∀ a ∈ P, Monotone a) (hSpread : ∀ a ∈ P, ∀ i j, a j - a i ≤ δ) :
    (∫ a in P, ∏ i, (a i)⁻¹) ≤ (u-l) * (l⁻¹ * ((δ/l)^(k-1) / ((k-1).factorial : ℝ))) := by
  cases k with
  | zero => omega
  | succ m =>
    let E := cubeRootOrderedSpread m l u δ
    have hComp : IsCompact E := isCompact_cubeRootOrderedSpread m l u δ hδ
    have hSub : P ⊆ E := by
      intro a ha
      refine ⟨hRange a ha 0, fun i j hij => hOrder a ha (Fin.succ_le_succ_iff.mpr hij),
        fun i => hOrder a ha (Fin.zero_le _), fun i => ?_⟩
      have h := hSpread a ha 0 i.succ
      linarith only [h]
    have hPositive (a : Fin (m+1) → ℝ) (ha : a ∈ E) (i : Fin (m+1)) : 0 < a i :=
      Fin.cases (hl.trans_le ha.1.1) (fun j => (hl.trans_le ha.1.1).trans_le (ha.2.2.1 j)) i
    have hH : ContinuousOn (fun a : Fin (m+1) → ℝ => ∏ i, (a i)⁻¹) E :=
      continuousOn_finsetProd _ (fun i _ =>
        (continuous_apply i).continuousOn.inv₀ (fun a ha => (hPositive a ha i).ne'))
    have hNonneg : 0 ≤ᵐ[volume.restrict E] fun a => ∏ i, (a i)⁻¹ :=
      (ae_restrict_mem hComp.measurableSet).mono (fun a ha =>
        prod_nonneg (fun i _ => inv_nonneg.mpr (hPositive a ha i).le))
    exact (setIntegral_mono_set (hH.integrableOn_compact hComp) hNonneg hSub.eventuallySubset).trans
      (cubeRootOrderedSpread_harmonic_le m hl hlu hδ)

/-- A cap on the largest `r` coordinates bounds the sum over the entire ordered block. -/
theorem cubeRoot_orderedSum_le_of_suffix {v : ℕ → ℝ} {g r : ℕ} (hr : 0 < r) (hrg : r ≤ g)
    (hOrder : ∀ i j, j < g → i ≤ j → v i ≤ v j) {A : ℝ}
    (hCap : ∑ i ∈ Ico (g-r) g, v i ≤ A) :
    (∑ i ∈ range g, v i) ≤ (g : ℝ) * A / r := by
  have hCard : (Ico (g-r) g).card = r := by rw [Nat.card_Ico]; omega
  have hPair : (r : ℝ) * (∑ i ∈ range (g-r), v i) ≤ ((g-r : ℕ) : ℝ) * ∑ j ∈ Ico (g-r) g, v j := calc
    _ = ∑ i ∈ range (g-r), ∑ _ ∈ Ico (g-r) g, v i := by
      simp only [sum_const, hCard, nsmul_eq_mul, mul_sum]
    _ ≤ ∑ _ ∈ range (g-r), ∑ j ∈ Ico (g-r) g, v j := by
      refine sum_le_sum (fun i hi => sum_le_sum (fun j hj => ?_))
      exact hOrder i j (mem_Ico.mp hj).2 ((mem_range.mp hi).le.trans (mem_Ico.mp hj).1)
    _ = _ := by simp [nsmul_eq_mul]
  have hTotal : (r : ℝ) * (∑ i ∈ range g, v i) ≤ (g : ℝ) * ∑ j ∈ Ico (g-r) g, v j := calc
    _ = (r : ℝ) * (∑ i ∈ range (g-r), v i) + (r : ℝ) * ∑ j ∈ Ico (g-r) g, v j := by
      rw [← mul_add, sum_range_add_sum_Ico _ (Nat.sub_le _ _)]
    _ ≤ ((g-r : ℕ) : ℝ) * (∑ j ∈ Ico (g-r) g, v j) + (r : ℝ) * ∑ j ∈ Ico (g-r) g, v j :=
      add_le_add hPair le_rfl
    _ = _ := by rw [← add_mul, Nat.cast_sub hrg, sub_add_cancel]
  apply (le_div_iff₀ (Nat.cast_pos.mpr hr)).mpr
  rw [mul_comm _ (r : ℝ)]
  exact hTotal.trans (mul_le_mul_of_nonneg_left hCap (Nat.cast_nonneg _))

/-- The difference between the prefix mean and the full mean controls the
spread of central labels when each endpoint has enough labels beyond it. -/
theorem cubeRoot_orderedSpread_le_of_prefix {v : ℕ → ℝ} {g q b e : ℕ}
    (hbq : b < q) (hqe : q ≤ e) (heg : e < g)
    (hLeft : g ≤ (b+1)*(g-q)) (hRight : g ≤ q*(g-e))
    (hOrder : ∀ i j, j < g → i ≤ j → v i ≤ v j) :
    v e - v b ≤ (q : ℝ) / g * (∑ i ∈ range g, v i) - ∑ i ∈ range q, v i := by
  let c := v (q-1)
  let A := ∑ i ∈ range q, (c - v i)
  let B := ∑ i ∈ Ico q g, (v i - c)
  have hqg : q ≤ g := hqe.trans heg.le
  have hc₁ : 0 ≤ c - v b := sub_nonneg.mpr (hOrder b (q-1) (by omega) (by omega))
  have hc₂ : 0 ≤ v e - c := sub_nonneg.mpr (hOrder (q-1) e heg (by omega))
  have hA : ((b+1 : ℕ) : ℝ) * (c - v b) ≤ A := calc
    _ = ∑ _ ∈ range (b+1), (c - v b) := by simp only [sum_const, card_range, nsmul_eq_mul]
    _ ≤ ∑ i ∈ range (b+1), (c - v i) := sum_le_sum (fun i hi =>
      sub_le_sub_left (hOrder i b (by omega) (by have := mem_range.mp hi; omega)) _)
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (range_subset_range.mpr (by omega)) (fun i hi _ =>
      sub_nonneg.mpr (hOrder i (q-1) (by omega) (by have := mem_range.mp hi; omega)))
  have hB : ((g-e : ℕ) : ℝ) * (v e - c) ≤ B := calc
    _ = ∑ _ ∈ Ico e g, (v e - c) := by simp only [sum_const, Nat.card_Ico, nsmul_eq_mul]
    _ ≤ ∑ i ∈ Ico e g, (v i - c) := sum_le_sum (fun i hi =>
      sub_le_sub_right (hOrder e i (mem_Ico.mp hi).2 (mem_Ico.mp hi).1) _)
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (Ico_subset_Ico_left hqe) (fun i hi _ =>
      sub_nonneg.mpr (hOrder (q-1) i (mem_Ico.mp hi).2 (by have := (mem_Ico.mp hi).1; omega)))
  have hL : (g : ℝ) * (c - v b) ≤ ((g-q : ℕ) : ℝ) * A := calc
    _ ≤ (((b+1 : ℕ) : ℝ) * ((g-q : ℕ) : ℝ)) * (c - v b) :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast hLeft) hc₁
    _ = ((g-q : ℕ) : ℝ) * (((b+1 : ℕ) : ℝ) * (c - v b)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hA (Nat.cast_nonneg _)
  have hR : (g : ℝ) * (v e - c) ≤ (q : ℝ) * B := calc
    _ ≤ ((q : ℝ) * ((g-e : ℕ) : ℝ)) * (v e - c) :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast hRight) hc₂
    _ = (q : ℝ) * (((g-e : ℕ) : ℝ) * (v e - c)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hB (Nat.cast_nonneg _)
  have hIdentity : ((g-q : ℕ) : ℝ) * A + (q : ℝ) * B =
      (q : ℝ) * (∑ i ∈ range g, v i) - (g : ℝ) * ∑ i ∈ range q, v i := by
    dsimp only [A, B]
    rw [← sum_range_add_sum_Ico v hqg]
    simp only [sum_sub_distrib, sum_const, card_range, Nat.card_Ico, nsmul_eq_mul, Nat.cast_sub hqg]
    ring
  have hg : 0 < (g : ℝ) := Nat.cast_pos.mpr (by omega)
  have hGain : (g : ℝ) * (v e - v b) ≤
      (q : ℝ) * (∑ i ∈ range g, v i) - (g : ℝ) * ∑ i ∈ range q, v i := by
    linarith only [hL, hR, hIdentity]
  calc
    _ ≤ ((q : ℝ) * (∑ i ∈ range g, v i) - (g : ℝ) * ∑ i ∈ range q, v i) / g :=
      (le_div_iff₀ hg).mpr (by simpa only [mul_comm (v e - v b)] using hGain)
    _ = _ := by field_simp [hg.ne']

end LeanGoldbach
