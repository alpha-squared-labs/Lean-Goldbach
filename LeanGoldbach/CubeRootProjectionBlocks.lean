/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootProjectionSpread
import Mathlib.MeasureTheory.Integral.Pi

/-! Harmonic integrals on projections split into coordinate blocks. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach
/-- Regrouping coordinates of a rectangular product into indexed coordinate blocks preserves Lebesgue volume. -/
private theorem volume_preserving_piCurry_real {ι : Type*} [Fintype ι] (size : ι → ℕ) :
    MeasurePreserving (MeasurableEquiv.piCurry (fun (i : ι) (_ : Fin (size i)) => ℝ)) volume volume := by
  let e := MeasurableEquiv.piCurry (fun (i : ι) (_ : Fin (size i)) => ℝ)
  apply MeasurePreserving.symm e.symm
  refine ⟨e.symm.measurable, (Measure.pi_eq fun s _ => ?_).symm⟩
  rw [e.symm.map_apply]
  have hPre : e.symm ⁻¹' Set.univ.pi s = Set.univ.pi (fun i => Set.univ.pi (fun j => s ⟨i,j⟩)) := by
    ext x
    simp only [Set.mem_preimage, Set.mem_univ_pi, e, MeasurableEquiv.coe_piCurry_symm, Sigma.uncurry, Sigma.forall]
  rw [hPre, volume_pi_pi]
  simp only [volume_pi_pi, Fintype.prod_sigma]

