/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootQuarticDensity
import LeanGoldbach.CubeRootPartition

/-! An arithmetic reduction of the 31/200 density budget to groups of regions. -/

noncomputable section

open Finset MeasureTheory
open scoped ENNReal Matrix

namespace LeanGoldbach

/-- Sum a density bound over the modes assigned to a group. -/
def cubeRootGroupDensity {ι γ : Type*} [DecidableEq γ] (modes : Finset ι)
    (group : ι → γ) (density : ι → ℝ) (g : γ) : ℝ :=
  ∑ i ∈ modes with group i = g, density i
/-- Summing densities over all groups counts each original mode exactly once. -/
theorem sum_cubeRootGroupDensity {ι γ : Type*} [Fintype γ] [DecidableEq γ]
    (modes : Finset ι) (group : ι → γ) (density : ι → ℝ) :
    (∑ g, cubeRootGroupDensity modes group density g) = ∑ i ∈ modes, density i :=
  Finset.sum_fiberwise modes group density

/-- Charging a pair of groups at the cheaper of their two total costs bounds
the sum of the individually chosen costs. -/
theorem cubeRootPairCost_le_grouped {ι κ γ η : Type*} [Fintype γ] [Fintype η] [DecidableEq γ] [DecidableEq η]
    (positiveModes : Finset ι) (negativeModes : Finset κ) (groupPos : ι → γ) (groupNeg : κ → η)
    (bPos dPos : ι → ℝ) (bNeg dNeg : κ → ℝ) :
    cubeRootPairCost positiveModes negativeModes bPos dPos bNeg dNeg ≤
      cubeRootPairCost Finset.univ Finset.univ
        (cubeRootGroupDensity positiveModes groupPos bPos) (cubeRootGroupDensity positiveModes groupPos dPos)
        (cubeRootGroupDensity negativeModes groupNeg bNeg) (cubeRootGroupDensity negativeModes groupNeg dNeg) := by
  let cost (i : ι) (j : κ) := min (dPos i * bNeg j) (bPos i * dNeg j)
  have hPartition :
      (∑ i ∈ positiveModes, ∑ j ∈ negativeModes, cost i j) =
        ∑ g : γ, ∑ h : η, ∑ i ∈ positiveModes with groupPos i = g,
          ∑ j ∈ negativeModes with groupNeg j = h, cost i j := by
    rw [← Finset.sum_fiberwise positiveModes groupPos (fun i => ∑ j ∈ negativeModes, cost i j)]
    refine Finset.sum_congr rfl (fun g _ => ?_)
    calc
      _ = ∑ i ∈ positiveModes with groupPos i = g, ∑ h : η,
          ∑ j ∈ negativeModes with groupNeg j = h, cost i j :=
        Finset.sum_congr rfl (fun i _ => (Finset.sum_fiberwise negativeModes groupNeg (cost i)).symm)
      _ = _ := Finset.sum_comm
  change (∑ i ∈ positiveModes, ∑ j ∈ negativeModes, cost i j) ≤ _
  rw [hPartition]
  refine Finset.sum_le_sum (fun g _ => Finset.sum_le_sum (fun h _ => ?_))
  unfold cubeRootGroupDensity
  refine le_min ?_ ?_
  · rw [Finset.sum_mul]
    simp_rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => min_le_left _ _))
  · rw [Finset.sum_mul]
    simp_rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => min_le_right _ _))

/-- The rational dual multipliers may have residuals in the individual columns.
On the nonnegative simplex, their largest residual is a valid correction. -/
theorem cubeRootSimplexLinearBound_of_dual {ι : Type*} {k : ℕ}
    (constraints : Finset ι) (row : ι → Fin k → ℝ) (rhs weight : ι → ℝ)
    (target θ : Fin k → ℝ) (offset residual : ℝ)
    (hθ : ∀ j, 0 ≤ θ j) (hSum : ∑ j, θ j = 1)
    (hRows : ∀ i ∈ constraints, row i ⬝ᵥ θ ≤ rhs i)
    (hWeights : ∀ i ∈ constraints, 0 ≤ weight i)
    (hResidual : ∀ j, target j ≤ offset + residual + ∑ i ∈ constraints, weight i * row i j) :
    target ⬝ᵥ θ ≤ offset + residual + ∑ i ∈ constraints, weight i * rhs i := by
  calc
    _ ≤ ∑ j, (offset + residual + ∑ i ∈ constraints, weight i * row i j) * θ j :=
      Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_right (hResidual j) (hθ j))
    _ = (offset + residual) * (∑ j, θ j) + ∑ j, ∑ i ∈ constraints, weight i * (row i j * θ j) := by
      simp only [add_mul, Finset.sum_add_distrib, Finset.sum_mul, Finset.mul_sum, mul_assoc]
    _ = offset + residual + ∑ i ∈ constraints, weight i * (row i ⬝ᵥ θ) := by
      rw [hSum, mul_one, Finset.sum_comm]
      simp only [dotProduct, Finset.mul_sum]
    _ ≤ _ := add_le_add le_rfl
      (Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left (hRows i hi) (hWeights i hi)))

