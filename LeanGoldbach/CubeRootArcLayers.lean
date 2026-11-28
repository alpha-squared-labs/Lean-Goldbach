/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcSupport
import LeanGoldbach.CubeRootPrimeBoxes

/-! The exact gcd-layer expansion, including the atoms fixed by the modulus. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped ENNReal

namespace LeanGoldbach
/-- Primes whose jth power has the prescribed gcd with the residual modulus at the chosen coordinate. -/
def cubeRootLayerPrimes (x : Scale) (q : ℕ) {k : ℕ}
    (j g : Fin k → ℕ) (i : Fin k) : Finset ℕ :=
  (roughPrimeIndices x).filter (fun a => (a ^ j i).gcd (q / roughGcdPrefix g i) = g i)
/-- Partition the weighted tuple sum according to the gcds successively removed from the modulus. -/
theorem cubeRootWeightedBoxValue_eq_sum_layers (x : Scale) {q k : ℕ} (hq : 0 < q)
    (cutoff : Fin k → ℝ) (w : (Fin k → ℝ) → ℝ) (j r : Fin k → ℕ) (α : Circle) :
    cubeRootWeightedBoxValue x cutoff w j r α =
      ∑ g ∈ roughGcdLayers q k, ∑ a ∈ Fintype.piFinset (cubeRootLayerPrimes x q j g),
        ((w (cubeRootAtomCoords j a) * (∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (a i) (j i)) *
          cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℝ) : ℂ) * frequency (∏ i, a i ^ j i : ℕ) α := by
  let A := cubeRootPrimeRect x k
  let L (a : Fin k → ℕ) := roughGcdAllocation q (fun i => a i ^ j i)
  let F (a : Fin k → ℕ) := ((w (cubeRootAtomCoords j a) *
    (∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (a i) (j i)) *
    cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℝ) : ℂ) * frequency (∏ i, a i ^ j i : ℕ) α
  have hMap (a : Fin k → ℕ) (_ha : a ∈ A) : L a ∈ roughGcdLayers q k :=
    roughGcdAllocation_mem_layers q _ hq
  change (∑ a ∈ A, F a) = _
  rw [← Finset.sum_fiberwise_of_maps_to hMap F]
  refine Finset.sum_congr rfl (fun g _ => Finset.sum_congr ?_ (fun _ _ => rfl))
  ext a
  simp only [A, cubeRootPrimeRect, L, Finset.mem_filter, Fintype.mem_piFinset, cubeRootLayerPrimes,
    roughGcdAllocation_eq_iff q _ g hq, forall_and]

/-- The phase of the fixed atoms has modulus at most one. It equals one on the principal term. -/
def cubeRootLayerFixedCharacter {q k : ℕ} (j g : Fin k → ℕ) [NeZero (q / (∏ i, g i))]
    (χ : DirichletCharacter ℂ (q / (∏ i, g i))) : ℂ :=
  if χ = 1 then 1 else
    let n := ∏ i ∈ Finset.univ.filter (fun i => g i ≠ 1), (g i).minFac ^ j i
    χ ((n / (∏ i, g i) : ℕ) : ZMod (q / (∏ i, g i)))
/-- The fixed-coordinate character factor of a gcd layer has norm at most one. -/
theorem norm_cubeRootLayerFixedCharacter_le {q k : ℕ} (j g : Fin k → ℕ) [NeZero (q / (∏ i, g i))]
    (χ : DirichletCharacter ℂ (q / (∏ i, g i))) : ‖cubeRootLayerFixedCharacter j g χ‖ ≤ 1 := by
  unfold cubeRootLayerFixedCharacter
  split_ifs <;> first | rw [norm_one] | exact χ.norm_le_one _
/-- The principal Dirichlet character takes value one on residues coprime to its modulus. -/
private theorem one_character_natCast_of_coprime {q a : ℕ} (ha : a.Coprime q) :
    (1 : DirichletCharacter ℂ q) (a : ZMod q) = 1 := by
  let hU := (ZMod.isUnit_iff_coprime a q).mpr ha
  rw [← hU.unit_spec]
  exact MulChar.one_apply_coe _
