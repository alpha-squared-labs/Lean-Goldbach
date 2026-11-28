/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.RoughLogSieve

/-! The mode-by-mode continuous compensation and retention bound in (DLV-E58). -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- Choose the compensated side using the two certified product costs. -/
def cubeRootModePairProduct {R : Type*} [Mul R] (bPos dPos bNeg dNeg : ℝ)
    (positive posCompensation negative negCompensation : R) : R :=
  if dPos * bNeg ≤ bPos * dNeg then posCompensation * negative else positive * negCompensation
/-- Evaluating the selected cross product on the budget values gives the smaller of the two available compensation costs. -/
theorem cubeRootModePairProduct_eq_min (bPos dPos bNeg dNeg : ℝ) :
    cubeRootModePairProduct bPos dPos bNeg dNeg bPos dPos bNeg dNeg =
      min (dPos * bNeg) (bPos * dNeg) := by
  unfold cubeRootModePairProduct
  split_ifs with h
  · exact (min_eq_left h).symm
  · exact (min_eq_right (le_of_not_ge h)).symm

/-- Sum the selected products over the positive and negative modes. -/
def cubeRootPairedCompensation {ι κ R : Type*} [AddCommMonoid R] [Mul R]
    (positiveModes : Finset ι) (negativeModes : Finset κ) (bPos dPos : ι → ℝ) (bNeg dNeg : κ → ℝ)
    (positive posCompensation : ι → R) (negative negCompensation : κ → R) : R :=
  ∑ i ∈ positiveModes, ∑ j ∈ negativeModes,
    cubeRootModePairProduct (bPos i) (dPos i) (bNeg j) (dNeg j)
      (positive i) (posCompensation i) (negative j) (negCompensation j)

/-- The certified continuous cost of the selected products. -/
def cubeRootPairCost {ι κ : Type*} (positiveModes : Finset ι) (negativeModes : Finset κ)
    (bPos dPos : ι → ℝ) (bNeg dNeg : κ → ℝ) : ℝ :=
  ∑ i ∈ positiveModes, ∑ j ∈ negativeModes, min (dPos i * bNeg j) (bPos i * dNeg j)
/-- The selected compensation terms cover the product of the total positive and negative mode contributions. -/
theorem cubeRootPairedCompensation_covers {ι κ : Type*} {positiveModes : Finset ι} {negativeModes : Finset κ}
    (bPos dPos : ι → ℝ) (bNeg dNeg : κ → ℝ)
    {positive posCompensation : ι → ℝ} {negative negCompensation : κ → ℝ}
    (hPos : ∀ i ∈ positiveModes, 0 ≤ positive i ∧ positive i ≤ posCompensation i)
    (hNeg : ∀ j ∈ negativeModes, 0 ≤ negative j ∧ negative j ≤ negCompensation j) :
    (∑ i ∈ positiveModes, positive i) * (∑ j ∈ negativeModes, negative j) ≤
      cubeRootPairedCompensation positiveModes negativeModes bPos dPos bNeg dNeg
        positive posCompensation negative negCompensation := by
  unfold cubeRootPairedCompensation
  rw [Finset.sum_mul]
  refine Finset.sum_le_sum fun i hi => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun j hj => ?_
  unfold cubeRootModePairProduct
  split_ifs
  · exact mul_le_mul_of_nonneg_right (hPos i hi).2 (hNeg j hj).1
  · exact mul_le_mul_of_nonneg_left (hNeg j hj).2 (hPos i hi).1

/-- The retention in (DLV-E58). The lower bound on the negative density enters the
upper bound on the signed comparison. -/
def cubeRootRetention {ι κ : Type*} (positiveModes : Finset ι) (negativeModes : Finset κ)
    (bPos dPos : ι → ℝ) (bNeg dNeg : κ → ℝ) (negativeLower : ℝ) : ℝ :=
  1 - max ((∑ i ∈ positiveModes, bPos i) - negativeLower) (∑ j ∈ negativeModes, bNeg j) ^ 2 -
    2 * cubeRootPairCost positiveModes negativeModes bPos dPos bNeg dNeg

