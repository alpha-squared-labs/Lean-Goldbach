/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcBoxMellin
import LeanGoldbach.CubeRootArcLayers

/-! The Mellin expansion of the actual discrete and mixed gcd layers. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped ENNReal SchwartzMap

namespace LeanGoldbach
/-- A box weight vanishes above the product cutoff and factors on the dyadic domain into a radial weight and a Schwartz function of log coordinates. -/
structure CubeRootBoxWeight {k : ℕ} (x : Scale) (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (w : (Fin k → ℝ) → ℝ) : Prop where
  zero_of_product_lt : ∀ t, x.X * x.log ^ 2 < ∏ i, t i → w t = 0
  eq_on_range : ∀ t : Fin k → ℝ, (∀ i, t i ∈ Set.Icc 1 (x.X * x.log ^ 2)) →
    (w t : ℂ) = ((Real.log (∏ i, t i) * x.damping (∏ i, t i) *
      roughProductWindow x (∏ i, t i) : ℝ) : ℂ) *
      g (WithLp.toLp 2 (fun i => roughAtomScale x (t i)))
/-- Write the real dyadic tuple window cast to the complex numbers as a product of complex coordinate cutoffs. -/
private theorem complex_cubeRootDyadicWeight {k : ℕ} (r : Fin k → ℕ) (t : Fin k → ℝ) :
    (cubeRootDyadicWeight r t : ℂ) = ∏ i, smoothDyadicBox (t i / (2 : ℝ) ^ r i) := by
  simp only [cubeRootDyadicWeight, Complex.ofReal_prod, smoothDyadicBox, Complex.ofReal_re]
/-- Discrete Mellin factor for the ith coordinate of a specified prime-power box and gcd layer. -/
def cubeRootBoxDiscreteMellin (x : Scale) (q : ℕ) {k : ℕ} (cutoff : Fin k → ℝ)
    (j r g : Fin k → ℕ) (χ : DirichletCharacter ℂ (q / ∏ i, g i)) (i : Fin k) : ℝ → ℂ :=
  cubeRootLayerDiscreteMellin χ x (q / roughGcdPrefix g i) (j i) (g i) ((2 : ℝ) ^ r i) (cutoff i)
    smoothDyadicBox
/-- Continuous Mellin factor for the ith coordinate with that box's dyadic scale and cutoff. -/
def cubeRootBoxContinuousMellin (x : Scale) {k : ℕ} (cutoff : Fin k → ℝ)
    (j r g : Fin k → ℕ) (i : Fin k) : ℝ → ℂ :=
  cubeRootLayerContinuousMellin x (j i) (g i) ((2 : ℝ) ^ r i) (cutoff i) smoothDyadicBox
/-- The corresponding discrete factor with its principal-character continuous part removed. -/
def cubeRootBoxCenteredMellin (x : Scale) (q : ℕ) {k : ℕ} (cutoff : Fin k → ℝ)
    (j r g : Fin k → ℕ) [NeZero (q / ∏ i, g i)]
    (χ : DirichletCharacter ℂ (q / ∏ i, g i)) (i : Fin k) : ℝ → ℂ :=
  cubeRootLayerCenteredMellin χ x (q / roughGcdPrefix g i) (j i) (g i) ((2 : ℝ) ^ r i) (cutoff i)
    smoothDyadicBox
/-- Use the continuous Mellin factor on the chosen subset of coordinates and the discrete factor elsewhere. -/
def cubeRootBoxMixedMellin (x : Scale) (q : ℕ) {k : ℕ} (cutoff : Fin k → ℝ)
    (j r g : Fin k → ℕ) (χ : DirichletCharacter ℂ (q / ∏ i, g i))
    (J : Finset (Fin k)) (i : Fin k) : ℝ → ℂ :=
  if i ∈ J then cubeRootBoxContinuousMellin x cutoff j r g i else cubeRootBoxDiscreteMellin x q cutoff j r g χ i
/-- Assign ordinary smooth dyadic weights on continuous coordinates and character-weighted cutoffs on the discrete coordinates. -/
private def cubeRootBoxMixedWeight {q k : ℕ} (r g : Fin k → ℕ) (J : Finset (Fin k))
    (χ : DirichletCharacter ℂ (q / ∏ i, g i)) (i : Fin k) : ℝ → ℂ :=
  if i ∈ J then smoothDyadicBox else cubeRootLayerAtomWeight χ (g i) ((2 : ℝ) ^ r i) smoothDyadicBox
/-- Transform an integral with mixed discrete and continuous coordinate measures into a separated Mellin box. -/
private theorem integral_cubeRootBoxMixed_eq_mellin (x : Scale) (q : ℕ) {k : ℕ}
    (cutoff : Fin k → ℝ) (hCut : ∀ i, 1 < cutoff i) (j r g : Fin k → ℕ)
    (χ : DirichletCharacter ℂ (q / ∏ i, g i)) (J : Finset (Fin k)) (i₀ : Fin k)
    (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (w : (Fin k → ℝ) → ℝ) (hw : CubeRootBoxWeight x G w) (β : ℝ) :
    (∫ t : Fin k → ℝ, (w t : ℂ) * (∏ i, cubeRootBoxMixedWeight r g J χ i (t i / (2 : ℝ) ^ r i)) *
      e (β * ∏ i, t i) ∂Measure.pi (cubeRootTupleMixedCoordinate x q cutoff j g J)) =
      cubeRootBoxMellinTransform x (fun i => (2 : ℝ) ^ r i) i₀ G
        (cubeRootBoxMixedMellin x q cutoff j r g χ J) β := by
  let ν := cubeRootTupleMixedCoordinate x q cutoff j g J
  let _ (i : Fin k) := finite_cubeRootTupleMixedCoordinate x q cutoff j g J i (hCut i)
  let Y (i : Fin k) : ℝ := (2 : ℝ) ^ r i
  let B := cubeRootBoxMixedWeight r g J χ
  obtain ⟨bounds, hD⟩ := smoothDyadicBox_has_bounds
  have hY (i : Fin k) : 1 ≤ Y i := one_le_pow₀ (by norm_num)
  have hA (i : Fin k) : Measurable (B i) := by
    by_cases hi : i ∈ J
    · simpa only [B, cubeRootBoxMixedWeight, hi, ite_true] using hD.1.continuous.measurable
    · simp only [B, cubeRootBoxMixedWeight, hi, ite_false]
      exact measurable_cubeRootLayerAtomWeight χ _ _ hD.1.continuous.measurable
  have hB (i : Fin k) (u : ℝ) : ‖B i u‖ ≤ ‖smoothDyadicBox u‖ := by
    by_cases hi : i ∈ J
    · simp [B, cubeRootBoxMixedWeight, hi]
    · simpa only [B, cubeRootBoxMixedWeight, hi, ite_false] using
        norm_cubeRootLayerAtomWeight_le χ (g i) (Y i) smoothDyadicBox u
  have hI (i : Fin k) : Integrable (B i) (cubeRootScaleCoordinate (ν i) (Y i)) := by
    let _ := finite_cubeRootScaleCoordinate (ν i) (Y i)
    refine Integrable.of_bound (hA i).aestronglyMeasurable (bounds 0) (Eventually.of_forall fun u => ?_)
    exact (hB i u).trans (by simpa only [iteratedDeriv_zero] using hD.2.2 0 u)
  have hOut (i : Fin k) (u : ℝ) (hu : u ∉ Set.Icc (1 / 2 : ℝ) 2) : B i u = 0 := by
    have h := hB i u
    rwa [hD.2.1 u hu, norm_zero, norm_le_zero_iff] at h
  rw [integral_cubeRootWeightedBox_eq_mellinTransform x ν Y hY i₀
    (ae_one_le_cubeRootTupleMixedCoordinate x q cutoff j g J) B hA hI hOut G w
    hw.zero_of_product_lt hw.eq_on_range]
  congr 1
  funext i t
  by_cases hi : i ∈ J
  · by_cases hJ : j i = 1 ∧ g i = 1
    · simp only [ν, cubeRootTupleMixedCoordinate, hi, hJ, B, cubeRootBoxMixedWeight, ite_true,
        cubeRootBoxMixedMellin, cubeRootBoxContinuousMellin, cubeRootLayerContinuousMellin, Y,
        and_self]
    · simp [ν, cubeRootTupleMixedCoordinate, hi, hJ, cubeRootBoxMixedMellin, cubeRootBoxContinuousMellin,
        cubeRootLayerContinuousMellin, mellinBoxCoordinate, cubeRootScaleCoordinate]
  · simp only [ν, cubeRootTupleMixedCoordinate, hi, B, cubeRootBoxMixedWeight, ite_false,
      cubeRootBoxMixedMellin, cubeRootBoxDiscreteMellin, cubeRootLayerDiscreteMellin, Y]
/-- Under the principal character the mixed coordinate weight equals the ordinary dyadic cutoff almost everywhere. -/
private theorem ae_cubeRootBoxMixed_principal_weight (x : Scale) (q : ℕ) {k : ℕ}
    (cutoff : Fin k → ℝ) (j r g : Fin k → ℕ) (hg : g ∈ roughGcdLayers q k)
    [NeZero (q / ∏ i, g i)] (J : Finset (Fin k)) (i : Fin k) :
    ∀ᵐ u ∂cubeRootTupleMixedCoordinate x q cutoff j g J i,
      cubeRootBoxMixedWeight r g J (1 : DirichletCharacter ℂ (q / ∏ i, g i)) i (u / (2 : ℝ) ^ r i) =
        smoothDyadicBox (u / (2 : ℝ) ^ r i) := by
  by_cases hi : i ∈ J
  · exact Eventually.of_forall (fun u => by simp [cubeRootBoxMixedWeight, hi])
  by_cases hg₁ : g i = 1
  · simp only [cubeRootTupleMixedCoordinate, hi, ite_false, cubeRootDiscreteCoordinate, ae_finsetSum_measure_iff]
    intro a ha
    refine Measure.ae_smul_measure ?_ _
    rw [ae_dirac_eq, Filter.eventually_pure]
    have hC : (a ^ j i).Coprime (q / roughGcdPrefix g i) := (Finset.mem_filter.mp ha).2.trans hg₁
    have hQ := hC.coprime_dvd_right (roughGcdLayer_reduced_dvd_coordinate hg i)
    have hUnit := (ZMod.isUnit_iff_coprime _ _).mpr hQ
    have hOne : (1 : DirichletCharacter ℂ (q / ∏ i, g i)) ((a ^ j i : ℕ) : ZMod (q / ∏ i, g i)) = 1 := by
      rw [← hUnit.unit_spec]
      exact MulChar.one_apply_coe _
    have hY : ((2 : ℝ) ^ r i) ≠ 0 := by positivity
    have hZ : (2 : ℝ) ^ r i * (((a ^ j i : ℕ) : ℝ) / (2 : ℝ) ^ r i) = ((a ^ j i : ℕ) : ℝ) := by field_simp
    simp only [cubeRootBoxMixedWeight, hi, ite_false, cubeRootLayerAtomWeight, hg₁, ite_true, hZ,
      Nat.floor_natCast, hOne, mul_one]
  · exact Eventually.of_forall (fun u => by simp [cubeRootBoxMixedWeight, hi, cubeRootLayerAtomWeight, hg₁])
/-- Integral of a weighted box after replacing the selected discrete coordinates by continuous ones. -/
def cubeRootWeightedBoxMixedTerm (x : Scale) (q : ℕ) {k : ℕ} (cutoff : Fin k → ℝ)
    (w : (Fin k → ℝ) → ℝ) (j r g : Fin k → ℕ) (J : Finset (Fin k)) (β : ℝ) : ℂ :=
  ∫ t : Fin k → ℝ, ((w t * cubeRootDyadicWeight r t : ℝ) : ℂ) *
    e (β * ∏ i, t i) ∂Measure.pi (cubeRootTupleMixedCoordinate x q cutoff j g J)
/-- Express the mixed box term using the principal-character mixed Mellin factors. -/
theorem cubeRootWeightedBoxMixedTerm_eq_mellin (x : Scale) (q : ℕ) {k : ℕ} (cutoff : Fin k → ℝ)
    (hCut : ∀ i, 1 < cutoff i) (w : (Fin k → ℝ) → ℝ) (j r g : Fin k → ℕ) (hg : g ∈ roughGcdLayers q k)
    [NeZero (q / ∏ i, g i)] (J : Finset (Fin k)) (i₀ : Fin k)
    (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (hw : CubeRootBoxWeight x G w) (β : ℝ) :
    cubeRootWeightedBoxMixedTerm x q cutoff w j r g J β =
      cubeRootBoxMellinTransform x (fun i => (2 : ℝ) ^ r i) i₀ G
        (cubeRootBoxMixedMellin x q cutoff j r g 1 J) β := by
  let ν := cubeRootTupleMixedCoordinate x q cutoff j g J
  let _ (i : Fin k) := sigmaFinite_cubeRootTupleMixedCoordinate x q cutoff j g J i
  rw [← integral_cubeRootBoxMixed_eq_mellin x q cutoff hCut j r g 1 J i₀ G w hw]
  unfold cubeRootWeightedBoxMixedTerm
  apply integral_congr_ae
  have h : ∀ᵐ t : Fin k → ℝ ∂Measure.pi ν, ∀ i,
      cubeRootBoxMixedWeight r g J (1 : DirichletCharacter ℂ (q / ∏ i, g i)) i (t i / (2 : ℝ) ^ r i) =
        smoothDyadicBox (t i / (2 : ℝ) ^ r i) :=
    Filter.eventually_all.mpr fun i =>
      Measure.tendsto_eval_ae_ae.eventually (ae_cubeRootBoxMixed_principal_weight x q cutoff j r g hg J i)
  filter_upwards [h] with t ht
  simp only [Complex.ofReal_mul, complex_cubeRootDyadicWeight, ht]
/-- Weighted prime-tuple sum in one gcd layer twisted by a character of the residual modulus. -/
def cubeRootWeightedBoxLayerTwist (x : Scale) (q : ℕ) {k : ℕ} (cutoff : Fin k → ℝ)
    (w : (Fin k → ℝ) → ℝ) (j r g : Fin k → ℕ) (χ : DirichletCharacter ℂ (q / ∏ i, g i)) (β : ℝ) : ℂ :=
  ∑ a ∈ Fintype.piFinset (cubeRootLayerPrimes x q j g),
    (((w (cubeRootAtomCoords j a) * (∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (a i) (j i)) *
      cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℝ) : ℂ) * e (β * ((∏ i, a i ^ j i : ℕ) : ℝ))) *
      χ (((∏ i, a i ^ j i) / ∏ i, g i : ℕ) : ZMod (q / ∏ i, g i))
/-- Factor the character-twisted layer into its fixed character value and a box transform of the discrete coordinates. -/
theorem cubeRootWeightedBoxLayerTwist_eq_mellin (x : Scale) {q k : ℕ} (hq : 0 < q)
    (cutoff : Fin k → ℝ) (hCut : ∀ i, 1 < cutoff i) (w : (Fin k → ℝ) → ℝ) (j r g : Fin k → ℕ)
    (hg : g ∈ roughGcdLayers q k) [NeZero (q / ∏ i, g i)] (χ : DirichletCharacter ℂ (q / ∏ i, g i))
    (i₀ : Fin k) (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (hw : CubeRootBoxWeight x G w) (β : ℝ) :
    cubeRootWeightedBoxLayerTwist x q cutoff w j r g χ β =
      cubeRootLayerFixedCharacter j g χ * cubeRootBoxMellinTransform x (fun i => (2 : ℝ) ^ r i) i₀ G
        (cubeRootBoxDiscreteMellin x q cutoff j r g χ) β := by
  have h := integral_cubeRootBoxMixed_eq_mellin x q cutoff hCut j r g χ ∅ i₀ G w hw β
  have hE : cubeRootBoxMixedMellin x q cutoff j r g χ ∅ = cubeRootBoxDiscreteMellin x q cutoff j r g χ :=
    funext (fun i => by simp [cubeRootBoxMixedMellin])
  rw [hE] at h
  rw [← h]
  have hν : cubeRootTupleMixedCoordinate x q cutoff j g ∅ =
      fun i => cubeRootDiscreteCoordinate x (cutoff i) (q / roughGcdPrefix g i) (j i) (g i) :=
    funext (fun i => by simp [cubeRootTupleMixedCoordinate])
  rw [hν, integral_cubeRootLayerDiscreteTuple_eq_sum, Finset.mul_sum]
  unfold cubeRootWeightedBoxLayerTwist
  refine Finset.sum_congr rfl fun a ha => ?_
  rw [cubeRootWeightedLayer_character_factor x hq hg ha χ, Nat.cast_prod, Complex.ofReal_mul,
    Complex.ofReal_mul, complex_cubeRootDyadicWeight]
  have hA (i : Fin k) : (2 : ℝ) ^ r i * (cubeRootAtomCoords j a i / (2 : ℝ) ^ r i) =
      ((a i ^ j i : ℕ) : ℝ) := by
    unfold cubeRootAtomCoords
    field_simp
  simp only [cubeRootBoxMixedWeight, Finset.notMem_empty, ite_false, cubeRootLayerAtomWeight, hA,
    Nat.floor_natCast, Finset.prod_mul_distrib]
  simp only [cubeRootAtomCoords]
  ring
/-- Form the layer reference by inclusion–exclusion over all nonempty sets of continuous replacements. -/
def cubeRootWeightedBoxLayerReference (x : Scale) (q : ℕ) {k : ℕ} (cutoff : Fin k → ℝ)
    (w : (Fin k → ℝ) → ℝ) (j r g : Fin k → ℕ) (β : ℝ) : ℂ :=
  ∑ J ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅,
    (-1 : ℂ) ^ (J.card + 1) * cubeRootWeightedBoxMixedTerm x q cutoff w j r g J β
/-- Identify the layer error with the separated transform built from the centred coordinates. -/
theorem cubeRootWeightedBoxLayerError_eq_mellin (x : Scale) {q k : ℕ} (hq : 0 < q)
    (cutoff : Fin k → ℝ) (hCut : ∀ i, 1 < cutoff i) (w : (Fin k → ℝ) → ℝ) (j r g : Fin k → ℕ)
    (hg : g ∈ roughGcdLayers q k) [NeZero (q / ∏ i, g i)] (χ : DirichletCharacter ℂ (q / ∏ i, g i))
    (i₀ : Fin k) (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (hw : CubeRootBoxWeight x G w) (β : ℝ) :
    cubeRootWeightedBoxLayerTwist x q cutoff w j r g χ β -
        (if χ = 1 then cubeRootWeightedBoxLayerReference x q cutoff w j r g β else 0) =
      cubeRootLayerFixedCharacter j g χ * cubeRootBoxMellinTransform x (fun i => (2 : ℝ) ^ r i) i₀ G
        (cubeRootBoxCenteredMellin x q cutoff j r g χ) β := by
  classical
  rw [cubeRootWeightedBoxLayerTwist_eq_mellin x hq cutoff hCut w j r g hg χ i₀ G hw]
  by_cases hχ : χ = 1
  · subst χ
    simp only [ite_true, cubeRootLayerFixedCharacter, one_mul]
    unfold cubeRootWeightedBoxLayerReference
    simp_rw [cubeRootWeightedBoxMixedTerm_eq_mellin x q cutoff hCut w j r g hg _ i₀ G hw β]
    let J₀ := (Finset.univ : Finset (Fin k)).powerset
    let Y (i : Fin k) : ℝ := (2 : ℝ) ^ r i
    let T (F : Fin k → ℝ → ℂ) := cubeRootBoxMellinTransform x Y i₀ G F β
    let Q := q / ∏ i, g i
    let D := cubeRootBoxDiscreteMellin x q cutoff j r g (1 : DirichletCharacter ℂ Q)
    let C := cubeRootBoxContinuousMellin x cutoff j r g
    let R := cubeRootBoxMixedMellin x q cutoff j r g (1 : DirichletCharacter ℂ Q)
    let E := cubeRootBoxCenteredMellin x q cutoff j r g (1 : DirichletCharacter ℂ Q)
    have hR (J : Finset (Fin k)) (i : Fin k) : R J i = if i ∈ J then C i else D i := rfl
    have hE (i : Fin k) (t : ℝ) : E i t = D i t - C i t := by
      simp [E, cubeRootBoxCenteredMellin, cubeRootLayerCenteredMellin, D, C, cubeRootBoxDiscreteMellin,
        cubeRootBoxContinuousMellin]
    have hAlgo (t : Fin k → ℝ) :
        (∏ i, E i (t i)) = ∑ J ∈ J₀, (-1 : ℂ) ^ J.card * ∏ i, R J i (t i) := by
      simp_rw [hE, hR, ite_apply, Finset.prod_ite]
      have hFilt (J : Finset (Fin k)) : (Finset.univ.filter (fun i => i ∈ J)) = J := by ext i; simp
      have hDiff (J : Finset (Fin k)) :
          (Finset.univ.filter (fun i => i ∉ J)) = Finset.univ \ J := by ext i; simp
      simp_rw [hFilt, hDiff, J₀, Finset.prod_sub]
      exact Finset.sum_congr rfl (fun _ _ => by ring)
    let ν := cubeRootTupleMixedCoordinate x q cutoff j g
    let _ (J : Finset (Fin k)) (i : Fin k) := finite_cubeRootTupleMixedCoordinate x q cutoff j g J i (hCut i)
    obtain ⟨bounds, hD⟩ := smoothDyadicBox_has_bounds
    have hDMeas (i : Fin k) : Measurable (D i) :=
      measurable_cubeRootLayerDiscreteMellin _ x _ _ _ (by positivity) _ smoothDyadicBox
    have hCMeas (i : Fin k) : Measurable (C i) :=
      measurable_cubeRootLayerContinuousMellin x _ _ _ (hCut i) hD.1.continuous.measurable
    let M (i : Fin k) := max 1 (bounds 0) * ((ν ∅ i Set.univ).toReal + (ν Finset.univ i Set.univ).toReal)
    have hBound (J : Finset (Fin k)) (i : Fin k) (t : ℝ) : ‖R J i t‖ ≤ M i := by
      let μ := cubeRootScaleCoordinate (ν J i) (Y i)
      let _ := finite_cubeRootScaleCoordinate (ν J i) (Y i)
      let B := cubeRootBoxMixedWeight r g J (1 : DirichletCharacter ℂ Q) i
      have hY : 0 < Y i := by dsimp only [Y]; positivity
      have hFormula : R J i t = mellinBoxCoordinate μ B t := by
        by_cases hi : i ∈ J
        · by_cases hJ : j i = 1 ∧ g i = 1
          · simp only [hR, hi, ite_true, μ, ν, cubeRootTupleMixedCoordinate, hJ, B, cubeRootBoxMixedWeight,
              C, cubeRootBoxContinuousMellin, cubeRootLayerContinuousMellin, Y, and_self]
          · simp [hR, hi, μ, ν, cubeRootTupleMixedCoordinate, hJ, cubeRootLayerContinuousMellin,
              C, cubeRootBoxContinuousMellin, mellinBoxCoordinate, cubeRootScaleCoordinate]
        · simp only [hR, hi, ite_false, μ, ν, cubeRootTupleMixedCoordinate, B, cubeRootBoxMixedWeight,
            D, cubeRootBoxDiscreteMellin, cubeRootLayerDiscreteMellin, Y]
      have hN (u : ℝ) : ‖B u‖ ≤ max 1 (bounds 0) := by
        refine (show ‖B u‖ ≤ ‖smoothDyadicBox u‖ from ?_).trans
          ((by simpa only [iteratedDeriv_zero] using hD.2.2 0 u : ‖smoothDyadicBox u‖ ≤ bounds 0).trans
            (le_max_right _ _))
        unfold B cubeRootBoxMixedWeight
        split_ifs
        · rfl
        · exact norm_cubeRootLayerAtomWeight_le _ _ _ _ _
      have hμ : μ Set.univ = ν J i Set.univ := Measure.map_apply (measurable_id.div_const _) MeasurableSet.univ
      have hSum : (ν J i Set.univ).toReal ≤ (ν ∅ i Set.univ).toReal + (ν Finset.univ i Set.univ).toReal := by
        by_cases hi : i ∈ J
        · have heq : ν J i = ν Finset.univ i := by simp [ν, cubeRootTupleMixedCoordinate, hi]
          rw [heq]
          exact le_add_of_nonneg_left ENNReal.toReal_nonneg
        · have heq : ν J i = ν ∅ i := by simp [ν, cubeRootTupleMixedCoordinate, hi]
          rw [heq]
          exact le_add_of_nonneg_right ENNReal.toReal_nonneg
      rw [hFormula, mellinBoxCoordinate]
      refine (norm_integral_le_of_norm_le_const (μ := μ) (C := max 1 (bounds 0))
        (Eventually.of_forall fun u => by simpa only [norm_mul, norm_mellinBoxPhase, mul_one] using hN u)).trans ?_
      rw [Measure.real, hμ]
      exact mul_le_mul_of_nonneg_left hSum (by positivity : 0 ≤ max 1 (bounds 0))
    have hTransform := cubeRootBoxMellinTransform_finsetSum x Y
      (fun i => one_le_pow₀ (by norm_num)) i₀ G J₀ (fun J => (-1 : ℂ) ^ J.card) E R
      (fun J _ i => by rw [hR]; split_ifs <;> first | exact hCMeas i | exact hDMeas i)
      M (fun J _ => hBound J) hAlgo β
    have hEmpty : (∅ : Finset (Fin k)) ∈ J₀ := Finset.mem_powerset.mpr (Finset.empty_subset _)
    change T E = ∑ J ∈ J₀, (-1 : ℂ) ^ J.card * T (R J) at hTransform
    rw [← Finset.sum_erase_add _ _ hEmpty, Finset.card_empty, pow_zero, one_mul] at hTransform
    have hR0 : R ∅ = D := funext (fun i => by rw [hR]; simp)
    rw [hR0] at hTransform
    change T D - (∑ J ∈ J₀.erase ∅, (-1 : ℂ) ^ (J.card + 1) * T (R J)) = T E
    rw [hTransform, sub_eq_add_neg, ← Finset.sum_neg_distrib]
    have hSign (J : Finset (Fin k)) : -((-1 : ℂ) ^ (J.card + 1) * T (R J)) =
        (-1 : ℂ) ^ J.card * T (R J) := by rw [pow_succ]; ring
    simp_rw [hSign]
    ring
  · rw [ite_eq_right hχ, sub_zero]
    congr 2
    funext i t
    simp [cubeRootBoxCenteredMellin, cubeRootLayerCenteredMellin, cubeRootBoxDiscreteMellin, hχ]
/-- Expand the error of the full weighted box in Gauss-weighted character sums over the gcd layers. -/
theorem cubeRootWeightedBoxError_eq_sum_gauss (x : Scale) {q k a : ℕ} (hq : 0 < q) (ha : a.Coprime q)
    (cutoff : Fin k → ℝ) (hCut : ∀ i, 1 < cutoff i) (w : (Fin k → ℝ) → ℝ) (j r : Fin k → ℕ)
    (i₀ : Fin k) (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (hw : CubeRootBoxWeight x G w) (β : ℝ) :
    arcError (cubeRootWeightedBoxValue x cutoff w j r)
        (cubeRootWeightedTupleReference x cutoff j (fun t => w t * cubeRootDyadicWeight r t)) q a β =
      ∑ g ∈ (roughGcdLayers q k).attach,
        letI : NeZero (q / ∏ i, g.val i) := ⟨(roughGcdLayer_residual_pos hq g.property).ne'⟩
        gaussArcExpansion (fun χ =>
          cubeRootLayerFixedCharacter j g.val χ *
            cubeRootBoxMellinTransform x (fun i => (2 : ℝ) ^ r i) i₀ G
              (cubeRootBoxCenteredMellin x q cutoff j r g.val χ) β) a := by
  classical
  unfold arcError cubeRootWeightedTupleReference
  rw [cubeRootWeightedBoxValue_eq_sum_layers _ hq, ← Finset.sum_sub_distrib,
    ← Finset.sum_attach (roughGcdLayers q k)]
  refine Finset.sum_congr rfl fun g _ => ?_
  let _ : NeZero (q / ∏ i, g.val i) := ⟨(roughGcdLayer_residual_pos hq g.property).ne'⟩
  let b (t : Fin k → ℕ) := ∏ i, t i ^ j i
  let m (t : Fin k → ℕ) := ((w (cubeRootAtomCoords j t) *
    (∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (t i) (j i)) *
    cubeRootDyadicWeight r (cubeRootAtomCoords j t) : ℝ) : ℂ)
  have hD := (Finset.mem_filter.mp g.property).2
  have hG (t : Fin k → ℕ) (ht : t ∈ Fintype.piFinset (cubeRootLayerPrimes x q j g.val)) :
      (b t).gcd q = ∏ i, g.val i := by
    rw [← prod_roughGcdAllocation q (fun i => t i ^ j i) hq,
      (roughGcdAllocation_eq_iff q _ g.val hq).mpr (fun i =>
        (Finset.mem_filter.mp (Fintype.mem_piFinset.mp ht i)).2)]
  change (∑ t ∈ Fintype.piFinset (cubeRootLayerPrimes x q j g.val), m t * frequency (b t) (arcPoint q a β)) -
    gaussPrincipal (q / ∏ i, g.val i) * cubeRootWeightedBoxLayerReference x q cutoff w j r g.val β = _
  rw [← gaussArcExpansion_eq_sum_frequency_gcd _ m b hq hD ha hG β]
  change gaussArcExpansion (fun χ => cubeRootWeightedBoxLayerTwist x q cutoff w j r g.val χ β) a -
    gaussPrincipal (q / ∏ i, g.val i) * cubeRootWeightedBoxLayerReference x q cutoff w j r g.val β = _
  rw [gaussArcExpansion_sub_reference _ _ (ha.coprime_dvd_right (Nat.div_dvd_of_dvd hD))]
  simp_rw [cubeRootWeightedBoxLayerError_eq_mellin x hq cutoff hCut w j r g.val g.property _ i₀ G hw]

end LeanGoldbach
