/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCofactorDensity
import LeanGoldbach.CubeRootDensityBudget
import LeanGoldbach.CubeRootDirectDensity

/-! The exponent-space upper bound for the actual marked compensation density. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

/-- The normalized marked integrand with its positive coordinate weights.
The factorial and the common product weight sit outside this integrand. -/
def cubeRootMarkedExponentIntegrand {c : CubeRootCase} (x : Scale) (p : CubeRootParameters c)
    (z : ℝ) (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) {k : ℕ}
    (I : Finset (Fin k)) (u : ℝ) (θ : Fin k → ℝ) : ℝ :=
  let absolute : Fin k → ℝ := fun i => (Real.log u / Real.log x.X) * θ i
  cubeRootDeletionProduct p absolute * cubeRootMarkedMultiplier p mark I (fun _ => 1) absolute *
    ∏ i, cubeRootExponentCoordinateWeight x (cubeRootMarkedCutoff x p z I i) u (θ i)
/-- The marked density integrand in exponent coordinates is measurable. -/
private theorem measurable_cubeRootMarkedExponentIntegrand {c : CubeRootCase} (x : Scale) (p : CubeRootParameters c)
    (z : ℝ) (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) {k : ℕ}
    (I : Finset (Fin k)) {u : ℝ} (hu : 1 < u) (hMark : ContDiff ℝ ∞ (mark k I)) :
    Measurable (cubeRootMarkedExponentIntegrand x p z mark I u) := by
  let A (θ : Fin k → ℝ) (i : Fin k) := (Real.log u / Real.log x.X) * θ i
  have hA : Continuous A := continuous_pi (fun i => continuous_const.mul (continuous_apply i))
  have hDel : Continuous (cubeRootDeletionProduct p (k := k)) := by
    have hInterval : Continuous (groupedInterval p.gap p.lower p.upper) := by
      unfold groupedInterval groupedLowerCut
      fun_prop
    unfold cubeRootDeletionProduct
    exact continuous_finsetProd _ (fun S _ => continuous_const.sub
      (hInterval.comp (continuous_finsetSum _ (fun i _ => continuous_apply i))))
  exact ((hDel.comp hA).measurable.mul
    (((contDiff_cubeRootMarkedMultiplier p mark I (fun _ => 1) hMark).continuous.comp hA).measurable)).mul
    (Finset.measurable_fun_prod _ (fun i _ => (measurable_cubeRootExponentCoordinateWeight x _ hu).comp (measurable_pi_apply i)))
