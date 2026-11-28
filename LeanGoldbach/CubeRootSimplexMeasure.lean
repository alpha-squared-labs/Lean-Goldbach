/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootQuarticDensity

/-! Permutations in the fixed-sum exponent coordinates. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- Reconstruct the final coordinate of a tuple with sum `s`. -/
def cubeRootSimplexLift {k : ℕ} (s : ℝ) (θ : Fin k → ℝ) : Fin (k + 1) → ℝ :=
  Fin.snoc θ (s - ∑ i, θ i)
/-- Appending the dependent last coordinate makes the coordinate sum equal to s. -/
theorem cubeRootSimplexLift_sum {k : ℕ} (s : ℝ) (θ : Fin k → ℝ) : (∑ i, cubeRootSimplexLift s θ i) = s := by
  rw [Fin.sum_univ_castSucc]
  simp only [cubeRootSimplexLift, Fin.snoc_castSucc, Fin.snoc_last]
  ring
/-- The lift to the fixed-sum hyperplane is continuous. -/
theorem continuous_cubeRootSimplexLift {k : ℕ} (s : ℝ) : Continuous (cubeRootSimplexLift (k := k) s) := by
  apply continuous_pi
  intro i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · simp only [cubeRootSimplexLift, Fin.snoc_last]
    exact continuous_const.sub (continuous_finsetSum _ (fun j _ => continuous_apply j))
  · simpa only [cubeRootSimplexLift, Fin.snoc_castSucc] using continuous_apply j

/-- Project a permutation of a fixed-sum tuple back to the free coordinates. -/
def cubeRootSimplexPermute {k : ℕ} (s : ℝ) (ρ : Equiv.Perm (Fin (k + 1))) (θ : Fin k → ℝ) : Fin k → ℝ :=
  fun i => cubeRootSimplexLift s θ (ρ i.castSucc)
/-- Lifting after the induced coordinate permutation agrees with permuting all the lifted coordinates. -/
theorem cubeRootSimplexLift_permute {k : ℕ} (s : ℝ) (ρ : Equiv.Perm (Fin (k + 1))) (θ : Fin k → ℝ) :
    cubeRootSimplexLift s (cubeRootSimplexPermute s ρ θ) = cubeRootSimplexLift s θ ∘ ρ := by
  funext i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · have hSum := (Equiv.sum_comp ρ (cubeRootSimplexLift s θ)).trans (cubeRootSimplexLift_sum s θ)
    rw [Fin.sum_univ_castSucc] at hSum
    simp only [Function.comp_apply, cubeRootSimplexLift, Fin.snoc_last, cubeRootSimplexPermute]
    change s - ∑ j : Fin k, cubeRootSimplexLift s θ (ρ j.castSucc) = cubeRootSimplexLift s θ (ρ (Fin.last k))
    linarith only [hSum]
  · simp only [cubeRootSimplexLift, Fin.snoc_castSucc, cubeRootSimplexPermute, Function.comp_apply]
/-- The identity permutation acts trivially on the free simplex coordinates. -/
private theorem cubeRootSimplexPermute_one {k : ℕ} (s : ℝ) :
    cubeRootSimplexPermute (k := k) s 1 = id := by
  funext θ i
  simp only [cubeRootSimplexPermute, Equiv.Perm.one_apply, cubeRootSimplexLift, Fin.snoc_castSucc, id_eq]
/-- The action on free coordinates reverses composition in the displayed permutation convention. -/
private theorem cubeRootSimplexPermute_mul {k : ℕ} (s : ℝ) (ρ σ : Equiv.Perm (Fin (k + 1))) :
    cubeRootSimplexPermute s (ρ * σ) = cubeRootSimplexPermute s σ ∘ cubeRootSimplexPermute s ρ := by
  funext θ i
  change cubeRootSimplexLift s θ (ρ (σ i.castSucc)) = cubeRootSimplexLift s (cubeRootSimplexPermute s ρ θ) (σ i.castSucc)
  simp only [cubeRootSimplexLift_permute, Function.comp_apply]
