/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootQuarticDensity

/-! Ordered boxes used in direct and projected harmonic density estimates. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- An ordered block of exponent coordinates with common lower and upper cuts. -/
def cubeRootOrderedBox (n : ℕ) (l u : ℝ) : Set (Fin n → ℝ) :=
  {θ | Monotone θ} ∩ Set.Icc (fun _ => l) (fun _ => u)
/-- The box of ordered coordinates between two fixed endpoints is compact. -/
theorem isCompact_cubeRootOrderedBox (n : ℕ) (l u : ℝ) : IsCompact (cubeRootOrderedBox n l u) :=
  isCompact_Icc.inter_left isClosed_monotone
/-- Peeling off the first coordinate gives an ordered box with that coordinate as its new lower endpoint. -/
private theorem cubeRootOrderedBox_cons {n : ℕ} (l u t : ℝ) (y : Fin n → ℝ) :
    Fin.cons t y ∈ cubeRootOrderedBox (n+1) l u ↔ t ∈ Set.Icc l u ∧ y ∈ cubeRootOrderedBox n t u := by
  constructor
  · rintro ⟨hOrder, hLow, hHigh⟩
    refine ⟨⟨hLow 0, hHigh 0⟩, fun i j hij => ?_, fun i => ?_, fun i => hHigh i.succ⟩
    · exact hOrder (Fin.succ_le_succ_iff.mpr hij)
    · exact hOrder (Fin.zero_le i.succ)
  · rintro ⟨⟨hlt, htu⟩, hOrder, hLow, hHigh⟩
    refine ⟨?_, fun i => Fin.cases hlt (fun j => hlt.trans (hLow j)) i,
      fun i => Fin.cases htu (fun j => hHigh j) i⟩
    intro i j hij
    cases i using Fin.cases with
    | zero =>
      cases j using Fin.cases with
      | zero => exact le_rfl
      | succ b => exact hLow b
    | succ a =>
      cases j using Fin.cases with
      | zero => exact False.elim ((Fin.succ_pos a).not_ge hij)
      | succ b => exact hOrder (Fin.succ_le_succ_iff.mp hij)