/-- The marked exponent integrand is nonnegative and bounded by a constant times the reciprocal coordinate product. -/
private theorem cubeRootMarkedExponentIntegrand_nonneg_and_le {c : CubeRootCase} (x : Scale)
    (p : CubeRootParameters c) (z : ℝ) (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    {k : ℕ} (I : Finset (Fin k)) {u C : ℝ} (hu : 1 < u) (hC : 0 ≤ C) (θ : Fin k → ℝ)
    (hMark : mark k I (fun i => (Real.log u / Real.log x.X) * θ i) ∈ Set.Icc 0 C) :
    0 ≤ cubeRootMarkedExponentIntegrand x p z mark I u θ ∧
      ((∀ i, 0 ≤ θ i) → cubeRootMarkedExponentIntegrand x p z mark I u θ ≤ C * ∏ i, (θ i)⁻¹) := by
  let A (i : Fin k) := (Real.log u / Real.log x.X) * θ i
  let D := cubeRootDeletionProduct p A
  let M := cubeRootMarkedMultiplier p mark I (fun _ => 1) A
  let q (i : Fin k) := cubeRootExponentCoordinateWeight x (cubeRootMarkedCutoff x p z I i) u (θ i)
  have hD : D ∈ Set.Icc 0 1 := cubeRootDeletionProduct_mem_unitInterval p A
  have hM : M ∈ Set.Icc 0 C := by
    unfold M cubeRootMarkedMultiplier
    rw [ite_eq_left (fun i _ => rfl)]
    exact ⟨mul_nonneg hMark.1 (Real.smoothTransition.nonneg _),
      (mul_le_of_le_one_right hMark.1 (Real.smoothTransition.le_one _)).trans hMark.2⟩
  have hq (i) : 0 ≤ q i := (cubeRootExponentCoordinateWeight_mem_Icc x _ hu).1
  have h₀ : 0 ≤ D * M * ∏ i, q i := mul_nonneg (mul_nonneg hD.1 hM.1) (Finset.prod_nonneg (fun i _ => hq i))
  refine ⟨h₀, ?_⟩
  intro hθ
  have hProd : (∏ i, q i) ≤ ∏ i, (θ i)⁻¹ := by
    refine Finset.prod_le_prod₀ (fun i _ => hq i) (fun i _ => ?_)
    simpa only [q, max_eq_right (inv_nonneg.mpr (hθ i))] using
      (cubeRootExponentCoordinateWeight_mem_Icc x (cubeRootMarkedCutoff x p z I i) (θ := θ i) hu).2
  exact (mul_le_mul_of_nonneg_right ((mul_le_of_le_one_left hM.1 hD.2).trans hM.2)
    (Finset.prod_nonneg (fun i _ => hq i))).trans (mul_le_mul_of_nonneg_left hProd hC)

/-- Separate the factorial from the actual marked tuple density and reconstruct
the last exponent coordinate. -/
theorem cubeRootMarkedTupleDensity_eq_liftIntegral {c : CubeRootCase} (x : Scale) (p : CubeRootParameters c)
    (z : ℝ) (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) {k : ℕ}
    (I : Finset (Fin (k + 1))) {u : ℝ} (hu : 1 < u) (hMark : ContDiff ℝ ∞ (mark (k + 1) I)) :
    cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z I)
      (cubeRootMarkedTupleWeight x p mark I (fun _ => 1)) u =
      (x.damping u * roughProductWindow x u) / ((k + 1).factorial : ℝ) *
        ∫ a, cubeRootMarkedExponentIntegrand x p z mark I u (cubeRootSimplexLift 1 a) := by
  rw [cubeRootMarkedTupleDensity_eq_exponentIntegral x p z mark I hMark hu]
  have hFirst (a : Fin k → ℝ) : (0 : Fin (k + 1)).insertNth (1 - ∑ i, a i) a =
      cubeRootSimplexLift 1 (cubeRootSimplexPermute 1 (finRotate (k + 1)).symm a) := by
    rw [cubeRootSimplexLift_permute, cubeRootSimplexLift, Fin.snoc_eq_cons_rotate, Fin.insertNth_zero']
    funext j
    simp only [Function.comp_apply, Equiv.apply_symm_apply]
  simp_rw [hFirst]
  let F (a : Fin k → ℝ) := cubeRootMarkedExponentIntegrand x p z mark I u (cubeRootSimplexLift 1 a) / ((k + 1).factorial : ℝ)
  have hRight : (x.damping u * roughProductWindow x u) / ((k + 1).factorial : ℝ) *
      (∫ a, cubeRootMarkedExponentIntegrand x p z mark I u (cubeRootSimplexLift 1 a)) =
      (x.damping u * roughProductWindow x u) * ∫ a, F a := by
    unfold F
    rw [MeasureTheory.integral_div]
    ring
  rw [hRight]
  congr 1
  calc
    _ = ∫ a, F (cubeRootSimplexPermute 1 (finRotate (k + 1)).symm a) := by
      refine integral_congr_ae (Filter.Eventually.of_forall (fun a => ?_))
      dsimp only [F, cubeRootMarkedExponentIntegrand]
      ring
    _ = _ := (measurePreserving_cubeRootSimplexPermute 1 (finRotate (k + 1)).symm).integral_comp
      (cubeRootSimplexPermuteEquiv 1 (finRotate (k + 1)).symm).measurableEmbedding F

/-- Once the active marked projection and the permitted unmarked coordinates
are identified, the actual compensation densities are bounded by the grid cap
and the harmonic mass of that projection. -/
theorem cubeRootMarkedTupleDensity_sum_le_cofactorCap {c : CubeRootCase} {r : ℕ} (x : Scale)
    (p : CubeRootParameters c) (z : ℝ) (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    (limit : ℕ) (I : ∀ s, Finset (Fin (r + s + 1))) (ρ : ∀ s, Equiv.Perm (Fin (r + s + 1)))
    {u C B lower w : ℝ} (hu : 1 < u) (hC : 0 ≤ C)
    (hMarkSmooth : ∀ s ∈ Finset.range limit, ContDiff ℝ ∞ (mark (r + s + 1) (I s)))
    (hMarkRange : ∀ s ∈ Finset.range limit, ∀ θ, mark (r + s + 1) (I s) θ ∈ Set.Icc 0 C)
    {K : Set (Fin r → ℝ)} (hK : IsCompact K) (hLower : 0 < lower) (hKP : ∀ a ∈ K, ∀ i, lower ≤ a i)
    {S : Set ℝ} (hS : MeasurableSet S) (hw : 0 < w) (hSP : S ⊆ Set.Ici w)
    (hSupport : ∀ s ∈ Finset.range limit, ∀ (a : Fin r → ℝ) (b : Fin s → ℝ),
      cubeRootMarkedExponentIntegrand x p z mark (I s) u
        ((Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (1 - ∑ i, a i) b)) ∘ ρ s) ≠ 0 →
      a ∈ K ∧ ∀ j, cubeRootSimplexLift (1 - ∑ i, a i) b j ∈ S)
    (hBound : ∀ a ∈ K, cubeRootCofactorDensity S limit (1 - ∑ i, a i) ≤ B) :
    (∑ s ∈ Finset.range limit, ((r + s + 1).factorial : ℝ) / ((s + 1).factorial : ℝ) *
      cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z (I s))
        (cubeRootMarkedTupleWeight x p mark (I s) (fun _ => 1)) u) ≤
      (x.damping u * roughProductWindow x u) * ((C * B) * ∫ a in K, ∏ i, (a i)⁻¹) := by
  let f (s : ℕ) (θ : Fin (r + s + 1) → ℝ) := cubeRootMarkedExponentIntegrand x p z mark (I s) u (θ ∘ ρ s)
  have hF₀ (s) (hs : s ∈ Finset.range limit) (θ : Fin (r + s + 1) → ℝ) : 0 ≤ f s θ :=
    (cubeRootMarkedExponentIntegrand_nonneg_and_le x p z mark (I s) hu hC _ (hMarkRange s hs _)).1
  have hF (s) (hs : s ∈ Finset.range limit) (θ : Fin (r + s + 1) → ℝ) (hθ : ∀ j, 0 ≤ θ j) :
      f s θ ≤ C * ∏ j, (θ j)⁻¹ := by
    have h := (cubeRootMarkedExponentIntegrand_nonneg_and_le x p z mark (I s) hu hC _ (hMarkRange s hs _)).2
      (fun j => hθ (ρ s j))
    exact h.trans_eq (congrArg (fun a => C * a) (Equiv.prod_comp (ρ s) (fun j => (θ j)⁻¹)))
  have hMeas (s) (hs : s ∈ Finset.range limit) : Measurable (f s) :=
    (measurable_cubeRootMarkedExponentIntegrand x p z mark (I s) hu (hMarkSmooth s hs)).comp
      (Measurable.of_eval (fun i => measurable_pi_apply (ρ s i)))
  have hInt (s) (hs : s ∈ Finset.range limit) : Integrable (fun y => f s (cubeRootSimplexLift 1 y)) := by
    let floor := min lower w
    have hf : 0 < floor := lt_min hLower hw
    have hDom := (integrable_cubeRootCofactorHarmonic (I := Set.Ici floor) measurableSet_Ici hf (fun _ h => h) (r + s) 1).const_mul C
    refine hDom.mono' ((hMeas s hs).comp (continuous_cubeRootSimplexLift 1).measurable).aestronglyMeasurable ?_
    refine Filter.Eventually.of_forall fun y => ?_
    by_cases hy : f s (cubeRootSimplexLift 1 y) = 0
    · rw [hy, norm_zero]
      exact mul_nonneg hC (cubeRootCofactorHarmonic_nonneg hf (fun _ h => h) _ _ _)
    let a (i : Fin r) := y (Fin.castAdd s i)
    let b (j : Fin s) := y (Fin.natAdd r j)
    have hY : Fin.append (m := r) (n := s) a b = y := Fin.append_castAdd_natAdd
    have hAppend : cubeRootSimplexLift 1 y =
        Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (1 - ∑ i, a i) b) :=
      hY ▸ cubeRootSimplexLift_append 1 a b
    have h := hSupport s hs a b (by rw [← hAppend]; exact hy)
    have hPos : ∀ j, floor ≤ cubeRootSimplexLift 1 y j := by
      rw [hAppend]
      intro j
      refine Fin.addCases (m := r) (n := s + 1) (fun i => ?_) (fun i => ?_) j
      · simpa only [Fin.append_left] using (min_le_left lower w).trans (hKP a h.1 i)
      · simpa only [Fin.append_right] using (min_le_right lower w).trans (hSP (h.2 i))
    rw [Real.norm_of_nonneg (hF₀ s hs _)]
    change f s (cubeRootSimplexLift 1 y) ≤ C * cubeRootCofactorHarmonic (Set.Ici floor) (r + s) 1 y
    have hProduct : cubeRootCofactorHarmonic (Set.Ici floor) (r + s) 1 y =
        ∏ j, (cubeRootSimplexLift 1 y j)⁻¹ :=
      Finset.prod_congr rfl (fun j _ => Set.indicator_of_mem (hPos j) _)
    rw [hProduct]
    exact hF s hs _ (fun j => hf.le.trans (hPos j))
  have hWeight (s) (hs : s ∈ Finset.range limit) (a : Fin r → ℝ) (b : Fin s → ℝ) :
      f s (Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (1 - ∑ i, a i) b)) ≤
        (C * K.indicator (fun a => ∏ i, (a i)⁻¹) a) * cubeRootCofactorHarmonic S s (1 - ∑ i, a i) b := by
    let t := cubeRootSimplexLift (1 - ∑ i, a i) b
    let θ := Fin.append (m := r) (n := s + 1) a t
    change f s θ ≤ _
    by_cases h : f s θ = 0
    · rw [h]
      exact mul_nonneg (mul_nonneg hC (Set.indicator_nonneg (fun a ha =>
        Finset.prod_nonneg (fun i _ => inv_nonneg.mpr (hLower.le.trans (hKP a ha i)))) _))
          (cubeRootCofactorHarmonic_nonneg hw hSP _ _ _)
    obtain ⟨ha, ht⟩ := hSupport s hs a b h
    have hPos (j : Fin (r + s + 1)) : 0 ≤ θ j := by
      refine Fin.addCases (m := r) (n := s + 1) (fun i => ?_) (fun i => ?_) j
      · simpa only [θ, Fin.append_left] using hLower.le.trans (hKP a ha i)
      · simpa only [θ, Fin.append_right, t] using hw.le.trans (hSP (ht i))
    have hQ := hF s hs θ hPos
    change f s θ ≤ C * ∏ j : Fin (r + (s + 1)), (θ j)⁻¹ at hQ
    rw [Fin.prod_univ_add (a := r) (b := s + 1)] at hQ
    simp only [θ, Fin.append_left, Fin.append_right, t] at hQ
    simpa only [Set.indicator_of_mem ha, cubeRootCofactorHarmonic, Set.indicator_of_mem (ht _), mul_assoc] using hQ
  have hMain := cubeRootSimplexIntegral_sum_le_markedCofactor limit f hInt hK
    (fun a ha i => hLower.trans_le (hKP a ha i)) hS hw hSP hC hWeight hBound
  have hEq (s) (hs : s ∈ Finset.range limit) : (((r + s + 1).factorial : ℝ) / ((s + 1).factorial : ℝ)) *
      cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z (I s))
        (cubeRootMarkedTupleWeight x p mark (I s) (fun _ => 1)) u =
      (x.damping u * roughProductWindow x u) * ((∫ a, f s (cubeRootSimplexLift 1 a)) / ((s + 1).factorial : ℝ)) := by
    rw [cubeRootMarkedTupleDensity_eq_liftIntegral x p z mark (I s) hu (hMarkSmooth s hs)]
    unfold f
    simp_rw [← cubeRootSimplexLift_permute]
    rw [(measurePreserving_cubeRootSimplexPermute 1 (ρ s)).integral_comp
      (cubeRootSimplexPermuteEquiv 1 (ρ s)).measurableEmbedding (fun a =>
        cubeRootMarkedExponentIntegrand x p z mark (I s) u (cubeRootSimplexLift 1 a))]
    field_simp
  calc
    _ = (x.damping u * roughProductWindow x u) * ∑ s ∈ Finset.range limit,
        (∫ a, f s (cubeRootSimplexLift 1 a)) / ((s + 1).factorial : ℝ) := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl hEq
    _ ≤ _ := mul_le_mul_of_nonneg_left hMain (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _))