/-- The continuous main term of \(F^2-T^2-2C_{\times}\). -/
def cubeRootSignedConvolution (x : Scale) (signed : ℝ → ℝ) (compensation : ℝ → ℝ → ℝ) (n : ℝ) : ℝ :=
  ∫ u, dampedPositiveDensity x u * dampedPositiveDensity x (n - u) -
    signed u * signed (n - u) - 2 * compensation u (n - u)

/-- The central density budget only needs to hold when both addends are at least
`L`. A bound for the comparison at the two ends costs at most `2 * loss * L`. -/
theorem cubeRootSignedConvolution_lower_of_central (x : Scale) {n L retained loss : ℝ}
    {signed : ℝ → ℝ} {compensation : ℝ → ℝ → ℝ}
    (hn : 0 ≤ n) (hL : 0 ≤ L) (hLoss : 0 ≤ loss)
    (hSigned : Integrable (fun u => signed u * signed (n - u)))
    (hCross : Integrable (fun u => compensation u (n - u)))
    (hGlobal : ∀ᵐ u : ℝ, signed u * signed (n - u) + 2 * compensation u (n - u) ≤
      (1 - retained + loss) * (dampedPositiveDensity x u * dampedPositiveDensity x (n - u)))
    (hCentral : ∀ᵐ u : ℝ, u ∈ Set.Icc L (n - L) →
      signed u * signed (n - u) + 2 * compensation u (n - u) ≤
        (1 - retained) * (dampedPositiveDensity x u * dampedPositiveDensity x (n - u))) :
    retained * (n * x.damping n) - 2 * loss * L ≤ cubeRootSignedConvolution x signed compensation n := by
  let base (u : ℝ) := dampedPositiveDensity x u * dampedPositiveDensity x (n - u)
  let left := (Set.Ioo (0 : ℝ) L).indicator (fun _ => (1 : ℝ))
  let right := (Set.Ioo (n - L) n).indicator (fun _ => (1 : ℝ))
  have hBase : Integrable base := integrable_dampedPositiveDensity_mul x n
  have hIndicator (a b : ℝ) : Integrable ((Set.Ioo a b).indicator fun _ => (1 : ℝ)) :=
    (integrable_indicator_iff measurableSet_Ioo).mpr (integrableOn_const (by simp [Real.volume_Ioo]))
  have hIntegral (a b : ℝ) (hab : a ≤ b) :
      (∫ u, (Set.Ioo a b).indicator (fun _ => (1 : ℝ)) u) = b - a := by
    rw [integral_indicator measurableSet_Ioo, setIntegral_const, measureReal_def, Real.volume_Ioo,
      ENNReal.toReal_ofReal (sub_nonneg.mpr hab), smul_eq_mul, mul_one]
  have hLeft : Integrable left := hIndicator 0 L
  have hRight : Integrable right := hIndicator (n - L) n
  have hBase₁ (u : ℝ) : base u ≤ 1 := calc
    base u ≤ 1 * dampedPositiveDensity x (n - u) :=
      mul_le_mul_of_nonneg_right (dampedPositiveDensity_le_one x u) (dampedPositiveDensity_nonneg x _)
    _ ≤ 1 := by simpa only [one_mul] using dampedPositiveDensity_le_one x (n - u)
  have hLeft₀ (u : ℝ) : 0 ≤ left u := Set.indicator_nonneg (fun _ _ => zero_le_one) _
  have hRight₀ (u : ℝ) : 0 ≤ right u := Set.indicator_nonneg (fun _ _ => zero_le_one) _
  unfold cubeRootSignedConvolution
  calc
    _ = ∫ u, retained * base u - loss * (left u + right u) := by
      rw [integral_sub (f := fun u => retained * base u) (g := fun u => loss * (left u + right u))
        (hBase.const_mul _) ((hLeft.add hRight).const_mul _), integral_const_mul,
        integral_const_mul, integral_add (f := left) (g := right) hLeft hRight,
        show (∫ u, base u) = n * x.damping n from dampedPositiveDensity_convolution x hn]
      dsimp only [left, right]
      rw [hIntegral 0 L hL, hIntegral (n - L) n (by linarith)]
      ring
    _ ≤ _ := by
      refine integral_mono_ae ((hBase.const_mul _).sub ((hLeft.add hRight).const_mul _))
        ((hBase.sub hSigned).sub (hCross.const_mul 2)) ?_
      filter_upwards [hGlobal, hCentral] with u hG hC
      change retained * base u - loss * (left u + right u) ≤
        base u - signed u * signed (n - u) - 2 * compensation u (n - u)
      have hTail₀ := mul_nonneg hLoss (add_nonneg (hLeft₀ u) (hRight₀ u))
      by_cases hCore : u ∈ Set.Icc L (n - L)
      · linarith only [show signed u * signed (n - u) + 2 * compensation u (n - u) ≤
          (1 - retained) * base u from hC hCore, hTail₀]
      · change signed u * signed (n - u) + 2 * compensation u (n - u) ≤
          (1 - retained + loss) * base u at hG
        have hTail : base u ≤ left u + right u := by
          by_cases hu : u ∈ Set.Ioo 0 n
          · by_cases hl : L ≤ u
            · have hr : n - L < u := lt_of_not_ge fun h => hCore ⟨hl, h⟩
              have hR : right u = 1 := Set.indicator_of_mem (show u ∈ Set.Ioo (n - L) n from ⟨hr, hu.2⟩) _
              linarith only [hBase₁ u, hLeft₀ u, hR]
            · have hL' : left u = 1 :=
                Set.indicator_of_mem (show u ∈ Set.Ioo 0 L from ⟨hu.1, lt_of_not_ge hl⟩) _
              linarith only [hBase₁ u, hRight₀ u, hL']
          · have hZero : base u = 0 := by
              unfold base
              rw [congrFun (dampedPositiveDensity_mul_eq_indicator x n) u, Set.indicator_of_notMem hu]
            rw [hZero]
            exact add_nonneg (hLeft₀ u) (hRight₀ u)
        have hPay := mul_le_mul_of_nonneg_left hTail hLoss
        linarith only [hG, hPay]

/-- A nonnegative mode density dominated almost everywhere by a multiple of the base density. -/
structure CubeRootModeDensityBound (x : Scale) (density : ℝ → ℝ) (bound : ℝ) : Prop where
  measurable : Measurable density
  bound_ae : ∀ᵐ u ∂volume, 0 ≤ density u ∧ density u ≤ bound * dampedPositiveDensity x u
/-- A mode-density bound gives absolute domination by the damped positive density almost everywhere. -/
private theorem CubeRootModeDensityBound.abs_bound {x : Scale} {density : ℝ → ℝ} {bound : ℝ}
    (h : CubeRootModeDensityBound x density bound) :
    ∀ᵐ u ∂volume, |density u| ≤ bound * dampedPositiveDensity x u :=
  h.bound_ae.mono fun _ hu => by simpa only [abs_of_nonneg hu.1] using hu.2

/-- Summing the direct mode bounds and subtracting the negative density gives the
signed interval of (DLV-E58). -/
theorem cubeRootSignedDensity_bounds_of_modes {ι κ : Type*} (x : Scale)
    (positiveModes : Finset ι) (negativeModes : Finset κ)
    {bPos : ι → ℝ} {bNeg : κ → ℝ} {negativeLower : ℝ}
    {positive : ι → ℝ → ℝ} {negative : κ → ℝ → ℝ}
    (hPos : ∀ i ∈ positiveModes, CubeRootModeDensityBound x (positive i) (bPos i))
    (hNeg : ∀ j ∈ negativeModes, CubeRootModeDensityBound x (negative j) (bNeg j))
    (hNegLower : ∀ᵐ u ∂volume, negativeLower * dampedPositiveDensity x u ≤ ∑ j ∈ negativeModes, negative j u) :
    Measurable (fun u => (∑ i ∈ positiveModes, positive i u) - ∑ j ∈ negativeModes, negative j u) ∧
    (∀ᵐ u ∂volume,
      -(∑ j ∈ negativeModes, bNeg j) * dampedPositiveDensity x u ≤
        (∑ i ∈ positiveModes, positive i u) - ∑ j ∈ negativeModes, negative j u ∧
      (∑ i ∈ positiveModes, positive i u) - (∑ j ∈ negativeModes, negative j u) ≤
        ((∑ i ∈ positiveModes, bPos i) - negativeLower) * dampedPositiveDensity x u) := by
  refine ⟨(Finset.measurable_sum _ (fun i hi => (hPos i hi).measurable)).sub
    (Finset.measurable_sum _ (fun j hj => (hNeg j hj).measurable)), ?_⟩
  have hPosAE := positiveModes.eventually_all.mpr (fun i hi => (hPos i hi).bound_ae)
  have hNegAE := negativeModes.eventually_all.mpr (fun j hj => (hNeg j hj).bound_ae)
  filter_upwards [hPosAE, hNegAE, hNegLower] with u hp hs hLower
  have hPosNonneg : 0 ≤ ∑ i ∈ positiveModes, positive i u :=
    Finset.sum_nonneg (fun i hi => (hp i hi).1)
  have hPosUpper : (∑ i ∈ positiveModes, positive i u) ≤
      (∑ i ∈ positiveModes, bPos i) * dampedPositiveDensity x u := by
    rw [Finset.sum_mul]
    exact Finset.sum_le_sum (fun i hi => (hp i hi).2)
  have hNegUpper : (∑ j ∈ negativeModes, negative j u) ≤
      (∑ j ∈ negativeModes, bNeg j) * dampedPositiveDensity x u := by
    rw [Finset.sum_mul]
    exact Finset.sum_le_sum (fun j hj => (hs j hj).2)
  exact ⟨by linarith only [hPosNonneg, hNegUpper], by linarith only [hPosUpper, hLower]⟩
/-- Coordinatewise absolute bounds multiply to give the corresponding two-variable density bound. -/
private theorem abs_product_le {a b baseLeft baseRight leftBound rightBound : ℝ}
    (ha : |a| ≤ leftBound * baseLeft) (hb : |b| ≤ rightBound * baseRight) :
    |a * b| ≤ (leftBound * rightBound) * (baseLeft * baseRight) := by
  calc
    _ = |a| * |b| := abs_mul a b
    _ ≤ (leftBound * baseLeft) * (rightBound * baseRight) :=
      mul_le_mul ha hb (abs_nonneg _) ((abs_nonneg _).trans ha)
    _ = _ := by ring
/-- Bound the selected cross product by the cheaper of the two direct-times-compensated budget products. -/
theorem cubeRootModePairProduct_abs_le {bPos dPos bNeg dNeg baseLeft baseRight : ℝ}
    {positive posCompensation negative negCompensation : ℝ}
    (hPos : |positive| ≤ bPos * baseLeft) (hPosComp : |posCompensation| ≤ dPos * baseLeft)
    (hNeg : |negative| ≤ bNeg * baseRight) (hNegComp : |negCompensation| ≤ dNeg * baseRight) :
    |cubeRootModePairProduct bPos dPos bNeg dNeg positive posCompensation negative negCompensation| ≤
      min (dPos * bNeg) (bPos * dNeg) * (baseLeft * baseRight) := by
  unfold cubeRootModePairProduct
  split_ifs with h
  · rw [min_eq_left h]
    exact abs_product_le hPosComp hNeg
  · rw [min_eq_right (le_of_not_ge h)]
    exact abs_product_le hPos hNegComp
/-- The product of one density with the other reflected about the centre is integrable under the stated envelope bounds. -/
private theorem integrable_reflectedDensityProduct (x : Scale) (n : ℝ)
    {f g : ℝ → ℝ} {a b : ℝ} (hfM : Measurable f) (hgM : Measurable g)
    (hf : ∀ᵐ u ∂volume, |f u| ≤ a * dampedPositiveDensity x u)
    (hg : ∀ᵐ v ∂volume, |g v| ≤ b * dampedPositiveDensity x v) :
    Integrable (fun u => f u * g (n - u)) := by
  have hBase := (integrable_dampedPositiveDensity_mul x n).const_mul (a * b)
  have hReflect := ((volume : Measure ℝ).measurePreserving_sub_left n).quasiMeasurePreserving
  refine hBase.mono' (hfM.mul (hgM.comp (measurable_const.sub measurable_id))).aestronglyMeasurable ?_
  filter_upwards [hf, hReflect.ae hg] with u hu hv
  rw [Real.norm_eq_abs]
  exact abs_product_le hu hv

/-- The (DLV-E58) lower bound from the signed density interval and the individual
mode and compensation bounds. The auxiliary densities are evaluated at the two reflected addends. -/
theorem cubeRootSignedConvolution_lower_of_ae_modeBounds {ι κ : Type*} (x : Scale)
    (positiveModes : Finset ι) (negativeModes : Finset κ)
    (bPos dPos : ι → ℝ) (bNeg dNeg : κ → ℝ) {negativeLower n : ℝ} (hn : 0 ≤ n)
    {signed : ℝ → ℝ} {positive posCompensation : ι → ℝ → ℝ} {negative negCompensation : κ → ℝ → ℝ}
    (hSignedM : Measurable signed)
    (hSigned : ∀ᵐ u ∂volume, -(∑ j ∈ negativeModes, bNeg j) * dampedPositiveDensity x u ≤ signed u ∧
      signed u ≤ ((∑ i ∈ positiveModes, bPos i) - negativeLower) * dampedPositiveDensity x u)
    (hPos : ∀ i ∈ positiveModes, CubeRootModeDensityBound x (positive i) (bPos i))
    (hPosComp : ∀ i ∈ positiveModes, CubeRootModeDensityBound x (posCompensation i) (dPos i))
    (hNeg : ∀ j ∈ negativeModes, CubeRootModeDensityBound x (negative j) (bNeg j))
    (hNegComp : ∀ j ∈ negativeModes, CubeRootModeDensityBound x (negCompensation j) (dNeg j)) :
    cubeRootRetention positiveModes negativeModes bPos dPos bNeg dNeg negativeLower * (n * x.damping n) ≤
      cubeRootSignedConvolution x signed (fun u v =>
        cubeRootPairedCompensation positiveModes negativeModes bPos dPos bNeg dNeg
          (fun i => positive i u) (fun i => posCompensation i u)
          (fun j => negative j v) (fun j => negCompensation j v)) n := by
  let signedBound : ℝ := max ((∑ i ∈ positiveModes, bPos i) - negativeLower) (∑ j ∈ negativeModes, bNeg j)
  let cost : ℝ := cubeRootPairCost positiveModes negativeModes bPos dPos bNeg dNeg
  let base (u : ℝ) := dampedPositiveDensity x u * dampedPositiveDensity x (n - u)
  let cross (u : ℝ) := cubeRootPairedCompensation positiveModes negativeModes bPos dPos bNeg dNeg
    (fun i => positive i u) (fun i => posCompensation i u)
    (fun j => negative j (n - u)) (fun j => negCompensation j (n - u))
  have hSignedAbs : ∀ᵐ u ∂volume, |signed u| ≤ signedBound * dampedPositiveDensity x u := by
    filter_upwards [hSigned] with u hu
    have hBase := dampedPositiveDensity_nonneg x u
    apply abs_le.mpr
    constructor
    · have h := mul_le_mul_of_nonneg_right (le_max_right
        ((∑ i ∈ positiveModes, bPos i) - negativeLower) (∑ j ∈ negativeModes, bNeg j)) hBase
      linarith only [hu.1, h]
    · exact hu.2.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) hBase)
  have hSignedInt := integrable_reflectedDensityProduct x n hSignedM hSignedM hSignedAbs hSignedAbs
  have hCrossInt : Integrable cross := by
    unfold cross cubeRootPairedCompensation
    refine integrable_finsetSum _ (fun i hi => integrable_finsetSum _ (fun j hj => ?_))
    unfold cubeRootModePairProduct
    split_ifs
    · exact integrable_reflectedDensityProduct x n (hPosComp i hi).measurable (hNeg j hj).measurable
        (hPosComp i hi).abs_bound (hNeg j hj).abs_bound
    · exact integrable_reflectedDensityProduct x n (hPos i hi).measurable (hNegComp j hj).measurable
        (hPos i hi).abs_bound (hNegComp j hj).abs_bound
  have hPosAbs : ∀ᵐ u ∂volume, ∀ i ∈ positiveModes, |positive i u| ≤ bPos i * dampedPositiveDensity x u :=
    positiveModes.eventually_all.mpr (fun i hi => (hPos i hi).abs_bound)
  have hPosCompAbs : ∀ᵐ u ∂volume, ∀ i ∈ positiveModes,
      |posCompensation i u| ≤ dPos i * dampedPositiveDensity x u :=
    positiveModes.eventually_all.mpr (fun i hi => (hPosComp i hi).abs_bound)
  have hNegAbs : ∀ᵐ v ∂volume, ∀ j ∈ negativeModes, |negative j v| ≤ bNeg j * dampedPositiveDensity x v :=
    negativeModes.eventually_all.mpr (fun j hj => (hNeg j hj).abs_bound)
  have hNegCompAbs : ∀ᵐ v ∂volume, ∀ j ∈ negativeModes,
      |negCompensation j v| ≤ dNeg j * dampedPositiveDensity x v :=
    negativeModes.eventually_all.mpr (fun j hj => (hNegComp j hj).abs_bound)
  have hReflect := ((volume : Measure ℝ).measurePreserving_sub_left n).quasiMeasurePreserving
  have hBaseInt := integrable_dampedPositiveDensity_mul x n
  change (1 - signedBound ^ 2 - 2 * cost) * (n * x.damping n) ≤
    ∫ u, base u - signed u * signed (n - u) - 2 * cross u
  calc
    _ = ∫ u, (1 - signedBound ^ 2 - 2 * cost) * base u := by
      rw [integral_const_mul, dampedPositiveDensity_convolution x hn]
    _ ≤ _ := by
      refine integral_mono_ae (hBaseInt.const_mul _)
        ((hBaseInt.sub hSignedInt).sub (hCrossInt.const_mul 2)) ?_
      filter_upwards [hSignedAbs, hReflect.ae hSignedAbs, hPosAbs, hPosCompAbs,
        hReflect.ae hNegAbs, hReflect.ae hNegCompAbs] with u hTu hTv hPu hDu hSv hEv
      have hSquare : signed u * signed (n - u) ≤ signedBound ^ 2 * base u :=
        (le_abs_self _).trans (by simpa only [pow_two, base] using abs_product_le hTu hTv)
      have hCross : cross u ≤ cost * base u := by
        unfold cross cubeRootPairedCompensation cost cubeRootPairCost
        simp only [Finset.sum_mul]
        refine Finset.sum_le_sum fun i hi => Finset.sum_le_sum fun j hj => ?_
        exact (le_abs_self _).trans (cubeRootModePairProduct_abs_le (hPu i hi) (hDu i hi) (hSv j hj) (hEv j hj))
      linarith only [hSquare, hCross]

end LeanGoldbach