/-- Reindex a projection by disjoint blocks of coordinates. A product of
compact enclosing regions in the positive orthant bounds its harmonic mass. -/
theorem cubeRootHarmonicIntegral_le_prod_blocks {ι : Type*} [Fintype ι]
    {size : ι → ℕ} {k : ℕ} (labels : (Σ i, Fin (size i)) ≃ Fin k)
    {P : Set (Fin k → ℝ)} (K : (i : ι) → Set (Fin (size i) → ℝ))
    (hK : ∀ i, IsCompact (K i)) (hPositive : ∀ i, ∀ b ∈ K i, ∀ j, 0 < b j)
    (hP : ∀ a ∈ P, ∀ i, (fun j => a (labels ⟨i,j⟩)) ∈ K i) :
    (∫ a in P, ∏ j, (a j)⁻¹) ≤ ∏ i, ∫ b in K i, ∏ j, (b j)⁻¹ := by
  let E := (MeasurableEquiv.piCongrLeft (fun _ : Fin k => ℝ) labels).symm.trans
    (MeasurableEquiv.piCurry (fun (i : ι) (_ : Fin (size i)) => ℝ))
  have hE : MeasurePreserving E volume volume :=
    (volume_preserving_piCurry_real size).comp
      ((volume_measurePreserving_piCongrLeft (fun _ : Fin k => ℝ) labels).symm)
  let S := Set.univ.pi K
  let H (a : Fin k → ℝ) := ∏ j, (a j)⁻¹
  let G (b : (i : ι) → Fin (size i) → ℝ) := ∏ i, ∏ j, (b i j)⁻¹
  have hApply (a : Fin k → ℝ) (i : ι) (j : Fin (size i)) : E a i j = a (labels ⟨i,j⟩) := by
    change (Equiv.piCongrLeft (fun _ : Fin k => ℝ) labels).symm a ⟨i,j⟩ = _
    exact Equiv.piCongrLeft_symm_apply _ _ _ _
  have hEval : H = G ∘ E := by
    funext a
    change (∏ j, (a j)⁻¹) = ∏ i, ∏ j, (E a i j)⁻¹
    rw [← labels.prod_comp (fun j => (a j)⁻¹)]
    simp [Fintype.prod_sigma, hApply]
  have hS : IsCompact S := isCompact_univ_pi hK
  have hG : IntegrableOn G S := by
    have hCont : ContinuousOn G S := by
      unfold G
      refine continuousOn_finsetProd _ (fun i _ => continuousOn_finsetProd _ (fun j _ => ?_))
      have hCoord : Continuous (fun b : (i : ι) → Fin (size i) → ℝ => b i j) :=
        (continuous_apply j).comp (continuous_apply i)
      exact hCoord.continuousOn.inv₀ (fun b hb => (hPositive i (b i) (Set.mem_univ_pi.mp hb i) j).ne')
    exact hCont.integrableOn_compact hS
  have hH : IntegrableOn H (E ⁻¹' S) := by
    rw [hEval]
    exact (hE.integrableOn_comp_preimage E.measurableEmbedding).mpr hG
  have hNonneg : 0 ≤ᵐ[volume.restrict (E ⁻¹' S)] H :=
    (ae_restrict_mem (E.measurable hS.measurableSet)).mono (fun a ha => by
      rw [hEval]
      exact prod_nonneg (fun i _ => prod_nonneg (fun j _ =>
        inv_nonneg.mpr (hPositive i (E a i) (Set.mem_univ_pi.mp ha i) j).le)))
  have hSub : P ⊆ E ⁻¹' S := fun a ha => Set.mem_univ_pi.mpr (fun i => by
    change E a i ∈ K i
    rw [show E a i = fun j => a (labels ⟨i,j⟩) from funext (hApply a i)]
    exact hP a ha i)
  calc
    _ ≤ ∫ a in E ⁻¹' S, H a := setIntegral_mono_set hH hNonneg hSub.eventuallySubset
    _ = ∫ b in S, G b := by
      rw [hEval]
      exact hE.setIntegral_preimage_emb E.measurableEmbedding G S
    _ = _ := by
      change ∫ b, G b ∂((Measure.pi fun i => (volume : Measure (Fin (size i) → ℝ))).restrict S) = _
      rw [Measure.restrict_pi_pi]
      exact integral_fintype_prod_eq_prod (fun i (b : Fin (size i) → ℝ) => ∏ j, (b j)⁻¹)

/-- The product bound with an explicit allowance for each block. -/
theorem cubeRootHarmonicIntegral_le_block_caps {ι : Type*} [Fintype ι]
    {size : ι → ℕ} {k : ℕ} (labels : (Σ i, Fin (size i)) ≃ Fin k)
    {P : Set (Fin k → ℝ)} (K : (i : ι) → Set (Fin (size i) → ℝ))
    (hK : ∀ i, IsCompact (K i)) (hPositive : ∀ i, ∀ b ∈ K i, ∀ j, 0 < b j)
    (hP : ∀ a ∈ P, ∀ i, (fun j => a (labels ⟨i,j⟩)) ∈ K i)
    {C : ι → ℝ} (hCap : ∀ i, (∫ b in K i, ∏ j, (b j)⁻¹) ≤ C i) :
    (∫ a in P, ∏ j, (a j)⁻¹) ≤ ∏ i, C i := by
  refine (cubeRootHarmonicIntegral_le_prod_blocks labels K hK hPositive hP).trans (prod_le_prod₀ ?_ (fun i _ => hCap i))
  exact fun i _ => setIntegral_nonneg (hK i).measurableSet (fun b hb =>
    prod_nonneg (fun j _ => inv_nonneg.mpr (hPositive i b hb j).le))

/-- Label consecutive blocks by the sum of the previous block sizes and the
position within the current block. Finite certificates can check bijectivity
and use `Equiv.ofBijective` to apply the product estimate. -/
def cubeRootConsecutiveBlockLabel (sizes : List ℕ) (k : ℕ) [NeZero k]
    (i : (b : Fin sizes.length) × Fin (sizes.get b)) : Fin k :=
  Fin.ofNat k ((sizes.take i.1.val).sum + i.2.val)

/-- A rationally checkable envelope for an ordered interval. -/
theorem cubeRootOrderedBox_harmonic_le_ratio (n : ℕ) {l u : ℝ} (hl : 0 < l) (hlu : l ≤ u) :
    (∫ b in cubeRootOrderedBox n l u, ∏ j, (b j)⁻¹) ≤ ((u-l)/l)^n / (n.factorial : ℝ) := by
  rw [integral_cubeRootOrderedBox_harmonic n hl hlu]
  have hu := hl.trans_le hlu
  have hLog : Real.log u - Real.log l ≤ (u-l)/l := by
    rw [← Real.log_div hu.ne' hl.ne', sub_div, div_self hl.ne']
    exact Real.log_le_sub_one_of_pos (div_pos hu hl)
  exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (sub_nonneg.mpr (Real.log_le_log hl hlu)) hLog n)
    (Nat.cast_nonneg _)

end LeanGoldbach