/-- A surviving continuous marked tuple has a long normalized cofactor and
keeps both the deletion conditions and the shifted roughness cutoffs. -/
theorem cubeRootMarkedExponentIntegrand_support {c : CubeRootCase} (x : Scale) (p : CubeRootParameters c)
    {z : ℝ} (hz : 0 ≤ z) (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    {k : ℕ} (I : Finset (Fin k)) (hI : I ≠ Finset.univ) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) {θ : Fin k → ℝ} (hSum : ∑ i, θ i = 1)
    (hActive : cubeRootMarkedExponentIntegrand x p z mark I u θ ≠ 0) :
    let absolute : Fin k → ℝ := fun i => (Real.log u / Real.log x.X) * θ i
    (∀ i, 0 < θ i) ∧ cubeRootDeletionProduct p absolute ≠ 0 ∧ mark k I absolute ≠ 0 ∧
      (∀ S : Finset (Fin k), |roughBlockScale absolute S - roughBlockScale θ S| ≤ p.gap / 8) ∧
      p.upper < roughBlockScale θ (Finset.univ \ I) ∧
      ∀ i, (if i ∈ I then p.roughExponent else z) - p.gap / 8 < θ i := by
  intro absolute
  let rest := (Finset.univ : Finset (Fin k)) \ I
  let cutoff (i : Fin k) := if i ∈ I then p.roughExponent else z
  have hX : 1 < x.X := by linarith only [x.two_le]
  have hX₀ : 0 < x.X := zero_lt_one.trans hX
  have hLogX : 0 < Real.log x.X := Real.log_pos hX
  have hNZ (i : Fin k) : cubeRootExponentCoordinateWeight x (x.X ^ cutoff i) u (θ i) ≠ 0 := by
    intro h
    have hProd : (∏ i, cubeRootExponentCoordinateWeight x (cubeRootMarkedCutoff x p z I i) u (θ i)) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ i) h
    exact hActive (by simp only [cubeRootMarkedExponentIntegrand, hProd, mul_zero])
  have hCut₀ (i : Fin k) : 0 ≤ cutoff i := by
    unfold cutoff
    split_ifs
    · exact p.roughExponent_pos.le
    · exact hz
  have hPos (i : Fin k) : 0 < θ i := by
    by_contra! h
    exact hNZ i (cubeRootExponentCoordinateWeight_eq_zero_of_nonpos x (Real.one_le_rpow hX.le (hCut₀ i)) hu h)
  have hDel : cubeRootDeletionProduct p absolute ≠ 0 := by
    intro h
    apply hActive
    change (cubeRootDeletionProduct p absolute * cubeRootMarkedMultiplier p mark I (fun _ => 1) absolute) * _ = 0
    rw [h, zero_mul, zero_mul]
  have hMult : cubeRootMarkedMultiplier p mark I (fun _ => 1) absolute ≠ 0 := by
    intro h
    apply hActive
    change (cubeRootDeletionProduct p absolute * cubeRootMarkedMultiplier p mark I (fun _ => 1) absolute) * _ = 0
    rw [h, mul_zero, zero_mul]
  have hProduct : mark k I absolute * groupedLowerCut p.gap p.upper (roughBlockScale absolute rest) ≠ 0 := by
    unfold cubeRootMarkedMultiplier at hMult
    rw [ite_eq_left (fun i _ => rfl)] at hMult
    exact hMult
  obtain ⟨hMark, hLongCut⟩ := mul_ne_zero_iff.mp hProduct
  have hClose : ∀ S : Finset (Fin k), |roughBlockScale absolute S - roughBlockScale θ S| ≤ p.gap / 8 :=
    roughBlockScale_close_of_scale (fun i => (hPos i).le) hSum hScale
  have hRest : rest.Nonempty := by
    by_contra! h
    exact hI ((Finset.sdiff_eq_empty_iff_subset.mp h).antisymm (Finset.subset_univ I)).symm
  have hLong : p.upper < roughBlockScale θ rest := by
    have hSide := (cubeRootSurvivingBlock_normalized_side p hDel hRest (hClose rest)).1
    have hAbs := groupedLowerCut_lt_of_ne_zero p.gap_pos hLongCut
    have hDiff := (abs_le.mp (hClose rest)).2
    exact hSide.resolve_left (by
      have hWidth : p.width = p.upper - p.lower := rfl
      linarith only [hAbs, hDiff, hWidth, p.width_bounds.1, p.gap_lt])
  refine ⟨hPos, hDel, hMark, hClose, hLong, fun i => ?_⟩
  have hPower : u ^ θ i = x.X ^ (absolute i) := by
    simp only [Real.rpow_def_of_pos (zero_lt_one.trans hu), Real.rpow_def_of_pos hX₀, absolute]
    congr 1
    field_simp [hLogX.ne']
  have hCut : cutoff i < absolute i := by
    by_contra! h
    have hPrime := (Real.rpow_le_rpow_of_exponent_le hX.le h)
    rw [← hPower] at hPrime
    exact hNZ i (cubeRootExponentCoordinateWeight_eq_zero_of_le_cutoff x (Real.rpow_pos_of_pos hX₀ _) hPrime)
  have hDiff := (abs_le.mp (hClose {i})).2
  simp only [roughBlockScale, Finset.sum_singleton] at hDiff
  change cutoff i - p.gap / 8 < θ i
  linarith only [hCut, hDiff]

/-- The active compensation terms obey the cofactor and marked-subset
exclusions used to form the grid bands for the same marked projection. -/
theorem cubeRootMarkedExponentIntegrand_cofactor_exclusions {c : CubeRootCase} (x : Scale)
    (p : CubeRootParameters c) {z : ℝ} (hz : 0 ≤ z)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) {k : ℕ}
    (I : Finset (Fin k)) (hI : I ≠ Finset.univ) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8)
    {θ : Fin k → ℝ} (hSum : ∑ i, θ i = 1)
    (hActive : cubeRootMarkedExponentIntegrand x p z mark I u θ ≠ 0)
    {i : Fin k} (hi : i ∉ I) {J : Finset (Fin k)} (hJ : J ⊆ I)
    {vLo vHi hLo hHi : ℝ}
    (hCofactor : roughBlockScale θ (Finset.univ \ I) ∈ Set.Icc vLo vHi)
    (hMarked : roughBlockScale θ J ∈ Set.Icc hLo hHi) :
    θ i ∉ Set.Icc p.lower p.upper ∧ θ i ∉ Set.Icc (vHi - p.upper) (vLo - p.lower) ∧
      θ i ∉ Set.Icc (p.lower - hLo) (p.upper - hHi) ∧
      θ i ∉ Set.Icc (1 - hLo - p.upper) (1 - hHi - p.lower) := by
  obtain ⟨_, hDel, _, hClose, _, _⟩ :=
    cubeRootMarkedExponentIntegrand_support x p hz mark I hI hu hScale hSum hActive
  obtain ⟨hOne, hRest⟩ :=
    cubeRootSurvivingCofactorAtom_exclusions p hDel (fun S _ => hClose S)
      (Finset.mem_sdiff.mpr ⟨Finset.mem_univ i, hi⟩) hCofactor
  obtain ⟨hBoth, hComplement⟩ :=
    cubeRootSurvivingMarkedAtom_exclusions p hDel (fun S _ => hClose S) hSum (fun h => hi (hJ h)) hMarked
  exact ⟨hOne, hRest, hBoth, hComplement⟩