/-- Swapping a free coordinate with the dependent last coordinate preserves volume. -/
private theorem cubeRootSimplexPermute_swap_last {k : ℕ} (s : ℝ) (i : Fin k) :
    MeasurePreserving (cubeRootSimplexPermute s (Equiv.swap (Fin.last k) i.castSucc)) volume volume := by
  cases k with
  | zero => exact i.elim0
  | succ n =>
    let E := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) i
    let T (z : (Fin n → ℝ) × ℝ) := (z.1, s - (∑ j, z.1 j) - z.2)
    let μ : Measure (Fin n → ℝ) := volume
    let ν : Measure ℝ := volume
    have hT : MeasurePreserving T (μ.prod ν) (μ.prod ν) := by
      refine (MeasurePreserving.id μ).skew_product
        (g := fun y r => s - (∑ j, y j) - r) ?_ ?_
      · change Measurable (fun z : (Fin n → ℝ) × ℝ => s - (∑ j, z.1 j) - z.2)
        exact (measurable_const.sub (Finset.measurable_sum _ (fun j _ => (measurable_pi_apply j).comp measurable_fst))).sub measurable_snd
      · exact Filter.Eventually.of_forall (fun y => (Measure.measurePreserving_sub_left ν _).map_eq)
    have hE : MeasurePreserving E volume (ν.prod μ) := volume_preserving_piFinSuccAbove _ _
    have hSw : MeasurePreserving (Prod.swap : ℝ × (Fin n → ℝ) → (Fin n → ℝ) × ℝ) (ν.prod μ) (μ.prod ν) :=
      Measure.measurePreserving_swap
    have hSw' : MeasurePreserving (Prod.swap : (Fin n → ℝ) × ℝ → ℝ × (Fin n → ℝ)) (μ.prod ν) (ν.prod μ) :=
      Measure.measurePreserving_swap
    have hChange : cubeRootSimplexPermute s (Equiv.swap (Fin.last (n + 1)) i.castSucc) =
        E.symm ∘ Prod.swap ∘ T ∘ Prod.swap ∘ E := by
      funext θ
      apply E.injective
      simp only [Function.comp_apply, MeasurableEquiv.apply_symm_apply]
      apply Prod.ext
      · change cubeRootSimplexLift s θ (Equiv.swap _ i.castSucc i.castSucc) =
          s - (∑ j, θ (i.succAbove j)) - θ i
        simp only [Equiv.swap_apply_right, cubeRootSimplexLift, Fin.snoc_last]
        rw [i.sum_univ_succAbove θ]
        ring
      · funext j
        change cubeRootSimplexLift s θ (Equiv.swap (Fin.last _) i.castSucc
          (i.succAbove j).castSucc) = θ (i.succAbove j)
        have hi : (i.succAbove j).castSucc ≠ i.castSucc := by simp [Fin.succAbove_ne]
        simp [Equiv.swap_apply_of_ne_of_ne (Fin.castSucc_ne_last _) hi, cubeRootSimplexLift]
    rw [hChange]
    exact (hE.symm E).comp (hSw'.comp (hT.comp (hSw.comp hE)))
/-- Swapping two free simplex coordinates preserves volume. -/
private theorem cubeRootSimplexPermute_swap_free {k : ℕ} (s : ℝ) (i j : Fin k) :
    MeasurePreserving (cubeRootSimplexPermute s (Equiv.swap i.castSucc j.castSucc)) volume volume := by
  let E := MeasurableEquiv.piCongrLeft (fun _ : Fin k => ℝ) (Equiv.swap i j).symm
  have hChange : cubeRootSimplexPermute s (Equiv.swap i.castSucc j.castSucc) = E := by
    funext θ a
    have hE : E θ a = θ (Equiv.swap i j a) := by
      simpa only [Equiv.symm_apply_apply] using
        MeasurableEquiv.piCongrLeft_apply_apply (β := fun _ : Fin k => ℝ)
          (Equiv.swap i j).symm θ (Equiv.swap i j a)
    rw [hE]
    change cubeRootSimplexLift s θ (Equiv.swap i.castSucc j.castSucc a.castSucc) = θ (Equiv.swap i j a)
    simp only [Equiv.swap_apply_def, Fin.castSucc_inj]
    split_ifs <;> simp only [cubeRootSimplexLift, Fin.snoc_castSucc]
  rw [hChange]
  exact volume_measurePreserving_piCongrLeft _ _

/-- Permuting the coordinates of a fixed-sum tuple preserves volume in the free chart. -/
theorem measurePreserving_cubeRootSimplexPermute {k : ℕ} (s : ℝ) (ρ : Equiv.Perm (Fin (k + 1))) :
    MeasurePreserving (cubeRootSimplexPermute s ρ) volume volume := by
  induction ρ using Equiv.Perm.swap_induction_on with
  | one => simpa only [cubeRootSimplexPermute_one] using MeasurePreserving.id (volume : Measure (Fin k → ℝ))
  | swap_mul ρ i j hne ih =>
    rw [cubeRootSimplexPermute_mul]
    apply ih.comp
    refine Fin.lastCases (fun hne => ?_) (fun a hne => ?_) i hne
    · refine Fin.lastCases (fun hne => (hne rfl).elim) (fun b _ => ?_) j hne
      exact cubeRootSimplexPermute_swap_last s b
    · refine Fin.lastCases ?_ (fun b => ?_) j
      · rw [Equiv.swap_comm]
        exact cubeRootSimplexPermute_swap_last s a
      · exact cubeRootSimplexPermute_swap_free s a b

/-- The chart of a permuted fixed-sum tuple as a measurable equivalence. -/
def cubeRootSimplexPermuteEquiv {k : ℕ} (s : ℝ) (ρ : Equiv.Perm (Fin (k + 1))) :
    (Fin k → ℝ) ≃ᵐ (Fin k → ℝ) where
  toFun := cubeRootSimplexPermute s ρ
  invFun := cubeRootSimplexPermute s ρ⁻¹
  left_inv θ := by
    change (cubeRootSimplexPermute s ρ⁻¹ ∘ cubeRootSimplexPermute s ρ) θ = θ
    rw [← cubeRootSimplexPermute_mul, mul_inv_cancel, cubeRootSimplexPermute_one, id_eq]
  right_inv θ := by
    change (cubeRootSimplexPermute s ρ ∘ cubeRootSimplexPermute s ρ⁻¹) θ = θ
    rw [← cubeRootSimplexPermute_mul, inv_mul_cancel, cubeRootSimplexPermute_one, id_eq]
  measurable_toFun := by
    change Measurable (cubeRootSimplexPermute s ρ)
    exact Measurable.of_eval (fun i => (measurable_pi_apply (ρ i.castSucc)).comp (continuous_cubeRootSimplexLift s).measurable)
  measurable_invFun := by
    change Measurable (cubeRootSimplexPermute s ρ⁻¹)
    exact Measurable.of_eval (fun i => (measurable_pi_apply (ρ⁻¹ i.castSucc)).comp (continuous_cubeRootSimplexLift s).measurable)


/-- Project the slice onto all but its last coordinate. -/
def cubeRootSimplexProjection {k : ℕ} (θ : Fin (k + 1) → ℝ) : Fin k → ℝ := fun i => θ i.castSucc
/-- Lifting the projection of a vector on the fixed-sum hyperplane recovers the vector. -/
theorem cubeRootSimplexLift_projection {k : ℕ} {s : ℝ} {θ : Fin (k + 1) → ℝ} (hSum : ∑ i, θ i = s) :
    cubeRootSimplexLift s (cubeRootSimplexProjection θ) = θ := by
  funext i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · rw [Fin.sum_univ_castSucc] at hSum
    simp only [cubeRootSimplexLift, Fin.snoc_last, cubeRootSimplexProjection]
    linarith only [hSum]
  · simp only [cubeRootSimplexLift, Fin.snoc_castSucc, cubeRootSimplexProjection]
/-- For a subset of the fixed-sum hyperplane its lift preimage equals its coordinate projection. -/
theorem cubeRootSimplexLift_preimage {k : ℕ} {s : ℝ} {K : Set (Fin (k + 1) → ℝ)}
    (hSum : ∀ θ ∈ K, ∑ i, θ i = s) :
    cubeRootSimplexLift s ⁻¹' K = cubeRootSimplexProjection '' K := by
  ext a
  constructor
  · intro ha
    exact ⟨cubeRootSimplexLift s a, ha, by ext i; simp [cubeRootSimplexProjection, cubeRootSimplexLift]⟩
  · rintro ⟨θ, hθ, rfl⟩
    exact Set.mem_preimage.mpr (by rwa [cubeRootSimplexLift_projection (hSum θ hθ)])

/-- The harmonic integrand in the free coordinates of the slice. -/
def cubeRootSimplexHarmonic {k : ℕ} (s : ℝ) (a : Fin k → ℝ) : ℝ :=
  ∏ i, (cubeRootSimplexLift s a i)⁻¹
/-- Writes the harmonic simplex weight as the reciprocal product including the dependent last coordinate. -/
theorem cubeRootSimplexHarmonic_eq {k : ℕ} (s : ℝ) (a : Fin k → ℝ) :
    cubeRootSimplexHarmonic s a = (∏ i, (a i)⁻¹) * (s - ∑ i, a i)⁻¹ := by
  unfold cubeRootSimplexHarmonic
  rw [Fin.prod_univ_castSucc]
  simp only [cubeRootSimplexLift, Fin.snoc_castSucc, Fin.snoc_last]
/-- The harmonic simplex weight is invariant under coordinate permutation. -/
theorem cubeRootSimplexHarmonic_permute {k : ℕ} (s : ℝ) (ρ : Equiv.Perm (Fin (k + 1))) (a : Fin k → ℝ) :
    cubeRootSimplexHarmonic s (cubeRootSimplexPermute s ρ a) = cubeRootSimplexHarmonic s a := by
  unfold cubeRootSimplexHarmonic
  rw [cubeRootSimplexLift_permute]
  exact Equiv.prod_comp ρ (fun i => (cubeRootSimplexLift s a i)⁻¹)

/-- A bounded nonnegative weight covered by the permutations of one region
has at most the harmonic mass of the region times its multiplier. -/
theorem cubeRootSimplex_integral_le_of_perm_cover {k : ℕ} {s : ℝ} {K : Set (Fin (k + 1) → ℝ)}
    (hK : IsCompact K) (hSum : ∀ θ ∈ K, ∑ i, θ i = s) (hCoords : ∀ θ ∈ K, ∀ i, 0 < θ i)
    (f : (Fin k → ℝ) → ℝ) (hMeas : Measurable f) (hf : ∀ a, 0 ≤ f a) {C : ℝ} (hC : 0 ≤ C)
    (hCover : ∀ a, f a ≠ 0 → ∃ ρ : Equiv.Perm (Fin (k + 1)), cubeRootSimplexLift s a ∘ ρ ∈ K)
    (hWeight : ∀ a, f a ≠ 0 → f a ≤ C / ((k + 1).factorial : ℝ) * cubeRootSimplexHarmonic s a) :
    (∫ a, f a) ≤ C * ∫ a in cubeRootSimplexProjection '' K, cubeRootSimplexHarmonic s a := by
  let D := cubeRootSimplexLift s ⁻¹' K
  let g := D.indicator (cubeRootSimplexHarmonic s)
  let G (a : Fin k → ℝ) := C / ((k + 1).factorial : ℝ) * ∑ ρ : Equiv.Perm (Fin (k + 1)),
    g (cubeRootSimplexPermute s ρ a)
  have hD_eq : D = cubeRootSimplexProjection '' K := cubeRootSimplexLift_preimage hSum
  have hD : IsCompact D := by
    rw [hD_eq]
    exact hK.image (continuous_pi (fun i => continuous_apply i.castSucc))
  have hgInt : Integrable g := by
    apply (integrable_indicator_iff hD.measurableSet).mpr
    refine (show ContinuousOn (cubeRootSimplexHarmonic s) D from ?_).integrableOn_compact hD
    unfold cubeRootSimplexHarmonic
    refine continuousOn_finsetProd _ (fun i _ => ?_)
    exact ((continuous_apply i).comp (continuous_cubeRootSimplexLift s)).continuousOn.inv₀
      (fun a ha => (hCoords _ ha i).ne')
  have hg₀ (a : Fin k → ℝ) : 0 ≤ g a := by
    unfold g
    by_cases ha : a ∈ D
    · rw [Set.indicator_of_mem ha]
      exact Finset.prod_nonneg (fun i _ => inv_nonneg.mpr (hCoords _ ha i).le)
    · rw [Set.indicator_of_notMem ha]
  have hGP (ρ : Equiv.Perm (Fin (k + 1))) : Integrable (fun a => g (cubeRootSimplexPermute s ρ a)) :=
    ((measurePreserving_cubeRootSimplexPermute s ρ).integrable_comp_emb
        (cubeRootSimplexPermuteEquiv s ρ).measurableEmbedding).mpr hgInt
  have hGInt : Integrable G :=
    (integrable_finsetSum _ (fun ρ _ => hGP ρ)).const_mul _
  have hB : 0 ≤ C / ((k + 1).factorial : ℝ) := div_nonneg hC (Nat.cast_nonneg _)
  have hDominates (a : Fin k → ℝ) : f a ≤ G a := by
    by_cases ha : f a = 0
    · rw [ha]
      exact mul_nonneg hB (Finset.sum_nonneg (fun ρ _ => hg₀ _))
    obtain ⟨ρ, hρ⟩ := hCover a ha
    have hρ' : cubeRootSimplexPermute s ρ a ∈ D := by
      change cubeRootSimplexLift s (cubeRootSimplexPermute s ρ a) ∈ K
      rwa [cubeRootSimplexLift_permute]
    calc
      _ ≤ C / ((k + 1).factorial : ℝ) * g (cubeRootSimplexPermute s ρ a) := by
        simp only [g, Set.indicator_of_mem hρ', cubeRootSimplexHarmonic_permute]
        exact hWeight a ha
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Finset.single_le_sum (fun ρ _ => hg₀ (cubeRootSimplexPermute s ρ a)) (Finset.mem_univ ρ)) hB
  have hfInt : Integrable f := hGInt.mono' hMeas.aestronglyMeasurable
    (Filter.Eventually.of_forall fun a => by simpa only [Real.norm_eq_abs, abs_of_nonneg (hf a)] using hDominates a)
  calc
    _ ≤ ∫ a, G a := integral_mono hfInt hGInt hDominates
    _ = C / ((k + 1).factorial : ℝ) * ∑ ρ : Equiv.Perm (Fin (k + 1)), ∫ a, g (cubeRootSimplexPermute s ρ a) := by
      unfold G
      rw [integral_const_mul, integral_finsetSum _ (fun ρ _ => hGP ρ)]
    _ = _ := by
      have h (ρ : Equiv.Perm (Fin (k + 1))) : (∫ a, g (cubeRootSimplexPermute s ρ a)) = ∫ a, g a :=
        (measurePreserving_cubeRootSimplexPermute s ρ).integral_comp (cubeRootSimplexPermuteEquiv s ρ).measurableEmbedding g
      simp_rw [h]
      rw [Finset.sum_const, nsmul_eq_mul, Finset.card_univ, Fintype.card_perm, Fintype.card_fin]
      rw [show (∫ a, g a) = ∫ a in D, cubeRootSimplexHarmonic s a from integral_indicator hD.measurableSet, hD_eq]
      rw [← mul_assoc, div_mul_cancel₀ _ (by positivity)]

end LeanGoldbach