/-- The reciprocal-coordinate product is integrable on an ordered box with positive lower endpoint. -/
theorem integrableOn_orderedBox_harmonic (n : ℕ) {l u : ℝ} (hl : 0 < l) :
    IntegrableOn (fun y : Fin n → ℝ => ∏ i, (y i)⁻¹) (cubeRootOrderedBox n l u) :=
  (continuousOn_finsetProd _ (fun i _ => (continuous_apply i).continuousOn.inv₀
    (fun _ hy => (hl.trans_le (hy.2.1 i)).ne'))).integrableOn_compact (isCompact_cubeRootOrderedBox _ _ _)
/-- Integrating a normalized power of the logarithmic interval length gives the next factorial-normalized power. -/
private theorem integral_logDiff_pow (n : ℕ) {l u : ℝ} (hl : 0 < l) (hlu : l ≤ u) :
    (∫ x in l..u, x⁻¹ * ((Real.log u - Real.log x)^n / (n.factorial : ℝ))) =
      (Real.log u - Real.log l) ^ (n+1) / ((n+1).factorial : ℝ) := by
  let F (x : ℝ) := -((Real.log u - Real.log x) ^ (n+1) / ((n+1).factorial : ℝ))
  have hDeriv {x : ℝ} (hx : 0 < x) : HasDerivAt F
      (x⁻¹ * ((Real.log u - Real.log x)^n / (n.factorial : ℝ))) x := by
    have h := (((((Real.hasDerivAt_log hx.ne').const_sub (Real.log u)).pow (n+1)).div_const
      ((n+1).factorial : ℝ)).neg)
    convert h using 1
    simp only [Nat.add_sub_cancel, Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ]
    field_simp
  have hPos (x : ℝ) (hx : x ∈ Set.uIcc l u) : 0 < x := hl.trans_le ((Set.uIcc_of_le hlu ▸ hx).1)
  have hInt : IntervalIntegrable (fun x : ℝ => x⁻¹ * ((Real.log u - Real.log x)^n / (n.factorial : ℝ))) volume l u :=
    ((continuousOn_id.inv₀ (fun x hx => (hPos x hx).ne')).mul
      (((continuousOn_const.sub (Real.continuousOn_log.mono (fun x hx => (hPos x hx).ne'))).pow _).div_const _)).intervalIntegrable
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx => hDeriv (hPos x hx)) hInt
  simpa [F] using h

/-- The factor 1/n! in the certificate's logarithmic box bound, valid also
for the empty family of coordinates or a zero-width box. -/
theorem integral_cubeRootOrderedBox_harmonic (n : ℕ) {l u : ℝ} (hl : 0 < l) (hlu : l ≤ u) :
    (∫ y in cubeRootOrderedBox n l u, ∏ i, (y i)⁻¹) =
      (Real.log u - Real.log l)^n / (n.factorial : ℝ) := by
  induction n generalizing l with
  | zero =>
    have hSet : cubeRootOrderedBox 0 l u = Set.univ := by
      ext y
      simp [cubeRootOrderedBox, Monotone]
    rw [hSet, Measure.restrict_univ, Measure.volume_pi_eq_dirac, integral_dirac]
    simp [Finset.univ_eq_empty]
  | succ n ih =>
    let E := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (n+1) => ℝ) 0
    let K := cubeRootOrderedBox (n+1) l u
    let W (y : Fin (n+1) → ℝ) := ∏ i, (y i)⁻¹
    let G (t : ℝ) (y : Fin n → ℝ) := K.indicator W (E.symm (t,y))
    have hMeas : MeasurableSet K := (isCompact_cubeRootOrderedBox _ _ _).measurableSet
    have hInt := (integrable_indicator_iff hMeas).mpr (integrableOn_orderedBox_harmonic (n+1) hl)
    have hPres : MeasurePreserving E.symm ((volume : Measure ℝ).prod (volume : Measure (Fin n → ℝ))) volume :=
      (volume_preserving_piFinSuccAbove (fun _ : Fin (n+1) => ℝ) 0).symm
    have hProd := (hPres.integrable_comp_emb E.symm.measurableEmbedding).mpr hInt
    have hEq (t : ℝ) (y : Fin n → ℝ) : E.symm (t,y) = Fin.cons t y := by
      simp [E, MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv]
    have hInner (t : ℝ) : (∫ y : Fin n → ℝ, G t y) =
        (Set.Icc l u).indicator (fun t => t⁻¹ * ((Real.log u - Real.log t)^n / (n.factorial : ℝ))) t := by
      by_cases ht : t ∈ Set.Icc l u
      · rw [Set.indicator_of_mem ht]
        have hSplit (y : Fin n → ℝ) : G t y = (cubeRootOrderedBox n t u).indicator
            (fun y => t⁻¹ * ∏ i, (y i)⁻¹) y := by
          unfold G K
          rw [hEq]
          by_cases hy : y ∈ cubeRootOrderedBox n t u
          · rw [Set.indicator_of_mem ((cubeRootOrderedBox_cons _ _ _ _).mpr ⟨ht,hy⟩), Set.indicator_of_mem hy]
            simp [W, Fin.prod_univ_succ, mul_comm]
          · rw [Set.indicator_of_notMem (fun h => hy ((cubeRootOrderedBox_cons _ _ _ _).mp h).2), Set.indicator_of_notMem hy]
        simp_rw [hSplit]
        rw [integral_indicator (isCompact_cubeRootOrderedBox _ _ _).measurableSet, integral_const_mul, ih (hl.trans_le ht.1) ht.2]
      · rw [Set.indicator_of_notMem ht]
        have hZero (y : Fin n → ℝ) : G t y = 0 := by
          unfold G K
          rw [hEq]
          exact Set.indicator_of_notMem (fun h => ht ((cubeRootOrderedBox_cons _ _ _ _).mp h).1) _
        simp_rw [hZero, integral_zero]
    change (∫ y in K, W y) = _
    rw [← integral_indicator hMeas, ← hPres.integral_comp E.symm.measurableEmbedding (K.indicator W),
      integral_prod (fun z => G z.1 z.2) hProd]
    simp_rw [hInner]
    rw [integral_indicator measurableSet_Icc, ← setIntegral_congr_set Ioc_ae_eq_Icc,
      ← intervalIntegral.integral_of_le hlu, integral_logDiff_pow n hl hlu]

end LeanGoldbach