/-- Relabeling coordinates together with their marked subset preserves the marked density integrand. -/
private theorem cubeRootMarkedExponentIntegrand_reindex {c : CubeRootCase} (x : Scale)
    (p : CubeRootParameters c) (z : ℝ) (mark : ∀ m : ℕ, Finset (Fin m) → (Fin m → ℝ) → ℝ)
    {k : ℕ} (I : Finset (Fin k)) (ρ : Equiv.Perm (Fin k))
    (hMark : ∀ θ, mark k (I.map ρ.toEmbedding) (θ ∘ ρ.symm) = mark k I θ)
    (u : ℝ) (θ : Fin k → ℝ) :
    cubeRootMarkedExponentIntegrand x p z mark (I.map ρ.toEmbedding) u (θ ∘ ρ.symm) =
      cubeRootMarkedExponentIntegrand x p z mark I u θ := by
  let A (i : Fin k) := (Real.log u / Real.log x.X) * θ i
  have hComp : ρ.toEmbedding.trans ρ.symm.toEmbedding = Function.Embedding.refl _ := by
    apply Function.Embedding.ext
    intro i
    change ρ.symm (ρ i) = i
    exact ρ.symm_apply_apply i
  have hMap : (Finset.univ \ I.map ρ.toEmbedding).map ρ.symm.toEmbedding = Finset.univ \ I := by
    rw [Finset.map_sdiff, Finset.map_univ_equiv, Finset.map_map, hComp, Finset.map_refl]
  have hMult : cubeRootMarkedMultiplier p mark (I.map ρ.toEmbedding) (fun _ => 1) (A ∘ ρ.symm) =
      cubeRootMarkedMultiplier p mark I (fun _ => 1) A := by
    simp [cubeRootMarkedMultiplier, hMark, roughBlockScale_comp_perm, hMap]
  have hCut (i : Fin k) : cubeRootMarkedCutoff x p z (I.map ρ.toEmbedding) (ρ i) = cubeRootMarkedCutoff x p z I i := by
    have hMem : ρ i ∈ I.map ρ.toEmbedding ↔ i ∈ I := Finset.mem_map' ρ.toEmbedding
    simp only [cubeRootMarkedCutoff, hMem]
  have hProd : (∏ j, cubeRootExponentCoordinateWeight x (cubeRootMarkedCutoff x p z (I.map ρ.toEmbedding) j) u (θ (ρ.symm j))) =
      ∏ j, cubeRootExponentCoordinateWeight x (cubeRootMarkedCutoff x p z I j) u (θ j) := by
    rw [← Equiv.prod_comp ρ (fun j => cubeRootExponentCoordinateWeight x
      (cubeRootMarkedCutoff x p z (I.map ρ.toEmbedding) j) u (θ (ρ.symm j)))]
    simp only [hCut, Equiv.symm_apply_apply]
  change cubeRootDeletionProduct p (A ∘ ρ.symm) * cubeRootMarkedMultiplier p mark (I.map ρ.toEmbedding)
      (fun _ => 1) (A ∘ ρ.symm) * _ = cubeRootDeletionProduct p A * cubeRootMarkedMultiplier p mark I (fun _ => 1) A * _
  rw [cubeRootDeletionProduct_comp_perm, hMult]
  simp only [Function.comp_apply, hProd]