/-- Split the character of the reduced product into a fixed-coordinate factor and the free-coordinate twists. -/
theorem cubeRootWeightedLayer_character_factor (x : Scale) {q k : ℕ} (hq : 0 < q)
    {j g a : Fin k → ℕ} (hg : g ∈ roughGcdLayers q k)
    (ha : a ∈ Fintype.piFinset (cubeRootLayerPrimes x q j g)) [NeZero (q / (∏ i, g i))]
    (χ : DirichletCharacter ℂ (q / (∏ i, g i))) :
    χ (((∏ i, a i ^ j i) / (∏ i, g i) : ℕ) : ZMod (q / (∏ i, g i))) =
      cubeRootLayerFixedCharacter j g χ *
        ∏ i, if g i = 1 then χ ((a i ^ j i : ℕ) : ZMod (q / (∏ i, g i))) else 1 := by
  let b (i : Fin k) := a i ^ j i
  have hG (i : Fin k) : (b i).gcd (q / roughGcdPrefix g i) = g i :=
    (Finset.mem_filter.mp (Fintype.mem_piFinset.mp ha i)).2
  let d := ∏ i, g i
  let Q := q / d
  by_cases hχ : χ = 1
  · subst χ
    rw [one_character_natCast_of_coprime (roughGcdLayer_reduced_coprime q b g hq hG),
      cubeRootLayerFixedCharacter, ite_eq_left rfl, one_mul]
    symm
    refine Finset.prod_eq_one fun i _ => ?_
    split_ifs with hi
    · have hCo : (b i).Coprime (q / roughGcdPrefix g i) := (hG i).trans hi
      have hDiv : Q ∣ q / roughGcdPrefix g i := by
        apply Nat.div_dvd_div_left (Finset.mem_filter.mp hg).2
        exact Finset.prod_dvd_prod_of_subset _ _ g (Finset.filter_subset _ _)
      exact one_character_natCast_of_coprime (hCo.coprime_dvd_right hDiv)
    · rfl
  · let U : Finset (Fin k) := Finset.univ.filter (fun i => g i = 1)
    let V : Finset (Fin k) := Finset.univ.filter (fun i => g i ≠ 1)
    have hEq : (∏ i ∈ V, b i) = ∏ i ∈ V, (g i).minFac ^ j i := by
      apply Finset.prod_congr rfl
      intro i hi
      have hPrime : (a i).Prime :=
        (Finset.mem_filter.mp (Finset.mem_filter.mp (Fintype.mem_piFinset.mp ha i)).1).2
      have hDvd : g i ∣ b i := (hG i) ▸ Nat.gcd_dvd_left _ _
      have hgPos : 0 < g i :=
        Nat.pos_of_dvd_of_pos ((Nat.mem_divisors.mp
          (Fintype.mem_piFinset.mp (Finset.mem_filter.mp hg).1 i)).1) hq
      have hgOne := (Finset.mem_filter.mp hi).2
      exact congrArg (fun p : ℕ => p ^ j i)
        (bottom_prime_eq_minFac_of_dvd_power hPrime (by omega) hDvd)
    have hGDvd : d ∣ ∏ i ∈ V, b i := by
      have hFree : (∏ i ∈ U, g i) = 1 := Finset.prod_eq_one (fun i hi => (Finset.mem_filter.mp hi).2)
      have hGprod : (∏ i ∈ U, g i) * (∏ i ∈ V, g i) = d :=
        Finset.prod_filter_mul_prod_filter_not Finset.univ (fun i => g i = 1) g
      rw [hFree, one_mul] at hGprod
      rw [← hGprod]
      exact Finset.prod_dvd_prod_of_dvd _ _ (fun i _ => (hG i) ▸ Nat.gcd_dvd_left _ _)
    have hRed :
        (∏ i, b i) / d =
          ((∏ i ∈ V, (g i).minFac ^ j i) / d) * ∏ i ∈ U, b i := by
      have hProd : (∏ i ∈ U, b i) * (∏ i ∈ V, b i) = ∏ i, b i :=
        Finset.prod_filter_mul_prod_filter_not Finset.univ (fun i => g i = 1) b
      calc
        _ = (∏ i ∈ U, b i) * (∏ i ∈ V, b i) / d := by rw [hProd]
        _ = _ := by rw [Nat.mul_div_assoc _ hGDvd, hEq, Nat.mul_comm]
    have hFree : (∏ i, if g i = 1 then χ ((b i : ℕ) : ZMod Q) else 1) =
        ∏ i ∈ U, χ ((b i : ℕ) : ZMod Q) := by simp [U, Finset.prod_ite]
    change χ ((((∏ i, b i) / d : ℕ)) : ZMod Q) =
      cubeRootLayerFixedCharacter j g χ * ∏ i, if g i = 1 then χ ((b i : ℕ) : ZMod Q) else 1
    rw [hRed, Nat.cast_mul, map_mul, Nat.cast_prod, map_prod, hFree, cubeRootLayerFixedCharacter, ite_eq_right hχ]

