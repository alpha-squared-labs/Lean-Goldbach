/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootProjectionBlocks

/-! Harmonic projection estimates by deleting a coordinate of bounded fiber width. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- Delete one coordinate of the marked projection. For fixed values of the
other coordinates its range has length at most `δ`, and it is at least `l`. -/
theorem cubeRootHarmonicIntegral_le_fiberWidth {m : ℕ} (pivot : Fin (m+1))
    {P : Set (Fin (m+1) → ℝ)} (hP : IsCompact P) (hPos : ∀ a ∈ P, ∀ j, 0 < a j)
    {l δ : ℝ} (hl : 0 < l) (hδ : 0 ≤ δ) (left : (Fin m → ℝ) → ℝ)
    (hFiber : ∀ a ∈ P,
      l ≤ a pivot ∧ a pivot ∈ Set.Icc (left (fun j => a (pivot.succAbove j)))
        (left (fun j => a (pivot.succAbove j)) + δ)) :
    (∫ a in P, ∏ j, (a j)⁻¹) ≤ (δ/l) *
      ∫ b in (fun a j => a (pivot.succAbove j)) '' P, ∏ j, (b j)⁻¹ := by
  let E := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (m+1) => ℝ) pivot
  let drop (a : Fin (m+1) → ℝ) (j : Fin m) := a (pivot.succAbove j)
  let Q := drop '' P
  let H (a : Fin (m+1) → ℝ) := ∏ j, (a j)⁻¹
  let H' (b : Fin m → ℝ) := ∏ j, (b j)⁻¹
  let G (z : ℝ × (Fin m → ℝ)) := P.indicator H (E.symm z)
  let U := Q.indicator (fun b => (δ/l) * H' b)
  have hQ : IsCompact Q := hP.image (continuous_pi (fun j => continuous_apply (pivot.succAbove j)))
  have hQPos (b : Fin m → ℝ) (hb : b ∈ Q) (j : Fin m) : 0 < b j := by
    obtain ⟨a, ha, rfl⟩ := hb
    exact hPos a ha _
  have hG : Integrable G ((volume : Measure ℝ).prod (volume : Measure (Fin m → ℝ))) := by
    have hH : IntegrableOn H P := (continuousOn_finsetProd _ (fun i _ =>
      (continuous_apply i).continuousOn.inv₀ (fun a ha => (hPos a ha i).ne'))).integrableOn_compact hP
    exact ((volume_preserving_piFinSuccAbove _ pivot).symm.integrable_comp_emb E.symm.measurableEmbedding).mpr
      ((integrable_indicator_iff hP.measurableSet).mpr hH)
  have hPres : MeasurePreserving E.symm ((volume : Measure ℝ).prod (volume : Measure (Fin m → ℝ))) volume :=
    (volume_preserving_piFinSuccAbove _ pivot).symm
  have hU : Integrable U := by
    refine (integrable_indicator_iff hQ.measurableSet).mpr ?_
    exact (continuousOn_const.mul (continuousOn_finsetProd _ (fun j _ =>
      (continuous_apply j).continuousOn.inv₀ (fun b hb => (hQPos b hb j).ne')))).integrableOn_compact hQ
  have hFirst (t : ℝ) (b : Fin m → ℝ) : E.symm (t,b) pivot = t :=
    congrArg Prod.fst (E.apply_symm_apply (t,b))
  have hRest (t : ℝ) (b : Fin m → ℝ) : drop (E.symm (t,b)) = b :=
    congrArg Prod.snd (E.apply_symm_apply (t,b))
  have hSplit (t : ℝ) (b : Fin m → ℝ) : H (E.symm (t,b)) = t⁻¹ * H' b := by
    rw [show H (E.symm (t,b)) = (E.symm (t,b) pivot)⁻¹ * H' (drop (E.symm (t,b))) from
      pivot.prod_univ_succAbove (fun j => (E.symm (t,b) j)⁻¹), hFirst, hRest]
  have hInner : ∀ᵐ b ∂volume, (∫ t, G (t,b)) ≤ U b := by
    filter_upwards [hG.prod_left_ae] with b hb
    dsimp only [U]
    by_cases hMem : b ∈ Q
    · let J := Set.Icc (left b) (left b + δ)
      let C := l⁻¹ * H' b
      let V := J.indicator (fun _ => C)
      have hC : 0 ≤ C := mul_nonneg (inv_nonneg.mpr hl.le)
        (prod_nonneg (fun j _ => inv_nonneg.mpr (hQPos b hMem j).le))
      have hV : Integrable V := (integrable_indicator_iff measurableSet_Icc).mpr
        (integrableOn_const measure_Icc_lt_top.ne)
      have hLe (t : ℝ) : G (t,b) ≤ V t := by
        unfold G V
        by_cases ha : E.symm (t,b) ∈ P
        · have h := hFiber _ ha
          change l ≤ E.symm (t,b) pivot ∧ E.symm (t,b) pivot ∈ Set.Icc
            (left (drop (E.symm (t,b)))) (left (drop (E.symm (t,b))) + δ) at h
          rw [hFirst, hRest] at h
          rw [Set.indicator_of_mem ha, hSplit, Set.indicator_of_mem (show t ∈ J from h.2)]
          exact mul_le_mul_of_nonneg_right (inv_anti₀ hl h.1) (prod_nonneg (fun j _ =>
            inv_nonneg.mpr (hQPos b hMem j).le))
        · rw [Set.indicator_of_notMem ha]
          exact Set.indicator_nonneg (fun _ _ => hC) t
      refine (integral_mono hb hV hLe).trans_eq ?_
      rw [show (∫ t, V t) = ∫ _ in J, C from integral_indicator measurableSet_Icc,
        setIntegral_const, smul_eq_mul, Real.volume_real_Icc_of_le (le_add_of_nonneg_right hδ),
        Set.indicator_of_mem hMem]
      simp only [C, add_sub_cancel_left]
      ring
    · rw [Set.indicator_of_notMem hMem]
      have hZero (t : ℝ) : G (t,b) = 0 := Set.indicator_of_notMem (fun ha =>
        hMem ⟨_, ha, hRest t b⟩) _
      simp_rw [hZero, integral_zero, le_refl]
  change (∫ a in P, H a) ≤ (δ/l) * ∫ b in Q, H' b
  rw [← integral_indicator hP.measurableSet, ← hPres.integral_comp E.symm.measurableEmbedding (P.indicator H),
    integral_prod_symm G hG]
  refine (integral_mono_ae hG.integral_prod_right hU hInner).trans_eq ?_
  rw [integral_indicator hQ.measurableSet, integral_const_mul]

/-- Partition a compact projection into an initial block and its complement. -/
theorem cubeRootHarmonicIntegral_le_split {m n : ℕ} {P : Set (Fin (m+n) → ℝ)}
    (hP : IsCompact P) (hPos : ∀ a ∈ P, ∀ j, 0 < a j) :
    (∫ a in P, ∏ j, (a j)⁻¹) ≤
      (∫ b in (fun a j => a (Fin.castAdd n j)) '' P, ∏ j, (b j)⁻¹) *
        ∫ b in (fun a j => a (Fin.natAdd m j)) '' P, ∏ j, (b j)⁻¹ := by
  let size (b : Bool) := bif b then n else m
  let e₀ : (Σ b, Fin (size b)) ≃ (Σ b : Bool, bif b then Fin n else Fin m) :=
    Equiv.sigmaCongrRight (fun b => by cases b <;> exact Equiv.refl _)
  let e : (Σ b, Fin (size b)) ≃ Fin (m+n) :=
    e₀.trans ((Equiv.sumEquivSigmaBool (Fin m) (Fin n)).symm.trans finSumFinEquiv)
  let B (b : Bool) : Set (Fin (size b) → ℝ) := (fun a j => a (e ⟨b,j⟩)) '' P
  have hB (b : Bool) : IsCompact (B b) := hP.image (continuous_pi (fun j => continuous_apply (e ⟨b,j⟩)))
  have hBp (b : Bool) (v : Fin (size b) → ℝ) (hv : v ∈ B b) (j : Fin (size b)) : 0 < v j := by
    obtain ⟨a, ha, rfl⟩ := hv
    exact hPos a ha _
  have h := cubeRootHarmonicIntegral_le_prod_blocks e B hB hBp (fun a ha b => ⟨a,ha,rfl⟩)
  rw [Fintype.prod_bool, mul_comm] at h
  exact h

end LeanGoldbach