/-- Relabeling the marked and unmarked coordinates preserves the actual density. -/
theorem cubeRootMarkedTupleDensity_reindex {c : CubeRootCase} (x : Scale) (p : CubeRootParameters c)
    (z : ℝ) (mark : ∀ m : ℕ, Finset (Fin m) → (Fin m → ℝ) → ℝ) {k : ℕ}
    (I : Finset (Fin (k + 1))) (ρ : Equiv.Perm (Fin (k + 1)))
    (hMarkSmooth : ∀ I, ContDiff ℝ ∞ (mark (k + 1) I))
    (hMark : ∀ θ, mark (k + 1) (I.map ρ.toEmbedding) (θ ∘ ρ.symm) = mark (k + 1) I θ)
    {u : ℝ} (hu : 1 < u) :
    cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z (I.map ρ.toEmbedding))
      (cubeRootMarkedTupleWeight x p mark (I.map ρ.toEmbedding) (fun _ => 1)) u =
      cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z I)
        (cubeRootMarkedTupleWeight x p mark I (fun _ => 1)) u := by
  rw [cubeRootMarkedTupleDensity_eq_liftIntegral x p z mark (I.map ρ.toEmbedding) hu (hMarkSmooth _),
    cubeRootMarkedTupleDensity_eq_liftIntegral x p z mark I hu (hMarkSmooth _)]
  congr 1
  let f (a : Fin k → ℝ) := cubeRootMarkedExponentIntegrand x p z mark (I.map ρ.toEmbedding) u (cubeRootSimplexLift 1 a)
  calc
    _ = ∫ a, f (cubeRootSimplexPermute 1 ρ.symm a) :=
      ((measurePreserving_cubeRootSimplexPermute 1 ρ.symm).integral_comp
        (cubeRootSimplexPermuteEquiv 1 ρ.symm).measurableEmbedding f).symm
    _ = _ := by
      refine integral_congr_ae (Filter.Eventually.of_forall (fun a => ?_))
      simp only [f, cubeRootSimplexLift_permute, cubeRootMarkedExponentIntegrand_reindex x p z mark I ρ hMark]

/-- The sum over all admissible label sets of a fixed cardinality is a binomial
multiple of the density with one representative mark set. -/
theorem cubeRootMarkedTupleDensity_sum_eq_choose {c : CubeRootCase} (x : Scale) (p : CubeRootParameters c)
    (z : ℝ) (mark : ∀ m : ℕ, Finset (Fin m) → (Fin m → ℝ) → ℝ) {k r : ℕ}
    (hr : 0 < r) (hrk : r < k + 1) (I₀ : Finset (Fin (k + 1))) (hI₀ : I₀.card = r)
    (hMarkSmooth : ∀ I, ContDiff ℝ ∞ (mark (k + 1) I))
    (hMark : ∀ I (ρ : Equiv.Perm (Fin (k + 1))) θ,
      mark (k + 1) (I.map ρ.toEmbedding) (θ ∘ ρ.symm) = mark (k + 1) I θ)
    (hZero : ∀ I : Finset (Fin (k + 1)), I.card ≠ r → ∀ θ, mark (k + 1) I θ = 0)
    {u : ℝ} (hu : 1 < u) :
    (∑ I ∈ groupedMarkSets (k + 1) .compensation,
      cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z I)
        (cubeRootMarkedTupleWeight x p mark I (fun _ => 1)) u) =
      ((k + 1).choose r : ℝ) * cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z I₀)
        (cubeRootMarkedTupleWeight x p mark I₀ (fun _ => 1)) u := by
  let f (I : Finset (Fin (k + 1))) := cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z I)
    (cubeRootMarkedTupleWeight x p mark I (fun _ => 1)) u
  have hZero' (I : Finset (Fin (k + 1))) (h : I.card ≠ r) : f I = 0 := by
    unfold f
    rw [cubeRootMarkedTupleDensity_eq_liftIntegral x p z mark I hu (hMarkSmooth _)]
    have hF (a : Fin k → ℝ) : cubeRootMarkedExponentIntegrand x p z mark I u (cubeRootSimplexLift 1 a) = 0 := by
      simp [cubeRootMarkedExponentIntegrand, cubeRootMarkedMultiplier, hZero I h]
    simp only [hF, integral_zero, mul_zero]
  have hSame (I : Finset (Fin (k + 1))) (h : I.card = r) : f I = f I₀ := by
    obtain ⟨ρ, hρ⟩ := Equiv.Perm.exists_map_finset_eq I₀ I (hI₀.trans h.symm)
    rw [← hρ]
    exact cubeRootMarkedTupleDensity_reindex x p z mark I₀ ρ hMarkSmooth (hMark I₀ ρ) hu
  let M := (groupedMarkSets (k + 1) .compensation).filter fun I => I.card = r
  have hFilter : M = (Finset.univ : Finset (Fin (k + 1))).powersetCard r := by
    ext I
    rw [Finset.mem_powersetCard]
    change I ∈ (groupedMarkSets (k + 1) .compensation).filter (fun I => I.card = r) ↔ _
    rw [Finset.mem_filter, groupedMarkSets]
    simp only [Finset.mem_erase, Finset.mem_powerset, Finset.subset_univ, and_true, true_and]
    constructor
    · exact And.right
    · intro h
      refine ⟨⟨?_, ?_⟩, h⟩
      · intro hU
        rw [hU, Finset.card_univ, Fintype.card_fin] at h
        omega
      · intro hEmpty
        rw [hEmpty, Finset.card_empty] at h
        omega
  change (∑ I ∈ groupedMarkSets (k + 1) .compensation, f I) = ((k + 1).choose r : ℝ) * f I₀
  calc
    _ = ∑ I ∈ M, f I := by
      symm
      refine Finset.sum_subset (Finset.filter_subset _ _) (fun I hI hM => ?_)
      exact hZero' I (fun h => hM (Finset.mem_filter.mpr ⟨hI, h⟩))
    _ = ∑ I ∈ (Finset.univ : Finset (Fin (k + 1))).powersetCard r, f I₀ := by
      rw [hFilter]
      exact Finset.sum_congr rfl (fun I hI => hSame I (Finset.mem_powersetCard.mp hI).2)
    _ = _ := by simp only [Finset.sum_const, nsmul_eq_mul, Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]


/-- The exponent integrand with a single prescribed ordering of the marked coordinates. -/
def cubeRootProjectedMarkLabelIntegrand {c : CubeRootCase} {r k : ℕ} (x : Scale) (p : CubeRootParameters c)
    (z : ℝ) (weight : (Fin r → ℝ) → ℝ) (I : Finset (Fin k)) (e : Fin r ≃ ↥I) (u : ℝ) (θ : Fin k → ℝ) : ℝ :=
  cubeRootMarkedExponentIntegrand x p z (fun _ _ _ => 1) I u θ *
    weight (fun i => (Real.log u / Real.log x.X) * θ (e i))
/-- Factors the marking window out of the unmarked exponent integrand at the rescaled coordinates. -/
private theorem cubeRootMarkedExponentIntegrand_factor_mark {c : CubeRootCase} (x : Scale) (p : CubeRootParameters c)
    (z : ℝ) (mark : ∀ m : ℕ, Finset (Fin m) → (Fin m → ℝ) → ℝ) {k : ℕ}
    (I : Finset (Fin k)) (u : ℝ) (θ : Fin k → ℝ) :
    cubeRootMarkedExponentIntegrand x p z mark I u θ =
      cubeRootMarkedExponentIntegrand x p z (fun _ _ _ => 1) I u θ *
        mark k I (fun i => (Real.log u / Real.log x.X) * θ i) := by
  simp [cubeRootMarkedExponentIntegrand, cubeRootMarkedMultiplier]
  ring

