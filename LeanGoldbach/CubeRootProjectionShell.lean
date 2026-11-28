/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootProjectionFiber

/-! A harmonic estimate for the part of an ordered simplex between two sum levels. -/

noncomputable section

open Finset MeasureTheory
open scoped Pointwise ENNReal

namespace LeanGoldbach
/-- Nonnegative ordered coordinates with total sum at most s. -/
private def orderedSumSet (m : ℕ) (s : ℝ) : Set (Fin (m+1) → ℝ) :=
  {a | 0 ≤ a 0 ∧ Monotone a ∧ (∑ i, a i) ≤ s}
/-- The ordered sublevel set for the total coordinate sum is measurable. -/
private theorem measurableSet_orderedSumSet (m : ℕ) (s : ℝ) : MeasurableSet (orderedSumSet m s) :=
  ((isClosed_le continuous_const (continuous_apply 0)).inter
    (isClosed_monotone.inter (isClosed_le (continuous_finsetSum _ (fun i _ => continuous_apply i))
      continuous_const))).measurableSet
/-- Bounds the volume of an ordered sum sublevel by a power divided by the squared factorial. -/
private theorem volume_orderedSumSet_le (m : ℕ) {s : ℝ} (hs : 0 ≤ s) :
    volume (orderedSumSet m s) ≤ ENNReal.ofReal (s^(m+1) / (((m+1).factorial : ℝ)^2)) := by
  have hSet : orderedSumSet m s = cubeRootPrefixSimplex (m+1) m s := by
    ext a
    simp [orderedSumSet, cubeRootPrefixSimplex, Nat.cast_add]
  rw [hSet]
  simpa only [Nat.sub_self, Nat.factorial_zero, Nat.cast_one, mul_one, pow_two] using
    volume_cubeRootPrefixSimplex_le (m+1) m le_rfl hs
/-- The set at a single value of the sum of the coordinates has volume zero. -/
private theorem volume_sum_level (m : ℕ) (s : ℝ) :
    volume {a : Fin (m+1) → ℝ | (∑ i, a i) = s} = 0 := by
  let S := {a : Fin (m+1) → ℝ | (∑ i, a i) = s}
  let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (m+1) => ℝ) 0
  have hS : MeasurableSet S :=
    (isClosed_eq (continuous_finsetSum _ (fun i _ => continuous_apply i)) continuous_const).measurableSet
  have hPres : MeasurePreserving e.symm ((volume : Measure ℝ).prod (volume : Measure (Fin m → ℝ))) volume :=
    (volume_preserving_piFinSuccAbove _ _).symm
  have hSection (b : Fin m → ℝ) : (fun t => (t,b)) ⁻¹' (e.symm ⁻¹' S) = {s - ∑ j, b j} := by
    ext t
    change (∑ j, e.symm (t,b) j) = s ↔ t ∈ ({s - ∑ j, b j} : Set ℝ)
    have he : e.symm (t,b) = Fin.cons t b := by
      simp [e, MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv]
    simp only [he, Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ, Set.mem_singleton_iff]
    constructor <;> intro h <;> linarith only [h]
  change volume S = 0
  rw [← hPres.measure_preimage hS.nullMeasurableSet, Measure.prod_apply_symm (e.symm.measurable hS)]
  simp only [hSection, measure_singleton, lintegral_zero]
/-- Bounds the volume between two ordered-sum levels by a difference of powers over a squared factorial. -/
private theorem volume_orderedShell_le (m : ℕ) {s u : ℝ} (hs : 0 ≤ s) (hu : 0 < u) (hsu : s ≤ u) :
    volume.real (orderedSumSet m u \ orderedSumSet m s) ≤
      (u^(m+1) - s^(m+1)) / (((m+1).factorial : ℝ)^2) := by
  let A := orderedSumSet m u
  let B := orderedSumSet m s
  have hA := volume_orderedSumSet_le m hu.le
  have hAfinite : volume A ≠ ⊤ := ne_top_of_le_ne_top ENNReal.ofReal_ne_top hA
  have hAr : volume.real A ≤ u^(m+1)/(((m+1).factorial : ℝ)^2) := by
    simpa only [measureReal_def, ENNReal.toReal_ofReal (by positivity : 0 ≤ u^(m+1)/(((m+1).factorial : ℝ)^2))] using
      ENNReal.toReal_mono ENNReal.ofReal_ne_top hA
  have hSub : B ⊆ A := fun _ h => ⟨h.1,h.2.1,h.2.2.trans hsu⟩
  rw [measureReal_sdiff hSub (measurableSet_orderedSumSet m s) hAfinite]
  by_cases hZero : s = 0
  · rw [hZero, zero_pow (Nat.succ_ne_zero m), sub_zero]
    exact (sub_le_self _ (measureReal_nonneg (μ := volume) (s := B))).trans hAr
  have hsp := lt_of_le_of_ne hs (Ne.symm hZero)
  let q := s/u
  have hq₀ : 0 < q := div_pos hsp hu
  have hScale (a : Fin (m+1) → ℝ) {c v : ℝ} (hc : 0 < c) (ha : a ∈ orderedSumSet m v) :
      c • a ∈ orderedSumSet m (c*v) := by
    refine ⟨mul_nonneg hc.le ha.1, fun i j hij => mul_le_mul_of_nonneg_left (ha.2.1 hij) hc.le, ?_⟩
    simp only [Pi.smul_apply, smul_eq_mul, ← mul_sum]
    exact mul_le_mul_of_nonneg_left ha.2.2 hc.le
  have hAB : B = q • A := by
    ext a
    constructor
    · intro ha
      have he : q⁻¹*s = u := by dsimp [q]; field_simp
      refine ⟨q⁻¹ • a, ?_, ?_⟩
      · simpa only [A, ← he] using hScale a (inv_pos.mpr hq₀) (show a ∈ orderedSumSet m s from ha)
      · change q • (q⁻¹ • a) = a
        rw [smul_smul, mul_inv_cancel₀ hq₀.ne', one_smul]
    · rintro ⟨b,hb,rfl⟩
      have he : q*u = s := div_mul_cancel₀ s hu.ne'
      simpa only [B, he] using hScale b hq₀ (show b ∈ orderedSumSet m u from hb)
  have hBr : volume.real B = q^(m+1) * volume.real A := by
    rw [measureReal_def, hAB, Measure.addHaar_smul, Module.finrank_fin_fun, abs_of_nonneg (by positivity),
      ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity), measureReal_def]
  have hCoef : 0 ≤ 1-q^(m+1) := sub_nonneg.mpr
    (pow_le_one₀ hq₀.le ((div_le_one hu).mpr hsu))
  rw [hBr]
  calc
    _ = (1-q^(m+1))*volume.real A := by ring
    _ ≤ (1-q^(m+1))*(u^(m+1)/(((m+1).factorial : ℝ)^2)) := mul_le_mul_of_nonneg_left hAr hCoef
    _ = _ := by
      dsimp [q]
      rw [div_pow]
      field_simp