/-- Integrating a complex function against a product of finite sums of nonnegatively weighted Dirac masses gives the weighted sum of its values on the coordinate tuples. -/
theorem integral_discreteProduct_eq_sum {k : ℕ} (S : Fin k → Finset ℕ)
    (w z : Fin k → ℕ → ℝ) (hw : ∀ i a, 0 ≤ w i a) (F : (Fin k → ℝ) → ℂ) :
    (∫ t, F t ∂Measure.pi (fun i => ∑ a ∈ S i, ENNReal.ofReal (w i a) • Measure.dirac (z i a))) =
      ∑ a ∈ Fintype.piFinset S, ((∏ i, w i (a i) : ℝ) : ℂ) * F (fun i => z i (a i)) := by
  classical
  let μ (i : Fin k) : Measure ℝ := ∑ a ∈ S i, ENNReal.ofReal (w i a) • Measure.dirac (z i a)
  let L (a : Fin k → ℕ) : ℝ≥0∞ := ENNReal.ofReal (∏ i, w i (a i))
  let Z (a : Fin k → ℕ) (i : Fin k) := z i (a i)
  let hFin (i : Fin k) : IsFiniteMeasure (μ i) := by
    let h (a : ℕ) : IsFiniteMeasure (ENNReal.ofReal (w i a) • Measure.dirac (z i a)) :=
      (Measure.dirac _).smul_finite ENNReal.ofReal_ne_top
    unfold μ
    infer_instance
  have hPi :
      Measure.pi μ = ∑ a ∈ Fintype.piFinset S, L a • Measure.dirac (Z a) := by
    refine Measure.pi_eq (μ := μ) (fun J hJ => ?_)
    have hRect : MeasurableSet (Set.univ.pi J) := MeasurableSet.univ_pi hJ
    rw [Measure.finsetSum_apply]
    simp only [Measure.smul_apply, Measure.dirac_apply' _ hRect, smul_eq_mul]
    have hMu (i : Fin k) : μ i (J i) =
        ∑ a ∈ S i, ENNReal.ofReal (w i a) * (J i).indicator 1 (z i a) := by
      unfold μ
      rw [Measure.finsetSum_apply]
      simp only [Measure.smul_apply, Measure.dirac_apply' _ (hJ i), smul_eq_mul]
    simp_rw [hMu]
    rw [Finset.prod_univ_sum]
    refine Finset.sum_congr rfl fun a _ => ?_
    by_cases hA : ∀ i, z i (a i) ∈ J i
    · have hP : Z a ∈ Set.univ.pi J := Set.mem_univ_pi.mpr hA
      simp only [Set.indicator_of_mem hP, Set.indicator_of_mem (hA _), Pi.one_apply, mul_one, L,
        ENNReal.ofReal_prod_of_nonneg (fun i _ => hw i (a i))]
    · have hP : Z a ∉ Set.univ.pi J := fun h => hA (Set.mem_univ_pi.mp h)
      obtain ⟨i, hi⟩ := not_forall.mp hA
      rw [Set.indicator_of_notMem hP, mul_zero, Finset.prod_eq_zero (Finset.mem_univ i)
        (by rw [Set.indicator_of_notMem hi, mul_zero])]
  change (∫ t, F t ∂Measure.pi μ) = _
  rw [hPi, integral_finsetSum_measure]
  · apply Finset.sum_congr rfl
    intro a _ha
    rw [integral_smul_measure, integral_dirac, Complex.real_smul]
    dsimp only [L, Z]
    rw [ENNReal.toReal_ofReal (Finset.prod_nonneg (fun i _ => hw i (a i)))]
  · intro a _ha
    exact (integrable_dirac (by simp) : Integrable F (Measure.dirac (Z a))).smul_measure ENNReal.ofReal_ne_top
/-- Integration against the product of discrete prime-power measures equals the sum over the corresponding prime tuples. -/
theorem integral_cubeRootLayerDiscreteTuple_eq_sum (x : Scale) (q : ℕ)
    {k : ℕ} (cutoff : Fin k → ℝ) (j g : Fin k → ℕ) (F : (Fin k → ℝ) → ℂ) :
    (∫ t, F t ∂Measure.pi (fun i => cubeRootDiscreteCoordinate x (cutoff i) (q / roughGcdPrefix g i) (j i) (g i))) =
      ∑ a ∈ Fintype.piFinset (cubeRootLayerPrimes x q j g),
        ((∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (a i) (j i) : ℝ) : ℂ) * F (cubeRootAtomCoords j a) :=
  integral_discreteProduct_eq_sum (cubeRootLayerPrimes x q j g)
    (fun i a => cubeRootEulerPrimePowerWeight (cutoff i) a (j i)) (fun i a => ((a ^ j i : ℕ) : ℝ))
    (fun i a => cubeRootEulerPrimePowerWeight_nonneg (cutoff i) a (j i)) F

end LeanGoldbach