/-- Summing over the orderings of a projected mark introduces the factorial of
its cardinality. The reference with one prescribed ordering retains the same deletion factors. -/
theorem cubeRootProjectedMarkedTupleDensity_eq_labelFactor {c : CubeRootCase} {r k : ℕ}
    (x : Scale) (p : CubeRootParameters c) (z : ℝ) (weight : (Fin r → ℝ) → ℝ)
    (hSmooth : ContDiff ℝ ∞ weight) (I : Finset (Fin (k + 1))) (e₀ : Fin r ≃ ↥I)
    {u : ℝ} (hu : 1 < u) (hInt₀ : Integrable (fun a =>
      cubeRootProjectedMarkLabelIntegrand x p z weight I e₀ u (cubeRootSimplexLift 1 a))) :
    cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z I)
      (cubeRootMarkedTupleWeight x p (cubeRootProjectedMarkWeight weight) I (fun _ => 1)) u =
      ((x.damping u * roughProductWindow x u) / ((k + 1).factorial : ℝ)) *
        (r.factorial : ℝ) * ∫ a, cubeRootProjectedMarkLabelIntegrand x p z weight I e₀ u (cubeRootSimplexLift 1 a) := by
  let F (e : Fin r ≃ ↥I) (a : Fin k → ℝ) :=
    cubeRootProjectedMarkLabelIntegrand x p z weight I e u (cubeRootSimplexLift 1 a)
  have hPermute (e : Fin r ≃ ↥I) : ∃ ρ : Equiv.Perm (Fin (k + 1)),
      ∀ a, F e₀ (cubeRootSimplexPermute 1 ρ a) = F e a := by
    obtain ⟨ρ, hρ⟩ := Equiv.Perm.exists_extending_pair (fun i => ((e₀ i : ↥I) : Fin (k + 1)))
      (fun i => ((e i : ↥I) : Fin (k + 1))) (Subtype.val_injective.comp e₀.injective)
      (Subtype.val_injective.comp e.injective)
    have hMap : I.map ρ.symm.toEmbedding = I := by
      apply Finset.eq_of_subset_of_card_le _ (by simp)
      intro y hy
      obtain ⟨a, ha, rfl⟩ := Finset.mem_map.mp hy
      obtain ⟨i, hi⟩ := e.surjective ⟨a, ha⟩
      have hfa : (e i : Fin (k + 1)) = a := congrArg Subtype.val hi
      change ρ.symm a ∈ I
      rw [← hfa, ← hρ i, Equiv.symm_apply_apply]
      exact (e₀ i).property
    refine ⟨ρ, fun a => ?_⟩
    have hKernel := cubeRootMarkedExponentIntegrand_reindex x p z (fun _ _ _ => 1) I ρ.symm
      (fun _ => rfl) u (cubeRootSimplexLift 1 a)
    simp only [hMap, Equiv.symm_symm] at hKernel
    unfold F cubeRootProjectedMarkLabelIntegrand
    rw [cubeRootSimplexLift_permute, hKernel]
    simp only [Function.comp_apply, hρ]
  have hInt (e : Fin r ≃ ↥I) : Integrable (F e) := by
    obtain ⟨ρ, hρ⟩ := hPermute e
    have hC : Integrable (fun a => F e₀ (cubeRootSimplexPermute 1 ρ a)) :=
      ((measurePreserving_cubeRootSimplexPermute 1 ρ).integrable_comp_emb
        (cubeRootSimplexPermuteEquiv 1 ρ).measurableEmbedding).mpr hInt₀
    exact hC.congr (Filter.Eventually.of_forall hρ)
  have hIntegral (e : Fin r ≃ ↥I) : (∫ a, F e a) = ∫ a, F e₀ a := by
    obtain ⟨ρ, hρ⟩ := hPermute e
    calc
      _ = ∫ a, F e₀ (cubeRootSimplexPermute 1 ρ a) := integral_congr_ae (Filter.Eventually.of_forall (fun a => (hρ a).symm))
      _ = _ := (measurePreserving_cubeRootSimplexPermute 1 ρ).integral_comp (cubeRootSimplexPermuteEquiv 1 ρ).measurableEmbedding (F e₀)
  have hPoint (a : Fin k → ℝ) : cubeRootMarkedExponentIntegrand x p z (cubeRootProjectedMarkWeight weight) I u
      (cubeRootSimplexLift 1 a) = ∑ e : Fin r ≃ ↥I, F e a := by
    rw [cubeRootMarkedExponentIntegrand_factor_mark, cubeRootProjectedMarkWeight, Finset.mul_sum]
    rfl
  have hCard : Fintype.card (Fin r ≃ ↥I) = r.factorial := by
    rw [Fintype.card_congr (Equiv.equivCongr (Equiv.refl (Fin r)) e₀.symm), Fintype.card_perm, Fintype.card_fin]
  rw [cubeRootMarkedTupleDensity_eq_liftIntegral x p z (cubeRootProjectedMarkWeight weight) I hu
    (contDiff_cubeRootProjectedMarkWeight hSmooth _ _)]
  simp_rw [hPoint]
  rw [integral_finsetSum _ (fun e _ => hInt e)]
  simp only [hIntegral, Finset.sum_const, nsmul_eq_mul, Finset.card_univ, hCard]
  exact (mul_assoc _ _ _).symm