/-- The allowed upper sum of the marks forces the complementary block to be
long throughout a closed region if it contains a strictly surviving point. -/
theorem cubeRootClosedSubregion_mark_long_of_bound {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {short : Finset (Finset (Fin k))} {K : Set (Fin k → ℝ)} (hSub : K ⊆ cubeRootClosedRegion p short)
    (I : Finset (Fin k)) (hProper : I ≠ Finset.univ)
    (hUpper : ∀ θ ∈ K, roughBlockScale θ I ≤ 1 - p.lower)
    (hStrict : ∃ θ ∈ K, roughBlockScale θ (Finset.univ \ I) < p.lower ∨
      p.upper < roughBlockScale θ (Finset.univ \ I)) :
    ∀ θ ∈ K, p.upper ≤ roughBlockScale θ (Finset.univ \ I) := by
  let rest := (Finset.univ : Finset (Fin k)) \ I
  have hRest : rest.Nonempty := by
    by_contra! h
    exact hProper ((Finset.sdiff_eq_empty_iff_subset.mp h).antisymm (Finset.subset_univ I)).symm
  have hRegionRest := mem_cubeRootNonemptyBlocks.mpr hRest
  obtain ⟨θ₀, hθ₀, hSides⟩ := hStrict
  have hSplit : roughBlockScale θ₀ rest + roughBlockScale θ₀ I = 1 :=
    (Finset.sum_sdiff (Finset.subset_univ I)).trans (hSub hθ₀).2.2.1
  have hLong : p.upper < roughBlockScale θ₀ rest := hSides.resolve_left (by linarith only [hSplit, hUpper θ₀ hθ₀])
  have hLongTag : rest ∉ short := by
    intro hShort
    have h := (hSub hθ₀).2.2.2 rest hRegionRest
    rw [ite_eq_left hShort] at h
    have hWidth : p.width = p.upper - p.lower := rfl
    linarith only [h, hLong, hWidth, p.width_bounds.1]
  intro θ hθ
  simpa only [ite_eq_right hLongTag] using (hSub hθ).2.2.2 rest hRegionRest
/-- After normalization a surviving block sum lies strictly below or strictly above the deleted window. -/
private theorem cubeRootSurvivingBlock_normalized_strictSide {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {absolute normalized : Fin k → ℝ} (hSurvive : cubeRootDeletionProduct p absolute ≠ 0)
    (hClose : ∀ S : Finset (Fin k), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8) (S : Finset (Fin k)) :
    roughBlockScale normalized S < p.lower ∨ p.upper < roughBlockScale normalized S := by
  by_cases hS : S.Nonempty
  · exact (cubeRootSurvivingBlock_normalized_side p hSurvive hS (hClose S hS)).1
  · rw [Finset.not_nonempty_iff_eq_empty.mp hS, roughBlockScale, Finset.sum_empty]
    exact Or.inl (by unfold CubeRootParameters.lower; linarith only [c.endpoint_bounds.1])

/-- Both exclusions forced by the sum of an unmarked coordinate and a fixed set of marks. -/
theorem cubeRootSurvivingMarkedAtom_exclusions {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {absolute normalized : Fin k → ℝ} (hSurvive : cubeRootDeletionProduct p absolute ≠ 0)
    (hClose : ∀ S : Finset (Fin k), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8)
    (hSum : ∑ j, normalized j = 1) {i : Fin k} {marks : Finset (Fin k)} (hi : i ∉ marks)
    {hLo hHi : ℝ} (hMarks : roughBlockScale normalized marks ∈ Set.Icc hLo hHi) :
    normalized i ∉ Set.Icc (p.lower - hLo) (p.upper - hHi) ∧
      normalized i ∉ Set.Icc (1 - hLo - p.upper) (1 - hHi - p.lower) := by
  let S := insert i marks
  have hMarkSum : roughBlockScale normalized S = normalized i + roughBlockScale normalized marks :=
    Finset.sum_insert hi
  have hCompSum : roughBlockScale normalized (Finset.univ \ S) + roughBlockScale normalized S = 1 :=
    (Finset.sum_sdiff (Finset.subset_univ S)).trans hSum
  have hS := cubeRootSurvivingBlock_normalized_strictSide p hSurvive hClose S
  have hRest := cubeRootSurvivingBlock_normalized_strictSide p hSurvive hClose (Finset.univ \ S)
  constructor
  · intro hx
    rcases hS with hSmall | hLarge
    · linarith only [hSmall, hMarkSum, hMarks.1, hx.1]
    · linarith only [hLarge, hMarkSum, hMarks.2, hx.2]
  · intro hx
    rcases hRest with hSmall | hLarge
    · linarith only [hSmall, hCompSum, hMarkSum, hMarks.2, hx.2]
    · linarith only [hLarge, hCompSum, hMarkSum, hMarks.1, hx.1]

/-- The long cofactor imposes a second exclusion in addition to the original
deletion interval for an unmarked coordinate. -/
theorem cubeRootSurvivingCofactorAtom_exclusions {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {absolute normalized : Fin k → ℝ} (hSurvive : cubeRootDeletionProduct p absolute ≠ 0)
    (hClose : ∀ S : Finset (Fin k), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8)
    {i : Fin k} {cofactor : Finset (Fin k)} (hi : i ∈ cofactor)
    {vLo vHi : ℝ} (hCofactor : roughBlockScale normalized cofactor ∈ Set.Icc vLo vHi) :
    normalized i ∉ Set.Icc p.lower p.upper ∧ normalized i ∉ Set.Icc (vHi - p.upper) (vLo - p.lower) := by
  have hAtom := cubeRootSurvivingBlock_normalized_strictSide p hSurvive hClose {i}
  simp only [roughBlockScale, Finset.sum_singleton] at hAtom
  have hRest := cubeRootSurvivingBlock_normalized_strictSide p hSurvive hClose (cofactor.erase i)
  have hSplit : roughBlockScale normalized (cofactor.erase i) + normalized i = roughBlockScale normalized cofactor :=
    Finset.sum_erase_add cofactor normalized hi
  constructor
  · intro hx
    exact hAtom.elim (fun h => (not_lt_of_ge hx.1) h) (fun h => (not_lt_of_ge hx.2) h)
  · intro hx
    rcases hRest with hSmall | hLarge
    · linarith only [hSmall, hSplit, hCofactor.1, hx.2]
    · linarith only [hLarge, hSplit, hCofactor.2, hx.1]
/-- The leading coordinates of an ordered simplex point satisfy the prefix-simplex constraints. -/
private theorem cubeRootPrefix_mem_of_ordered {k r : ℕ} (hkr : r + 1 ≤ k)
    {y : Fin k → ℝ} {s : ℝ} (hNonneg : ∀ i, 0 ≤ y i) (hOrder : Monotone y) (hSum : ∑ i, y i ≤ s) :
    (fun i : Fin (r + 1) => y (Fin.castLE hkr i)) ∈ cubeRootPrefixSimplex k r s := by
  let marks := (univ : Finset (Fin (r + 1))).map (Fin.castLEEmb hkr)
  let rest := (univ : Finset (Fin k)) \ marks
  let last := Fin.castLE hkr (Fin.last r)
  have hRestCard : (rest.card : ℝ) = (k : ℝ) - (r + 1) := by
    have hCard : rest.card = k - (r + 1) := by
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ marks)]
      simp [marks]
    rw [hCard, Nat.cast_sub hkr, Nat.cast_add, Nat.cast_one]
  have hTail : ((k : ℝ) - (r + 1)) * y last ≤ ∑ i ∈ rest, y i := by
    rw [← hRestCard, ← nsmul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum (fun j hj => hOrder ?_)
    apply Fin.le_iff_val_le_val.mpr
    change r ≤ (j : ℕ)
    by_contra! h
    exact (Finset.mem_sdiff.mp hj).2 (Finset.mem_map.mpr ⟨⟨j, by omega⟩, mem_univ _, Fin.ext rfl⟩)
  refine ⟨hNonneg _, fun i j hij => hOrder hij, ?_⟩
  change (∑ i : Fin (r + 1), y (Fin.castLE hkr i)) + ((k : ℝ) - (r + 1)) * y last ≤ s
  rw [← show (∑ i ∈ marks, y i) = ∑ i : Fin (r + 1), y (Fin.castLE hkr i) from Finset.sum_map _ _ _]
  calc
    _ ≤ (∑ i ∈ marks, y i) + ∑ i ∈ rest, y i := add_le_add le_rfl hTail
    _ ≤ s := by
      rw [add_comm, Finset.sum_sdiff (Finset.subset_univ marks)]
      exact hSum
/-- Bound the integral over a translated prefix by its simplex-volume estimate with explicit factorials. -/
private theorem cubeRootTranslatedPrefix_integral_le {k r : ℕ} (hkr : r + 1 ≤ k) {s B : ℝ}
    (hs : 0 ≤ s) (hB : 0 ≤ B) {K : Set (Fin (r + 1) → ℝ)} (hK : MeasurableSet K)
    (floors : Fin (r + 1) → ℝ) (weight : (Fin (r + 1) → ℝ) → ℝ) (hWeight : Measurable weight)
    (hShift : ∀ a ∈ K, (fun i => a i - floors i) ∈ cubeRootPrefixSimplex k r s)
    (hBound : ∀ a ∈ K, ‖weight a‖ ≤ B) :
    (∫ a in K, weight a) ≤
      B * (s ^ (r + 1) * ((k - (r + 1)).factorial : ℝ) / ((r + 1).factorial * k.factorial)) := by
  let P := cubeRootPrefixSimplex k r s
  let V := s ^ (r + 1) * ((k - (r + 1)).factorial : ℝ) / ((r + 1).factorial * k.factorial)
  let shift (a : Fin (r + 1) → ℝ) := a + (-floors)
  have hV : 0 ≤ V := by dsimp only [V]; positivity
  have hMeas : MeasurableSet P := by
    have hFirst : IsClosed {a : Fin (r + 1) → ℝ | 0 ≤ a 0} := isClosed_le continuous_const (continuous_apply _)
    have hSum : IsClosed {a : Fin (r + 1) → ℝ |
        (∑ i, a i) + ((k : ℝ) - (r + 1)) * a (Fin.last r) ≤ s} :=
      isClosed_le ((continuous_finsetSum _ (fun i _ => continuous_apply i)).add
        (continuous_const.mul (continuous_apply _))) continuous_const
    exact (hFirst.inter (isClosed_monotone.inter hSum)).measurableSet
  have hPres : MeasurePreserving shift volume volume := measurePreserving_add_right volume (-floors)
  have hSubset : K ⊆ shift ⁻¹' P := by
    intro a ha
    change shift a ∈ P
    rw [show shift a = (fun i => a i - floors i) by funext i; simp [shift, sub_eq_add_neg]]
    exact hShift a ha
  have hVol : volume K ≤ ENNReal.ofReal V := calc
    _ ≤ volume (shift ⁻¹' P) := measure_mono hSubset
    _ = volume P := hPres.measure_preimage hMeas.nullMeasurableSet
    _ ≤ _ := volume_cubeRootPrefixSimplex_le k r hkr hs
  have hConst : IntegrableOn (fun _ : Fin (r + 1) → ℝ => B) K :=
    integrableOn_const (ne_top_of_le_ne_top ENNReal.ofReal_ne_top hVol)
  have hPoint : ∀ᵐ a ∂volume.restrict K, ‖weight a‖ ≤ B := (ae_restrict_mem hK).mono hBound
  have hInt : IntegrableOn weight K := hConst.mono' hWeight.aestronglyMeasurable hPoint
  calc
    _ ≤ ∫ _ in K, B := integral_mono_ae hInt hConst (hPoint.mono fun a ha => (le_abs_self (weight a)).trans ha)
    _ = (volume K).toReal * B := by rw [setIntegral_const, smul_eq_mul, measureReal_def]
    _ ≤ V * B := mul_le_mul_of_nonneg_right
      ((ENNReal.toReal_mono ENNReal.ofReal_ne_top hVol).trans_eq (ENNReal.toReal_ofReal hV)) hB
    _ = _ := mul_comm _ _

/-- Subtract coordinate-dependent floors before estimating the marked projection.
The Python certificate uses one common floor within each group. -/
theorem cubeRootGroupedPrefix_harmonic_le {k r : ℕ} (hkr : r + 1 ≤ k)
    {K : Set (Fin k → ℝ)} (hK : IsCompact K) (floors lower : Fin k → ℝ)
    (hLower : ∀ i, 0 < lower i) (hFloors : ∀ i, floors i ≤ lower i)
    (hBounds : ∀ θ ∈ K, ∀ i, lower i ≤ θ i)
    (hOrdered : ∀ θ ∈ K, Monotone (fun i => θ i - floors i)) (hSum : ∀ θ ∈ K, ∑ i, θ i = 1)
    (hs : 0 ≤ 1 - ∑ i, floors i) :
    (∫ a in (fun θ (i : Fin (r + 1)) => θ (Fin.castLE hkr i)) '' K, ∏ i, (a i)⁻¹) ≤
      (∏ i : Fin (r + 1), (lower (Fin.castLE hkr i))⁻¹) *
        ((1 - ∑ i, floors i) ^ (r + 1) * ((k - (r + 1)).factorial : ℝ) / ((r + 1).factorial * k.factorial)) := by
  let project (θ : Fin k → ℝ) (i : Fin (r + 1)) := θ (Fin.castLE hkr i)
  have hMeas : MeasurableSet (project '' K) :=
    (hK.image (continuous_pi fun i => continuous_apply (Fin.castLE hkr i))).measurableSet
  have hB : 0 ≤ ∏ i : Fin (r + 1), (lower (Fin.castLE hkr i))⁻¹ :=
    Finset.prod_nonneg (fun i _ => inv_nonneg.mpr (hLower _).le)
  refine cubeRootTranslatedPrefix_integral_le hkr hs hB hMeas (fun i => floors (Fin.castLE hkr i))
    (fun a => ∏ i, (a i)⁻¹) (Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).inv)) ?_ ?_
  · rintro _ ⟨θ, hθ, rfl⟩
    exact cubeRootPrefix_mem_of_ordered hkr (fun i => sub_nonneg.mpr ((hFloors i).trans (hBounds θ hθ i)))
      (hOrdered θ hθ) (by rw [Finset.sum_sub_distrib, hSum θ hθ])
  · rintro _ ⟨θ, hθ, rfl⟩
    have hCoordinate (i) : 0 < project θ i := (hLower _).trans_le (hBounds θ hθ _)
    rw [Real.norm_of_nonneg (Finset.prod_nonneg fun i _ => inv_nonneg.mpr (hCoordinate i).le)]
    exact Finset.prod_le_prod₀ (fun i _ => inv_nonneg.mpr (hCoordinate i).le)
      (fun i _ => inv_anti₀ (hLower _) (hBounds θ hθ _))

/-- The direct density version eliminates the last coordinate of the simplex. -/
theorem cubeRootGroupedDirect_harmonic_le {r : ℕ} {K : Set (Fin (r + 2) → ℝ)} (hK : IsCompact K)
    (floors lower : Fin (r + 2) → ℝ) (hLower : ∀ i, 0 < lower i) (hFloors : ∀ i, floors i ≤ lower i)
    (hBounds : ∀ θ ∈ K, ∀ i, lower i ≤ θ i)
    (hOrdered : ∀ θ ∈ K, Monotone (fun i => θ i - floors i)) (hSum : ∀ θ ∈ K, ∑ i, θ i = 1)
    (hs : 0 ≤ 1 - ∑ i, floors i) :
    (∫ a in (fun θ (i : Fin (r + 1)) => θ i.castSucc) '' K, (∏ i, (a i)⁻¹) * (1 - ∑ i, a i)⁻¹) ≤
      (∏ i, (lower i)⁻¹) * ((1 - ∑ i, floors i) ^ (r + 1) / ((r + 1).factorial * (r + 2).factorial)) := by
  let project (θ : Fin (r + 2) → ℝ) (i : Fin (r + 1)) := θ i.castSucc
  let W (a : Fin (r + 1) → ℝ) := (∏ i, (a i)⁻¹) * (1 - ∑ i, a i)⁻¹
  have hMeas : MeasurableSet (project '' K) :=
    (hK.image (continuous_pi fun i : Fin (r + 1) => continuous_apply i.castSucc)).measurableSet
  have hW : Measurable W :=
    (Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).inv)).mul
      ((measurable_const.sub (Finset.measurable_sum _ (fun i _ => measurable_pi_apply i))).inv)
  have hB : 0 ≤ ∏ i, (lower i)⁻¹ := Finset.prod_nonneg (fun i _ => inv_nonneg.mpr (hLower i).le)
  have hGap : r + 1 ≤ r + 2 := by omega
  have hShift : ∀ a ∈ project '' K, (fun i => a i - floors i.castSucc) ∈
      cubeRootPrefixSimplex (r + 2) r (1 - ∑ i, floors i) := by
    rintro _ ⟨θ, hθ, rfl⟩
    have hMem := cubeRootPrefix_mem_of_ordered hGap (y := fun i => θ i - floors i)
      (fun i => sub_nonneg.mpr ((hFloors i).trans (hBounds θ hθ i)))
      (hOrdered θ hθ) (by rw [Finset.sum_sub_distrib, hSum θ hθ])
    exact hMem
  have hNorm : ∀ a ∈ project '' K, ‖W a‖ ≤ ∏ i, (lower i)⁻¹ := by
    rintro _ ⟨θ, hθ, rfl⟩
    have hLast : 1 - ∑ i, project θ i = θ (Fin.last (r + 1)) := by
      have hSum' := hSum θ hθ
      rw [Fin.sum_univ_castSucc] at hSum'
      change 1 - ∑ i : Fin (r + 1), θ i.castSucc = _
      linarith only [hSum']
    have hCoord (i) : 0 < θ i := (hLower i).trans_le (hBounds θ hθ i)
    unfold W
    rw [hLast, ← Fin.prod_univ_castSucc (fun i => (θ i)⁻¹),
      Real.norm_of_nonneg (Finset.prod_nonneg fun i _ => inv_nonneg.mpr (hCoord i).le)]
    exact Finset.prod_le_prod₀ (fun i _ => inv_nonneg.mpr (hCoord i).le)
      (fun i _ => inv_anti₀ (hLower i) (hBounds θ hθ i))
  have hDim : (r + 2) - (r + 1) = 1 := by omega
  simpa only [hDim, Nat.factorial_one, Nat.cast_one, mul_one] using
    cubeRootTranslatedPrefix_integral_le hGap hs hB hMeas (fun i : Fin (r + 1) => floors i.castSucc) W hW hShift hNorm
/-- Seventeen rational cut points group rows by the ratio of compensation cost to direct cost. -/
private def cubeRoot31DensityRatioCuts : Fin 17 → ℕ × ℕ :=
  ![(1627722181, 101572019), (480462391, 27959767), (440696105, 21645173),
    (26914921, 1148975), (3409976, 117171), (4094273867, 112295030),
    (20184080025, 389126081), (912211, 12251), (135713707, 1284488),
    (87171073, 416344), (49879, 19), (157511, 44), (2385171, 325),
    (117400976082, 13448999), (32978369113, 2633320), (41277386, 2421), (185854097, 2238)]

/-- The group of a row from the rational certificate. Both inputs use the
same scale, so comparison with the cut ratios uses integer products. -/
def cubeRoot31DensityGroup (direct compensation : ℕ) : Fin 18 := by
  let cuts := (Finset.univ : Finset (Fin 17)).filter (fun i =>
    (cubeRoot31DensityRatioCuts i).1 * direct ≤ compensation * (cubeRoot31DensityRatioCuts i).2)
  exact ⟨cuts.card, by simpa using Nat.lt_succ_of_le (Finset.card_le_univ cuts)⟩
/-- Integer totals of the direct and compensation costs on each sign for one density group. -/
private structure CubeRootGroupedDensityUnits where
  positiveDirect : ℕ
  positiveCompensation : ℕ
  negativeDirect : ℕ
  negativeCompensation : ℕ

/-- The 1780 nonzero rows of the 31/200 computation grouped by successive
ranges of the ratio of compensated to direct density, in units of 10⁻¹². -/
private def cubeRoot31GroupedUnits : Fin 18 → CubeRootGroupedDensityUnits :=
  ![⟨95902636015, 1437432935807, 162808302147, 663317621382⟩,
    ⟨188336675, 3191758516, 193264045, 3116731361⟩,
    ⟨24816154088, 453934792510, 202296257, 3523785549⟩,
    ⟨37024526153, 792398291048, 846340086, 18061229058⟩,
    ⟨6383715278, 170385812003, 634779566, 15473619161⟩,
    ⟨103880151183, 3255243315325, 1234527443, 36083904444⟩,
    ⟨662279681, 28324191710, 2432984620, 114220312949⟩,
    ⟨4574766716, 289625611666, 50126939, 3324824271⟩,
    ⟨1448249605, 134246606089, 59605176, 4861776233⟩,
    ⟨74411864, 8975367234, 212021736, 24588529027⟩,
    ⟨44945040, 16010348126, 350248321, 753800837818⟩,
    ⟨182382615, 575359709638, 438433957, 1528313834305⟩,
    ⟨59809415, 225640757297, 551422580, 3271385719632⟩,
    ⟨411823418, 3076698886788, 157345763, 1274752739443⟩,
    ⟨25920039, 251634606154, 268502688, 3013894735509⟩,
    ⟨198272246, 2578753415805, 23574603, 364312282273⟩,
    ⟨59513531, 1155454157086, 71390301, 3131524936276⟩,
    ⟨1825758, 226048695207, 3361013, 1141938541918⟩]
/-- Inflated direct budget of one signed group in the integer normalization of the final comparison. -/
def cubeRoot31GroupedDirectUnits (part : RoughLogPart) (i : Fin 18) : ℕ :=
  10001 * match part with
  | .positive => (cubeRoot31GroupedUnits i).positiveDirect
  | .negative => (cubeRoot31GroupedUnits i).negativeDirect
/-- Inflated compensation budget of one signed group in the same integer normalization. -/
def cubeRoot31GroupedCompensationUnits (part : RoughLogPart) (i : Fin 18) : ℕ :=
  10001 * match part with
  | .positive => (cubeRoot31GroupedUnits i).positiveCompensation
  | .negative => (cubeRoot31GroupedUnits i).negativeCompensation

/-- The caps include a factor of 1.0001 for perturbations of the region weights. -/
def cubeRoot31GroupedDirectCap (part : RoughLogPart) (i : Fin 18) : ℝ :=
  (cubeRoot31GroupedDirectUnits part i : ℝ) / 10 ^ 16
/-- Convert a group's inflated compensation units to their real density cap. -/
def cubeRoot31GroupedCompensationCap (part : RoughLogPart) (i : Fin 18) : ℝ :=
  (cubeRoot31GroupedCompensationUnits part i : ℝ) / 10 ^ 16
/-- Sum over positive–negative group pairs the smaller of the two compensated integer costs. -/
private def cubeRoot31GroupedPairUnits : ℕ :=
  ∑ i : Fin 18, ∑ j : Fin 18,
    min (cubeRoot31GroupedCompensationUnits .positive i * cubeRoot31GroupedDirectUnits .negative j)
      (cubeRoot31GroupedDirectUnits .positive i * cubeRoot31GroupedCompensationUnits .negative j)
/-- Check the totals of the two direct budgets and the pairwise compensation budget in integer units. -/
private theorem cubeRoot31GroupedUnits_check :
    (∑ i, cubeRoot31GroupedDirectUnits .positive i) ≤ 27603972 * 10 ^ 8 ∧
      (∑ i, cubeRoot31GroupedDirectUnits .negative i) ≤ 17063853 * 10 ^ 8 ∧
      cubeRoot31GroupedPairUnits ≤ 23904097 * 10 ^ 24 := by
  decide +kernel
/-- Bound the sum of the inflated direct caps on each side by its numerical allowance. -/
private theorem sum_cubeRoot31GroupedDirectCap_le {part : RoughLogPart} {cap : ℕ}
    (h : (∑ i, cubeRoot31GroupedDirectUnits part i) ≤ cap * 10 ^ 8) :
    (∑ i, cubeRoot31GroupedDirectCap part i) ≤ (cap : ℝ) / 10 ^ 8 := by
  have hCast : ((∑ i, cubeRoot31GroupedDirectUnits part i : ℕ) : ℝ) ≤ (cap : ℝ) * 10 ^ 8 := by exact_mod_cast h
  simp only [cubeRoot31GroupedDirectCap, ← Finset.sum_div, ← Nat.cast_sum]
  apply (div_le_iff₀ (by positivity)).mpr
  convert hCast using 1
  ring
/-- The total paired compensation cost is at most the rational cross budget plus one ten-thousandth. -/
private theorem cubeRoot31GroupedPairCost_le :
    cubeRootPairCost (Finset.univ : Finset (Fin 18)) (Finset.univ : Finset (Fin 18))
      (cubeRoot31GroupedDirectCap .positive) (cubeRoot31GroupedCompensationCap .positive)
      (cubeRoot31GroupedDirectCap .negative) (cubeRoot31GroupedCompensationCap .negative) ≤
        (cubeRoot31RationalBudget.crossUpper : ℝ) + 1 / 10000 := by
  have hScale : (0 : ℝ) ≤ (10 ^ 16) * (10 ^ 16) := by positivity
  unfold cubeRootPairCost cubeRoot31GroupedDirectCap cubeRoot31GroupedCompensationCap
  simp_rw [div_mul_div_comm, min_div_div_right hScale, ← Nat.cast_mul, ← Nat.cast_min,
    ← Finset.sum_div, ← Nat.cast_sum]
  change (cubeRoot31GroupedPairUnits : ℝ) / (10 ^ 16 * 10 ^ 16) ≤ _
  have hCast : (cubeRoot31GroupedPairUnits : ℝ) ≤ 23904097 * 10 ^ 24 := by
    exact_mod_cast cubeRoot31GroupedUnits_check.2.2
  apply (div_le_iff₀ (by positivity)).mpr
  convert hCast using 1
  norm_num [cubeRoot31RationalBudget]

/-- The 31/200 numerical budget follows from the direct and compensated
density totals of the eighteen groups of certified regions. -/
theorem cubeRoot31_retention_le_of_groupedDensityCaps {ι κ : Type*}
    (positiveModes : Finset ι) (negativeModes : Finset κ) (groupPos : ι → Fin 18) (groupNeg : κ → Fin 18)
    (bPos dPos : ι → ℝ) (bNeg dNeg : κ → ℝ) {negativeLower loss : ℝ}
    (hBNeg : ∀ j ∈ negativeModes, 0 ≤ bNeg j) (hDNeg : ∀ j ∈ negativeModes, 0 ≤ dNeg j)
    (hPos : ∀ g, cubeRootGroupDensity positiveModes groupPos bPos g ≤ cubeRoot31GroupedDirectCap .positive g)
    (hPosComp : ∀ g, cubeRootGroupDensity positiveModes groupPos dPos g ≤ cubeRoot31GroupedCompensationCap .positive g)
    (hNeg : ∀ h, cubeRootGroupDensity negativeModes groupNeg bNeg h ≤ cubeRoot31GroupedDirectCap .negative h)
    (hNegComp : ∀ h, cubeRootGroupDensity negativeModes groupNeg dNeg h ≤ cubeRoot31GroupedCompensationCap .negative h)
    (hLower : (cubeRoot31RationalBudget.negativeLower : ℝ) - 1 / 10000 ≤ negativeLower)
    (hLoss : loss ≤ 1 / 1000) :
    CubeRootCase.retention .saving31Over200 ≤
      cubeRootRetention positiveModes negativeModes bPos dPos bNeg dNeg negativeLower - loss := by
  refine cubeRoot31_retention_le_of_approx positiveModes negativeModes bPos dPos bNeg dNeg ?_
    (Finset.sum_nonneg hBNeg) ?_ ?_ hLower hLoss
  · rw [← sum_cubeRootGroupDensity positiveModes groupPos bPos]
    refine (Finset.sum_le_sum (fun g _ => hPos g)).trans ?_
    convert sum_cubeRoot31GroupedDirectCap_le cubeRoot31GroupedUnits_check.1 using 1
    norm_num [cubeRoot31RationalBudget]
  · rw [← sum_cubeRootGroupDensity negativeModes groupNeg bNeg]
    refine (Finset.sum_le_sum (fun h _ => hNeg h)).trans ?_
    convert sum_cubeRoot31GroupedDirectCap_le cubeRoot31GroupedUnits_check.2.1 using 1
    norm_num [cubeRoot31RationalBudget]
  refine (cubeRootPairCost_le_grouped positiveModes negativeModes groupPos groupNeg bPos dPos bNeg dNeg).trans ?_
  refine le_trans ?_ cubeRoot31GroupedPairCost_le
  refine Finset.sum_le_sum (fun g _ => Finset.sum_le_sum (fun h _ => min_le_min ?_ ?_))
  · exact mul_le_mul (hPosComp g) (hNeg h)
      (Finset.sum_nonneg (fun j hj => hBNeg j (Finset.mem_filter.mp hj).1)) (by unfold cubeRoot31GroupedCompensationCap; positivity)
  · exact mul_le_mul (hPos g) (hNegComp h)
      (Finset.sum_nonneg (fun j hj => hDNeg j (Finset.mem_filter.mp hj).1)) (by unfold cubeRoot31GroupedDirectCap; positivity)

end LeanGoldbach