/-- Bound the harmonic mass on a compact subset of the ordered shell using the difference of the
endpoint powers, the squared factorial and the certified lower bound on the coordinate product. -/
theorem cubeRootHarmonicIntegral_le_orderedShell {m : ℕ} {P : Set (Fin (m+1) → ℝ)}
    (hP : IsCompact P) {l s u D : ℝ} (hl : 0 < l) (hs : 0 ≤ s) (hu : 0 < u) (hsu : s ≤ u) (hD : 0 < D)
    (hGeom : ∀ a ∈ P, Monotone a ∧ l ≤ a 0 ∧
      (∑ i, a i) - (m+1 : ℕ) * l ∈ Set.Icc s u ∧ D ≤ ∏ i, a i) :
    (∫ a in P, ∏ i, (a i)⁻¹) ≤ ((u^(m+1) - s^(m+1)) / (((m+1).factorial : ℝ)^2))/D := by
  let T (a : Fin (m+1) → ℝ) (i : Fin (m+1)) := a i - l
  let Q := T '' P
  let N := {a : Fin (m+1) → ℝ | (∑ i, a i) = s}
  let E := orderedSumSet m u \ orderedSumSet m s
  have hT : T = fun a => a + (fun _ => -l) := by
    funext a i
    simp [T, sub_eq_add_neg]
  have hQ : IsCompact Q := hP.image (continuous_pi (fun i => (continuous_apply i).sub continuous_const))
  have hTv : MeasurePreserving T volume volume := by
    rw [hT]
    exact measurePreserving_add_right _ _
  have hQv : volume Q = volume P := by
    have hInjective : Function.Injective T := by
      rw [hT]
      exact add_left_injective _
    have h := hTv.measure_preimage hQ.measurableSet.nullMeasurableSet
    change volume (T ⁻¹' (T '' P)) = volume Q at h
    rw [Set.preimage_image_eq _ hInjective] at h
    exact h.symm
  have hSub : Q \ N ⊆ E := by
    rintro b ⟨⟨a,ha,rfl⟩,hNot⟩
    obtain ⟨hm,hLo,hSum,_⟩ := hGeom a ha
    have he : ∑ i, T a i = (∑ i, a i) - (m+1 : ℕ)*l := by simp [T, sum_sub_distrib, nsmul_eq_mul]
    rw [← he] at hSum
    exact ⟨⟨sub_nonneg.mpr hLo, fun i j hij => sub_le_sub_right (hm hij) _, hSum.2⟩,
      fun hb => hNot (le_antisymm hb.2.2 hSum.1)⟩
  have hE : volume E ≠ ⊤ := measure_ne_top_of_subset Set.sdiff_subset
    (ne_top_of_le_ne_top ENNReal.ofReal_ne_top (volume_orderedSumSet_le m hu.le))
  have hVol : volume.real P ≤ (u^(m+1)-s^(m+1))/(((m+1).factorial : ℝ)^2) := by
    rw [measureReal_def]
    rw [← hQv, ← measure_sdiff_null (s := Q) (volume_sum_level m s)]
    exact (ENNReal.toReal_mono hE (measure_mono hSub)).trans (volume_orderedShell_le m hs hu hsu)
  have hPos (a : Fin (m+1) → ℝ) (ha : a ∈ P) (i : Fin (m+1)) : 0 < a i :=
    hl.trans_le ((hGeom a ha).2.1.trans ((hGeom a ha).1 (Fin.zero_le i)))
  have hInt : IntegrableOn (fun a : Fin (m+1) → ℝ => ∏ i, (a i)⁻¹) P volume :=
    (continuousOn_finsetProd _ (fun i _ => (continuous_apply i).continuousOn.inv₀
    (fun a ha => (hPos a ha i).ne'))).integrableOn_compact (μ := volume) hP
  calc
    _ ≤ ∫ _ in P, D⁻¹ := setIntegral_mono_on hInt (integrableOn_const hP.measure_lt_top.ne) hP.measurableSet
      (fun a ha => by rw [Finset.prod_inv_distrib]; exact inv_anti₀ hD (hGeom a ha).2.2.2)
    _ = volume.real P * D⁻¹ := by rw [setIntegral_const, smul_eq_mul]
    _ ≤ _ := by rw [div_eq_mul_inv]; exact mul_le_mul_of_nonneg_right hVol (inv_nonneg.mpr hD.le)

end LeanGoldbach