/-- The one-order projection is integrable on the central slice when the
marked and unmarked cutoffs have positive normalized lower bounds. -/
theorem integrable_cubeRootProjectedMarkLabelIntegrand {c : CubeRootCase} {r k : ℕ}
    (x : Scale) (p : CubeRootParameters c) {z : ℝ} (hz : p.gap / 8 < min p.roughExponent z)
    (weight : (Fin r → ℝ) → ℝ) (hWeight : Continuous weight) {C : ℝ} (hC : 0 ≤ C)
    (hRange : ∀ a, weight a ∈ Set.Icc 0 C) (I : Finset (Fin (k + 1))) (hI : I ≠ univ)
    (e : Fin r ≃ ↥I) {u : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    Integrable (fun a => cubeRootProjectedMarkLabelIntegrand x p z weight I e u (cubeRootSimplexLift 1 a)) := by
  let K (t : Fin (k + 1) → ℝ) := cubeRootMarkedExponentIntegrand x p z (fun _ _ _ => 1) I u t
  let W (t : Fin (k + 1) → ℝ) := weight (fun i => (Real.log u / Real.log x.X) * t (e i))
  let floor := min p.roughExponent z - p.gap / 8
  have hFloor : 0 < floor := sub_pos.mpr hz
  have hz₀ : 0 ≤ z := by
    have h := hz.trans_le (min_le_right p.roughExponent z)
    linarith only [p.gap_pos, h]
  have hDom := (integrable_cubeRootCofactorHarmonic (I := Set.Ici floor) measurableSet_Ici hFloor
    (fun _ h => h) k 1).const_mul C
  have hM : Measurable (fun a => cubeRootProjectedMarkLabelIntegrand x p z weight I e u (cubeRootSimplexLift 1 a)) := by
    have hW : Continuous W := hWeight.comp (continuous_pi (fun i => continuous_const.mul (continuous_apply (e i : Fin (k + 1)))))
    exact ((measurable_cubeRootMarkedExponentIntegrand x p z (fun _ _ _ => 1) I hu contDiff_const).mul
      hW.measurable).comp (continuous_cubeRootSimplexLift 1).measurable
  refine hDom.mono' hM.aestronglyMeasurable (Filter.Eventually.of_forall (fun a => ?_))
  let t := cubeRootSimplexLift 1 a
  change ‖K t * W t‖ ≤ C * cubeRootCofactorHarmonic (Set.Ici floor) k 1 a
  by_cases hK : K t = 0
  · rw [hK, zero_mul, norm_zero]
    exact mul_nonneg hC (cubeRootCofactorHarmonic_nonneg hFloor (fun _ h => h) _ _ _)
  have hSupport := cubeRootMarkedExponentIntegrand_support x p hz₀ (fun _ _ _ => 1) I hI hu hScale
    (cubeRootSimplexLift_sum 1 a) hK
  obtain ⟨hPos, _, _, _, _, hFloor'⟩ := hSupport
  have hLower (j : Fin (k + 1)) : floor ≤ t j := by
    have hMin : min p.roughExponent z ≤ if j ∈ I then p.roughExponent else z := by
      split_ifs
      · exact min_le_left _ _
      · exact min_le_right _ _
    exact (sub_le_sub_right hMin _).trans (hFloor' j).le
  have hProd : cubeRootCofactorHarmonic (Set.Ici floor) k 1 a = ∏ j, (t j)⁻¹ :=
    Finset.prod_congr rfl (fun j _ => Set.indicator_of_mem (hLower j) _)
  have hK' := cubeRootMarkedExponentIntegrand_nonneg_and_le x p z (fun _ _ _ => 1) I hu zero_le_one t
    (show (1 : ℝ) ∈ Set.Icc 0 1 from ⟨zero_le_one, le_rfl⟩)
  have hKle : K t ≤ ∏ j, (t j)⁻¹ := by simpa only [one_mul] using hK'.2 (fun j => (hPos j).le)
  have hW := hRange (fun i => (Real.log u / Real.log x.X) * t (e i))
  rw [Real.norm_of_nonneg (mul_nonneg hK'.1 hW.1), hProd, mul_comm C]
  exact mul_le_mul hKle hW.2 hW.1 (Finset.prod_nonneg (fun j _ => inv_nonneg.mpr (hPos j).le))

/-- The binomial choice of mark sets and the factorial of their orderings
cancel the tuple factorial except for the unmarked cofactor factorial. -/
theorem cubeRootProjectedMarkedTupleDensity_sum_eq_singleOrder {c : CubeRootCase} {r k : ℕ}
    (x : Scale) (p : CubeRootParameters c) (z : ℝ) (weight : (Fin r → ℝ) → ℝ)
    (hW : ContDiff ℝ ∞ weight) (hr : 0 < r) (hrk : r < k + 1) (I : Finset (Fin (k + 1))) (e : Fin r ≃ ↥I)
    {u : ℝ} (hu : 1 < u) (hInt : Integrable (fun a =>
      cubeRootProjectedMarkLabelIntegrand x p z weight I e u (cubeRootSimplexLift 1 a))) :
    (∑ J ∈ groupedMarkSets (k + 1) .compensation,
      cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z J)
        (cubeRootMarkedTupleWeight x p (cubeRootProjectedMarkWeight weight) J (fun _ => 1)) u) =
      ((x.damping u * roughProductWindow x u) / (((k + 1 - r).factorial : ℕ) : ℝ)) *
        ∫ a, cubeRootProjectedMarkLabelIntegrand x p z weight I e u (cubeRootSimplexLift 1 a) := by
  have hCard : I.card = r := by simpa only [Fintype.card_fin, Fintype.card_coe] using (Fintype.card_congr e).symm
  rw [cubeRootMarkedTupleDensity_sum_eq_choose x p z (cubeRootProjectedMarkWeight weight) hr hrk I hCard
    (fun J => contDiff_cubeRootProjectedMarkWeight hW _ J) (fun J ρ θ => cubeRootProjectedMarkWeight_reindex weight ρ J θ)
    (fun J h θ => cubeRootProjectedMarkWeight_eq_zero_of_card_ne weight h θ) hu,
    cubeRootProjectedMarkedTupleDensity_eq_labelFactor x p z weight hW I e hu hInt]
  have hMul : ((k + 1).choose r : ℝ) * (r.factorial : ℝ) * (((k + 1 - r).factorial : ℕ) : ℝ) =
      ((k + 1).factorial : ℝ) := by
    exact_mod_cast Nat.choose_mul_factorial_mul_factorial hrk.le
  have hRatio : ((k + 1).choose r : ℝ) * (r.factorial : ℝ) / ((k + 1).factorial : ℝ) =
      (1 : ℝ) / (((k + 1 - r).factorial : ℕ) : ℝ) := by
    rw [div_eq_div_iff (by positivity) (by positivity), one_mul]
    exact hMul
  let D := x.damping u * roughProductWindow x u
  let T := ∫ a, cubeRootProjectedMarkLabelIntegrand x p z weight I e u (cubeRootSimplexLift 1 a)
  change ((k + 1).choose r : ℝ) * (D / ((k + 1).factorial : ℝ) * (r.factorial : ℝ) * T) = _
  calc
    _ = (((k + 1).choose r : ℝ) * (r.factorial : ℝ) / ((k + 1).factorial : ℝ)) * D * T := by ring
    _ = _ := by rw [hRatio]; ring


/-- A cofactor envelope that may depend on the retained mark coordinates. -/
theorem cubeRootProjectedMarkedTupleDensity_sum_le_fiberCap {c : CubeRootCase} {r : ℕ} (x : Scale)
    (p : CubeRootParameters c) {z : ℝ} (hz : p.gap / 8 < min p.roughExponent z)
    (weight : (Fin r → ℝ) → ℝ) (hW : ContDiff ℝ ∞ weight) (hr : 0 < r)
    (limit : ℕ) (I : ∀ s, Finset (Fin (r + s + 1))) (e : ∀ s, Fin r ≃ ↥(I s))
    {u C B w : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8)
    (hC : 0 ≤ C) (hRange : ∀ a, weight a ∈ Set.Icc 0 C)
    {K : Set (Fin r → ℝ)} (hK : IsCompact K) (hKP : ∀ a ∈ K, ∀ i, 0 < a i)
    {S : (Fin r → ℝ) → Set ℝ} (hS : ∀ a, MeasurableSet (S a)) (hw : 0 < w) (hSP : ∀ a, S a ⊆ Set.Ici w)
    (hSupport : ∀ s ∈ Finset.range limit, ∀ (a : Fin r → ℝ) (b : Fin s → ℝ),
      cubeRootProjectedMarkLabelIntegrand x p z weight (I s) (e s) u
        (Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (1 - ∑ i, a i) b)) ≠ 0 →
      a ∈ K ∧ ∀ j, cubeRootSimplexLift (1 - ∑ i, a i) b j ∈ S a)
    (hBound : ∀ a ∈ K, cubeRootCofactorDensity (S a) limit (1 - ∑ i, a i) ≤ B) :
    (∑ s ∈ Finset.range limit, ∑ J ∈ groupedMarkSets (r + s + 1) .compensation,
      cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z J)
        (cubeRootMarkedTupleWeight x p (cubeRootProjectedMarkWeight weight) J (fun _ => 1)) u) ≤
      (x.damping u * roughProductWindow x u) * ((C * B) * ∫ a in K, ∏ i, (a i)⁻¹) := by
  let f (s : ℕ) := cubeRootProjectedMarkLabelIntegrand x p z weight (I s) (e s) u
  have hInt (s : ℕ) : Integrable (fun y => f s (cubeRootSimplexLift 1 y)) := by
    have hCard : (I s).card = r := by
      simpa only [Fintype.card_fin, Fintype.card_coe] using (Fintype.card_congr (e s)).symm
    have hProper : I s ≠ univ := by
      intro h
      rw [h, Finset.card_univ, Fintype.card_fin] at hCard
      omega
    exact integrable_cubeRootProjectedMarkLabelIntegrand x p hz weight hW.continuous hC hRange (I s) hProper (e s) hu hScale
  have hFactor (s : ℕ) (hs : s ∈ Finset.range limit) (a : Fin r → ℝ) (b : Fin s → ℝ) :
      f s (Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (1 - ∑ i, a i) b)) ≤
        (C * K.indicator (fun a => ∏ i, (a i)⁻¹) a) * cubeRootCofactorHarmonic (S a) s (1 - ∑ i, a i) b := by
    let t := cubeRootSimplexLift (1 - ∑ i, a i) b
    let θ := Fin.append (m := r) (n := s + 1) a t
    change f s θ ≤ _
    by_cases h : f s θ = 0
    · rw [h]
      exact mul_nonneg (mul_nonneg hC (Set.indicator_nonneg
        (fun a ha => Finset.prod_nonneg (fun i _ => inv_nonneg.mpr (hKP a ha i).le)) _))
          (cubeRootCofactorHarmonic_nonneg hw (hSP a) _ _ _)
    obtain ⟨ha, ht⟩ := hSupport s hs a b h
    have hPos (j : Fin (r + (s + 1))) : 0 ≤ θ j := by
      refine Fin.addCases (m := r) (n := s + 1) (fun i => ?_) (fun i => ?_) j
      · simpa only [θ, Fin.append_left] using (hKP a ha i).le
      · simpa only [θ, Fin.append_right, t] using hw.le.trans (hSP a (ht i))
    have hKer := cubeRootMarkedExponentIntegrand_nonneg_and_le x p z (fun _ _ _ => 1) (I s) hu zero_le_one θ
      (show (1 : ℝ) ∈ Set.Icc 0 1 from ⟨zero_le_one, le_rfl⟩)
    have hKerLe := hKer.2 (fun j => hPos j)
    rw [one_mul] at hKerLe
    have hMark := hRange (fun i => (Real.log u / Real.log x.X) * θ (e s i))
    have hQ : f s θ ≤ (∏ j : Fin (r + (s + 1)), (θ j)⁻¹) * C :=
      mul_le_mul hKerLe hMark.2 hMark.1
        (Finset.prod_nonneg (fun i _ => inv_nonneg.mpr (hPos i)))
    rw [Fin.prod_univ_add (a := r) (b := s + 1)] at hQ
    simp only [θ, Fin.append_left, Fin.append_right, t] at hQ
    rw [Set.indicator_of_mem ha]
    have hHarm : cubeRootCofactorHarmonic (S a) s (1 - ∑ i, a i) b = ∏ i, (t i)⁻¹ :=
      Finset.prod_congr rfl (fun i _ => Set.indicator_of_mem (ht i) _)
    rw [hHarm, mul_assoc, mul_comm C]
    exact hQ
  have hMain := cubeRootSimplexIntegral_sum_le_fiberCofactor limit f (fun s _ => hInt s) hK hKP hS hw hSP hC hFactor hBound
  calc
    _ = (x.damping u * roughProductWindow x u) * ∑ s ∈ Finset.range limit,
        (∫ a, f s (cubeRootSimplexLift 1 a)) / ((s + 1).factorial : ℝ) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl (fun s _ => ?_)
      rw [cubeRootProjectedMarkedTupleDensity_sum_eq_singleOrder x p z weight hW hr (by omega : r < r + s + 1)
        (I s) (e s) hu (hInt s), show r + s + 1 - r = s + 1 by omega]
      change (x.damping u * roughProductWindow x u) / ((s + 1).factorial : ℝ) * (∫ a, f s (cubeRootSimplexLift 1 a)) = _
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hMain (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _))

