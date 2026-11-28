/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootFiveRegions

/-! The harmonic mass of the smooth plateaus used for projected cofactor marks. -/

noncomputable section

open Set Finset MeasureTheory
open scoped ContDiff ENNReal

namespace LeanGoldbach

/-- Enlarge a compact projection in the positive orthant by an open set, with
arbitrarily small extra harmonic mass. The same bound holds for every unit
plateau supported in that open set. -/
theorem cubeRootProjection_harmonic_neighborhood {r : ℕ} {K : Set (Fin r → ℝ)} (hK : IsCompact K)
    {l ε : ℝ} (hl : 0 < l) (hLower : ∀ a ∈ K, ∀ i, l < a i) (hε : 0 < ε) :
    ∃ U : Set (Fin r → ℝ), IsOpen U ∧ K ⊆ U ∧ (∀ a ∈ U, ∀ i, l < a i) ∧
      ∀ w : (Fin r → ℝ) → ℝ, Measurable w → (∀ a, w a ∈ Set.Icc 0 1) → (∀ a, w a ≠ 0 → a ∈ U) →
        (∫ a, w a * ∏ i, (a i)⁻¹) ≤ (∫ a in K, ∏ i, (a i)⁻¹) + ε := by
  let H (a : Fin r → ℝ) := ∏ i, (a i)⁻¹
  let B := l⁻¹ ^ r
  have hB : 0 < B := pow_pos (inv_pos.mpr hl) _
  have hRatio := div_pos hε hB
  obtain ⟨V, hKV, hVo, hVf, hSmall⟩ := hK.measurableSet.exists_isOpen_sdiff_lt
    (hK.measure_lt_top (μ := volume)).ne (ENNReal.ofReal_pos.mpr hRatio).ne'
  let U := V ∩ {a : Fin r → ℝ | ∀ i, l < a i}
  have hU : IsOpen U := by
    refine hVo.inter ?_
    rw [Set.ofPred_forall]
    exact isOpen_iInter_of_finite fun i => isOpen_lt continuous_const (continuous_apply i)
  have hKU : K ⊆ U := fun a ha => ⟨hKV ha, hLower a ha⟩
  have hFinite : volume U < ⊤ := (measure_mono Set.inter_subset_left).trans_lt hVf
  have hH : Measurable H := Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).inv)
  have hBounds {a : Fin r → ℝ} (ha : a ∈ U) : 0 ≤ H a ∧ H a ≤ B := by
    have hPos (i : Fin r) : 0 < a i := hl.trans (ha.2 i)
    refine ⟨prod_nonneg (fun i _ => (inv_pos.mpr (hPos i)).le), ?_⟩
    calc
      H a ≤ ∏ _i : Fin r, l⁻¹ := prod_le_prod₀ (fun i _ => (inv_pos.mpr (hPos i)).le)
        (fun i _ => inv_anti₀ hl (ha.2 i).le)
      _ = B := by simp [B]
  have hInt : IntegrableOn H U :=
    IntegrableOn.of_bound hFinite hH.aestronglyMeasurable B
      ((ae_restrict_mem hU.measurableSet).mono fun _ ha => by simpa only [Real.norm_of_nonneg (hBounds ha).1] using (hBounds ha).2)
  have hFinDiff : volume (U \ K) < ⊤ := (measure_mono Set.sdiff_subset).trans_lt hFinite
  have hVol : volume.real (U \ K) < ε / B := by
    have h := (measure_mono (Set.sdiff_subset_sdiff_left (Set.inter_subset_left : U ⊆ V))).trans_lt hSmall
    simpa [measureReal_def, ENNReal.toReal_ofReal hRatio.le] using
      (ENNReal.toReal_lt_toReal hFinDiff.ne ENNReal.ofReal_ne_top).mpr h
  have hErr : (∫ a in U \ K, H a) ≤ ε := by
    have h := norm_setIntegral_le_of_norm_le_const (f := H) hFinDiff
      (fun a ha => by simpa only [Real.norm_of_nonneg (hBounds ha.1).1] using (hBounds ha.1).2)
    refine (le_abs_self _).trans (h.trans ?_)
    exact (mul_comm _ _).le.trans ((le_div_iff₀ hB).mp hVol.le)
  rw [setIntegral_sdiff hK.measurableSet hInt hKU] at hErr
  refine ⟨U, hU, hKU, fun _ ha => ha.2, ?_⟩
  intro w hw hRange hSupport
  have hWI : IntegrableOn (fun a => w a * H a) U :=
    IntegrableOn.of_bound hFinite (hw.mul hH).aestronglyMeasurable B
      ((ae_restrict_mem hU.measurableSet).mono fun a ha => by
        rw [Real.norm_of_nonneg (mul_nonneg (hRange a).1 (hBounds ha).1)]
        exact (mul_le_of_le_one_left (hBounds ha).1 (hRange a).2).trans (hBounds ha).2)
  have hW : (fun a => w a * H a) = U.indicator (fun a => w a * H a) := by
    funext a
    by_cases ha : a ∈ U
    · simp [ha]
    · have hw₀ : w a = 0 := by_contra fun hn => ha (hSupport a hn)
      simp [ha, hw₀]
  change (∫ a, w a * H a) ≤ (∫ a in K, H a) + ε
  calc
    _ = ∫ a in U, w a * H a := by
      change (∫ a, (fun b => w b * H b) a) = _
      conv_lhs => rw [hW]
      rw [integral_indicator hU.measurableSet]
    _ ≤ ∫ a in U, H a := setIntegral_mono_on hWI hInt hU.measurableSet
      (fun a ha => mul_le_of_le_one_left (hBounds ha).1 (hRange a).2)
    _ ≤ _ := by linarith only [hErr]