/-- A projected compensation uses the full harmonic mass of the selected
mark region and the truncated cofactor cap, with all label factors included. -/
theorem cubeRootProjectedMarkedTupleDensity_sum_le_cofactorCap {c : CubeRootCase} {r : ℕ} (x : Scale)
    (p : CubeRootParameters c) {z : ℝ} (hz : p.gap / 8 < min p.roughExponent z)
    (weight : (Fin r → ℝ) → ℝ) (hW : ContDiff ℝ ∞ weight) (hr : 0 < r)
    (limit : ℕ) (I : ∀ s, Finset (Fin (r + s + 1))) (e : ∀ s, Fin r ≃ ↥(I s))
    {u C B w : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8)
    (hC : 0 ≤ C) (hRange : ∀ a, weight a ∈ Set.Icc 0 C)
    {K : Set (Fin r → ℝ)} (hK : IsCompact K) (hKP : ∀ a ∈ K, ∀ i, 0 < a i)
    {S : Set ℝ} (hS : MeasurableSet S) (hw : 0 < w) (hSP : S ⊆ Set.Ici w)
    (hSupport : ∀ s ∈ Finset.range limit, ∀ (a : Fin r → ℝ) (b : Fin s → ℝ),
      cubeRootProjectedMarkLabelIntegrand x p z weight (I s) (e s) u
        (Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (1 - ∑ i, a i) b)) ≠ 0 →
      a ∈ K ∧ ∀ j, cubeRootSimplexLift (1 - ∑ i, a i) b j ∈ S)
    (hBound : ∀ a ∈ K, cubeRootCofactorDensity S limit (1 - ∑ i, a i) ≤ B) :
    (∑ s ∈ Finset.range limit, ∑ J ∈ groupedMarkSets (r + s + 1) .compensation,
      cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z J)
        (cubeRootMarkedTupleWeight x p (cubeRootProjectedMarkWeight weight) J (fun _ => 1)) u) ≤
      (x.damping u * roughProductWindow x u) * ((C * B) * ∫ a in K, ∏ i, (a i)⁻¹) := by
  exact cubeRootProjectedMarkedTupleDensity_sum_le_fiberCap (S := fun _ => S) x p hz weight hW hr limit
    I e hu hScale hC hRange hK hKP (fun _ => hS) hw (fun _ => hSP) hSupport hBound

end LeanGoldbach