/-- One plateau simultaneously covers the selected central squarefree tuples
and costs at most the harmonic mass of their closed projection plus ε. -/
theorem eventually_cubeRootSubregionMark_harmonic {c : CubeRootCase} (p : CubeRootParameters c) {m : ℕ}
    {short : Finset (Finset (Fin m))} (hShort : short ∈ cubeRootBlockPatterns m)
    {K : Set (Fin m → ℝ)} (hK : IsCompact K) (hSub : K ⊆ cubeRootClosedRegion p short)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (hNonneg : ∀ k j θ, 0 ≤ window k j θ)
    (hWindow : ∀ k j θ, window k j θ ≤ cubeRootOrderedRegionWindow p short k j θ)
    {tol : ℝ} (hTol : 0 < tol)
    (hSelect : ∀ θ ∈ cubeRootClosedRegion p short, ∀ (ρ : Equiv.Perm (Fin m)) (j : Fin m → ℕ) (s : ℝ),
      |s - 1| ≤ tol → 0 < window m j ((s • θ) ∘ ρ) → θ ∈ K)
    (I : Finset (Fin m)) (hI : I.Nonempty) (hProper : I ≠ Finset.univ)
    (hLong : ∀ θ ∈ K, p.upper ≤ roughBlockScale θ (Finset.univ \ I))
    {V : Set (Fin I.card → ℝ)} (hV : IsOpen V) (hInside : cubeRootMarkProjection I '' K ⊆ V)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ w : (Fin I.card → ℝ) → ℝ, ContDiff ℝ ∞ w ∧ (∀ a, w a ∈ Set.Icc 0 1) ∧
      (∀ a, w a ≠ 0 → a ∈ V ∧ (∑ i, a i) < 1 - p.lower) ∧
      (∫ a, w a * ∏ i, (a i)⁻¹) ≤ (∫ a in cubeRootMarkProjection I '' K, ∏ i, (a i)⁻¹) + ε ∧
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
        (n : ℝ) ≤ 2 * x.X → Squarefree n → ∀ part : RoughLogPart,
        cubeRootWindowCoefficient x p part window n ≤ cubeRootMarkedCoefficient x p p.compensationRoughExponent
          (cubeRootProjectedMarkWeight (fun a => part.multiplier (cubeRootPatternMultiplier short : ℝ) * w a)) n := by
  have hProj : Continuous (cubeRootMarkProjection I) :=
    continuous_pi fun j => continuous_apply (I.orderEmbOfFin rfl j)
  have hw : 0 < p.width := by linarith only [p.width_bounds.1]
  obtain ⟨U, hU, hKU, _, hCost⟩ := cubeRootProjection_harmonic_neighborhood (hK.image hProj)
    (half_pos hw) (fun _ ⟨θ, hθ, he⟩ i => he ▸
      ((half_lt_self hw).trans_le ((hSub hθ).1 (I.orderEmbOfFin rfl i)).1)) hε
  obtain ⟨w, hSmooth, hRange, hSupport, hCover⟩ := eventually_cubeRootOrderedSubregionCompensation_covers p
    hShort hK hSub window hNonneg hWindow hTol hSelect I hI hProper hLong (V ∩ U) (hV.inter hU)
    (fun θ hθ => ⟨hInside ⟨θ, hθ, rfl⟩, hKU ⟨θ, hθ, rfl⟩⟩)
  exact ⟨w, hSmooth, hRange, (fun a ha => ⟨(hSupport a ha).1.1, (hSupport a ha).2⟩),
    hCost w hSmooth.continuous.measurable hRange (fun a ha => (hSupport a ha).1.2), hCover⟩

end LeanGoldbach
