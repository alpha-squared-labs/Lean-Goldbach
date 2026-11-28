/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcContinuousDecay
import LeanGoldbach.CubeRootActualArcs
import LeanGoldbach.CubeRootMajorSignal

/-! Pointwise replacement for the same signed continuous kernel as the actual comparison. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff FourierTransform

namespace LeanGoldbach

variable {c : CubeRootCase} {ι κ : Type*}
/-- Require all active mode windows, marks and the boundary window on one side to be smooth. -/
def CubeRootMarkedSide.SmoothWeights (s : CubeRootMarkedSide ι) : Prop :=
  (∀ i ∈ s.modes, (∀ k j, ContDiff ℝ ∞ (s.window i k j)) ∧ (∀ k I, ContDiff ℝ ∞ (s.mark i k I))) ∧
    (∀ k j, ContDiff ℝ ∞ (s.boundary k j))
/-- Both continuous factors of each marked cross term decay away from zero frequency. -/
theorem cubeRootMarkedComparison_crossContinuousReference_decay (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (hPos : pos.SmoothWeights) (hNeg : neg.SmoothWeights) :
    ∀ k ∈ (cubeRootMarkedComparison p pos neg).crossIndices,
      CubeRootContinuousReferenceDecay (cubeRootMarkedCrossContinuousReferences p pos neg k).1 ∧
      CubeRootContinuousReferenceDecay (cubeRootMarkedCrossContinuousReferences p pos neg k).2 := by
  have hPosD (i : ι) (hi : i ∈ pos.modes) := cubeRootMarkedContinuousReference_decay p p.compensationRoughExponent
    p.compensationRoughExponent_bounds.1.le (pos.mark i) (hPos.1 i hi).2
  have hNegD (j : κ) (hj : j ∈ neg.modes) := cubeRootMarkedContinuousReference_decay p p.compensationRoughExponent
    p.compensationRoughExponent_bounds.1.le (neg.mark j) (hNeg.1 j hj).2
  rintro (⟨i, j⟩ | b) hk
  · have hm : i ∈ pos.modes ∧ j ∈ neg.modes := by
      simpa only [CubeRootComparison.crossIndices, cubeRootMarkedComparison, Finset.inl_mem_disjSum,
        Finset.mem_product] using hk
    simp only [cubeRootMarkedCrossContinuousReferences]
    split_ifs
    · exact ⟨hPosD i hm.1, cubeRootWindowContinuousReference_decay p .negative (neg.window j)
        (fun k => (hNeg.1 j hm.2).1 k _)⟩
    · exact ⟨hNegD j hm.2, cubeRootWindowContinuousReference_decay p .positive (pos.window i)
        (fun k => (hPos.1 i hm.1).1 k _)⟩
  · cases b
    · exact ⟨CubeRootContinuousReferenceDecay.finsetSum _ _ hPosD,
        cubeRootWindowContinuousReference_decay p .negative neg.boundary (fun k => hNeg.2 k _)⟩
    · exact ⟨CubeRootContinuousReferenceDecay.finsetSum _ _ hNegD,
        cubeRootWindowContinuousReference_decay p .positive pos.boundary (fun k => hPos.2 k _)⟩
/-- Under GRH the modulus-one references of both cross factors are approximated by their continuous references with a power saving. -/
theorem cubeRootMarkedComparison_crossReference_one_sub_continuous (hGRH : DirichletLZerosOnLine)
    (p : CubeRootParameters c) (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ)
    (hPos : pos.SmoothWeights) (hNeg : neg.SmoothWeights) :
    let m := cubeRootMarkedComparison p pos neg
    ∀ k ∈ m.crossIndices,
      CubeRootReferenceBound (1 - p.roughExponent / 8)
        (fun x β => (m.crossFactors k).1.reference x 1 β - (cubeRootMarkedCrossContinuousReferences p pos neg k).1 x β) ∧
      CubeRootReferenceBound (1 - p.roughExponent / 8)
        (fun x β => (m.crossFactors k).2.reference x 1 β - (cubeRootMarkedCrossContinuousReferences p pos neg k).2 x β) := by
  let m := cubeRootMarkedComparison p pos neg
  let s := 1 - p.roughExponent / 8
  let z := p.compensationRoughExponent
  have hPosD (i : ι) (hi : i ∈ pos.modes) := cubeRootMarkedReference_one_sub_continuous hGRH p z
    p.compensationRoughExponent_bounds.1.le (pos.mark i) (hPos.1 i hi).2
  have hNegD (j : κ) (hj : j ∈ neg.modes) := cubeRootMarkedReference_one_sub_continuous hGRH p z
    p.compensationRoughExponent_bounds.1.le (neg.mark j) (hNeg.1 j hj).2
  change ∀ k ∈ m.crossIndices,
    CubeRootReferenceBound s
      (fun x β => (m.crossFactors k).1.reference x 1 β - (cubeRootMarkedCrossContinuousReferences p pos neg k).1 x β) ∧
    CubeRootReferenceBound s
      (fun x β => (m.crossFactors k).2.reference x 1 β - (cubeRootMarkedCrossContinuousReferences p pos neg k).2 x β)
  rintro (⟨i, j⟩ | b) hk
  · have hm : i ∈ pos.modes ∧ j ∈ neg.modes := by
      simpa only [m, CubeRootComparison.crossIndices, cubeRootMarkedComparison, Finset.inl_mem_disjSum,
        Finset.mem_product] using hk
    simp only [m, CubeRootComparison.crossFactors, CubeRootComparison.crossPair, cubeRootMarkedComparison,
      cubeRootMarkedCrossContinuousReferences]
    split_ifs
    · exact ⟨hPosD i hm.1, cubeRootWindowReference_one_sub_continuous hGRH p .negative (neg.window j) (hNeg.1 j hm.2).1⟩
    · exact ⟨hNegD j hm.2, cubeRootWindowReference_one_sub_continuous hGRH p .positive (pos.window i) (hPos.1 i hm.1).1⟩
  · cases b
    · refine ⟨?_, cubeRootWindowReference_one_sub_continuous hGRH p .negative neg.boundary hNeg.2⟩
      change CubeRootReferenceBound s (fun x β => (∑ i ∈ pos.modes, cubeRootMarkedReference x p z (pos.mark i) 1 β) -
        ∑ i ∈ pos.modes, cubeRootMarkedContinuousReference x p z (pos.mark i) β)
      simpa only [Finset.sum_sub_distrib] using
        (CubeRootReferenceBound.finsetSum pos.modes
          (fun i x β => cubeRootMarkedReference x p z (pos.mark i) 1 β -
            cubeRootMarkedContinuousReference x p z (pos.mark i) β) hPosD)
    · refine ⟨?_, cubeRootWindowReference_one_sub_continuous hGRH p .positive pos.boundary hPos.2⟩
      change CubeRootReferenceBound s (fun x β => (∑ j ∈ neg.modes, cubeRootMarkedReference x p z (neg.mark j) 1 β) -
        ∑ j ∈ neg.modes, cubeRootMarkedContinuousReference x p z (neg.mark j) β)
      simpa only [Finset.sum_sub_distrib] using
        (CubeRootReferenceBound.finsetSum neg.modes
          (fun j x β => cubeRootMarkedReference x p z (neg.mark j) 1 β -
            cubeRootMarkedContinuousReference x p z (neg.mark j) β) hNegD)
/-- Choose one constant and scale threshold for the central reference and every member of a finite family of cross references. -/
private theorem cubeRootMajorReferenceBound_uniform {ν : Type*} {s : ℝ}
    (I : Finset ν) (T : Scale → ℝ → ℂ) (U V : ν → Scale → ℝ → ℂ)
    (hT : CubeRootReferenceBound s T)
    (hCross : ∀ i ∈ I, CubeRootReferenceBound s (U i) ∧ CubeRootReferenceBound s (V i)) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X → ∀ β : ℝ,
      let B := C * x.X ^ s / (1 + x.X * |β|)
      ‖T x β‖ ≤ B ∧ (∀ i ∈ I, ‖U i x β‖ ≤ B ∧ ‖V i x β‖ ≤ B) := by
  obtain ⟨CT, XT, hCT, hXT, hT⟩ := hT
  obtain ⟨CU, XU, hCU, hXU, hU⟩ := CubeRootReferenceBound.uniform I U (fun i hi => (hCross i hi).1)
  obtain ⟨CV, XV, hCV, hXV, hV⟩ := CubeRootReferenceBound.uniform I V (fun i hi => (hCross i hi).2)
  let C := CT + CU + CV
  let X₀ := max XT (max XU XV)
  refine ⟨C, X₀, by dsimp only [C]; positivity, hXT.trans (le_max_left _ _), fun x hx β => ?_⟩
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hxT : XT ≤ x.X := (le_max_left _ _).trans hx
  have hxU : XU ≤ x.X := ((le_max_left _ _).trans (le_max_right _ _)).trans hx
  have hxV : XV ≤ x.X := ((le_max_right _ _).trans (le_max_right _ _)).trans hx
  have hUp {D : ℝ} (hD : D ≤ C) :
      D * x.X ^ s / (1 + x.X * |β|) ≤ C * x.X ^ s / (1 + x.X * |β|) :=
    div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hD (by positivity)) (by positivity)
  exact ⟨(hT x hxT β).trans (hUp (by dsimp only [C]; linarith)),
    fun i hi => ⟨(hU x hxU β i hi).trans (hUp (by dsimp only [C]; linarith)),
      (hV x hxV β i hi).trans (hUp (by dsimp only [C]; linarith))⟩⟩
/-- Bound the marked major kernel with quadratic decay in the scaled frequency. -/
theorem cubeRootMarkedMajorKernel_decay (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (hPos : pos.SmoothWeights) (hNeg : neg.SmoothWeights)
    (η : ℝ) (hη : 0 < η) :
    ∃ C X₀ : ℝ, 0 < C ∧ ∀ (x : Scale), X₀ ≤ x.X → ∀ β : ℝ,
      ‖cubeRootMarkedMajorKernel p pos neg x β‖ ≤ C * x.X ^ (2 + η) / (1 + x.X * |β|) ^ 2 := by
  let m := cubeRootMarkedComparison p pos neg
  let T (x : Scale) := cubeRootLogContinuousReference x p
  let U (k : (ι × κ) ⊕ Bool) := (cubeRootMarkedCrossContinuousReferences p pos neg k).1
  let V (k : (ι × κ) ⊕ Bool) := (cubeRootMarkedCrossContinuousReferences p pos neg k).2
  have hPairs (k : (ι × κ) ⊕ Bool) (hk : k ∈ m.crossIndices) :
      CubeRootReferenceBound (1 + η / 2) (U k) ∧ CubeRootReferenceBound (1 + η / 2) (V k) :=
    ⟨(cubeRootMarkedComparison_crossContinuousReference_decay p pos neg hPos hNeg k hk).1 _ (half_pos hη),
      (cubeRootMarkedComparison_crossContinuousReference_decay p pos neg hPos hNeg k hk).2 _ (half_pos hη)⟩
  obtain ⟨A, X₀, hA, _, hBound⟩ := cubeRootMajorReferenceBound_uniform m.crossIndices T U V
    (cubeRootLogContinuousReference_decay p (η / 2) (half_pos hη)) hPairs
  let C := max 2 A
  let K := (2 + 2 * (m.crossIndices.card : ℝ)) * C ^ 2
  have hC : 0 < C := (by norm_num : (0 : ℝ) < 2).trans_le (le_max_left _ _)
  refine ⟨K, X₀, by dsimp only [K]; positivity, fun x hx β => ?_⟩
  let M := C * x.X ^ (1 + η / 2) / (1 + x.X * |β|)
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith only [x.two_le]
  have hM : 0 ≤ M := by dsimp only [M]; positivity
  have hUp : A * x.X ^ (1 + η / 2) / (1 + x.X * |β|) ≤ M :=
    div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity)) (by positivity)
  have hF : ‖mangoldtReference x 1 β‖ ≤ M := by
    have hGauss : gaussPrincipal 1 = 1 := by simp [gaussPrincipal]
    rw [mangoldtReference_eq_gaussPrincipal_mul_fourierInv, hGauss, one_mul]
    refine (norm_fourierInv_dampedPositiveDensity_le x β).trans ?_
    exact div_le_div_of_nonneg_right (mul_le_mul (le_max_left _ _)
      (by simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hη] : 1 ≤ 1 + η / 2))
      hX.le (by positivity)) (by positivity)
  refine (m.norm_continuousMajorKernel_le x β T U V hM hF ((hBound x hx β).1.trans hUp)
    (fun k hk => ⟨((hBound x hx β).2 k hk).1.trans hUp, ((hBound x hx β).2 k hk).2.trans hUp⟩)).trans_eq ?_
  dsimp only [M, K]
  rw [div_pow, mul_pow, ← Real.rpow_mul_natCast hX.le]
  norm_num only [Nat.cast_ofNat]
  rw [show (1 + η / 2) * 2 = 2 + η by ring]
  ring

set_option maxHeartbeats 1000000 in
/-- At small moduli the local major reference equals the continuous kernel times the squared principal Gauss factor up to a power-saving error. -/ theorem cubeRootMarkedComparison_localMajorReference_sub_kernel (hGRH : DirichletLZerosOnLine)
    (p : CubeRootParameters c) (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ)
    (hPos : pos.SmoothWeights) (hNeg : neg.SmoothWeights) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X → ∀ (q : ℕ), 1 ≤ q →
      (q : ℝ) ≤ x.X ^ p.roughExponent → ∀ β : ℝ,
      ‖(cubeRootMarkedComparison p pos neg).localMajorReference x q β -
        gaussPrincipal q ^ 2 * cubeRootMarkedMajorKernel p pos neg x β‖ ≤
        C * x.X ^ (2 - p.roughExponent / 32) / ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2) := by
  let m := cubeRootMarkedComparison p pos neg
  let T (x : Scale) := cubeRootLogContinuousReference x p
  let U (k : (ι × κ) ⊕ Bool) := (cubeRootMarkedCrossContinuousReferences p pos neg k).1
  let V (k : (ι × κ) ⊕ Bool) := (cubeRootMarkedCrossContinuousReferences p pos neg k).2
  let δ := p.roughExponent / 8
  let η := δ / 4
  have hδ : 0 < δ := div_pos p.roughExponent_pos (by norm_num)
  have hη : 0 < η := by dsimp only [η]; positivity
  have hPairs (k : (ι × κ) ⊕ Bool) (hk : k ∈ m.crossIndices) :
      CubeRootReferenceBound (1 + η) (U k) ∧ CubeRootReferenceBound (1 + η) (V k) :=
    ⟨(cubeRootMarkedComparison_crossContinuousReference_decay p pos neg hPos hNeg k hk).1 _ hη,
      (cubeRootMarkedComparison_crossContinuousReference_decay p pos neg hPos hNeg k hk).2 _ hη⟩
  have hT : CubeRootReferenceBound (1 - δ) (fun x β => m.comparisonSignal.reference x 1 β - T x β) := by
    dsimp only [m, T, δ]
    rw [cubeRootMarkedComparison_signal_eq]
    exact cubeRootLogReference_one_sub_continuous hGRH p
  obtain ⟨A, XA, hA, hXA, hFull⟩ := cubeRootMajorReferenceBound_uniform m.crossIndices T U V
    (cubeRootLogContinuousReference_decay p η hη) hPairs
  obtain ⟨B, XB, hB, hXB, hDifference⟩ := cubeRootMajorReferenceBound_uniform m.crossIndices
    (fun x β => m.comparisonSignal.reference x 1 β - T x β)
    (fun k x β => (m.crossFactors k).1.reference x 1 β - U k x β)
    (fun k x β => (m.crossFactors k).2.reference x 1 β - V k x β)
    hT (cubeRootMarkedComparison_crossReference_one_sub_continuous hGRH p pos neg hPos hNeg)
  obtain ⟨D, hD, hGauss⟩ := exists_norm_gaussPrincipal_le_scale hη
  let W := 2 + 4 * (m.crossIndices.card : ℝ)
  let C := W * (A + B) * B * D ^ 2
  refine ⟨C, max XA XB, by dsimp only [C, W]; positivity, hXA.trans (le_max_left _ _), ?_⟩
  intro x hx q hq hqζ β
  let M := (A + B) * x.X ^ (1 + η) / (1 + x.X * |β|)
  let E := B * x.X ^ (1 - δ) / (1 + x.X * |β|)
  let K := cubeRootMarkedMajorKernel p pos neg x β
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith only [x.two_le]
  have hM : 0 ≤ M := by dsimp only [M]; positivity
  have hE : 0 ≤ E := by dsimp only [E]; positivity
  have hDen : 0 < 1 + x.X * |β| := by positivity
  obtain ⟨hTC, hCC⟩ := hFull x ((le_max_left _ _).trans hx) β
  obtain ⟨hTD, hCD⟩ := hDifference x ((le_max_right _ _).trans hx) β
  have hPow : x.X ^ (1 - δ) ≤ x.X ^ (1 + η) :=
    Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hδ, hη])
  have hUp : A * x.X ^ (1 + η) / (1 + x.X * |β|) ≤ M :=
    div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right hB.le) (by positivity)) (by positivity)
  have hBound {u v : ℂ} (hu : ‖u - v‖ ≤ E) (hv : ‖v‖ ≤ A * x.X ^ (1 + η) / (1 + x.X * |β|)) :
      ‖u‖ ≤ M := by
    calc
      _ = ‖(u - v) + v‖ := by rw [sub_add_cancel]
      _ ≤ ‖u - v‖ + ‖v‖ := norm_add_le _ _
      _ ≤ E + A * x.X ^ (1 + η) / (1 + x.X * |β|) := add_le_add hu hv
      _ ≤ B * x.X ^ (1 + η) / (1 + x.X * |β|) + A * x.X ^ (1 + η) / (1 + x.X * |β|) :=
        add_le_add (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hPow hB.le) hDen.le) le_rfl
      _ = _ := by dsimp only [M]; ring
  have hT' : ‖m.comparisonSignal.reference x 1 β‖ ≤ M ∧
      ‖T x β‖ ≤ M ∧ ‖m.comparisonSignal.reference x 1 β - T x β‖ ≤ E :=
    ⟨hBound hTD hTC, hTC.trans hUp, hTD⟩
  have hCross' (k : (ι × κ) ⊕ Bool) (hk : k ∈ m.crossIndices) :
      ‖(m.crossFactors k).2.reference x 1 β‖ ≤ M ∧ ‖U k x β‖ ≤ M ∧
      ‖(m.crossFactors k).1.reference x 1 β - U k x β‖ ≤ E ∧
      ‖(m.crossFactors k).2.reference x 1 β - V k x β‖ ≤ E :=
    ⟨hBound (hCD k hk).2 (hCC k hk).2, (hCC k hk).1.trans hUp, (hCD k hk).1, (hCD k hk).2⟩
  have hOne : gaussPrincipal 1 = 1 := by simp [gaussPrincipal]
  have hUnit : ‖m.localMajorReference x 1 β - K‖ ≤ W * M * E := by
    have h := m.norm_localMajorReference_sub_scaled_kernel_le x 1 β T U V hM
      (by simpa only [hOne, one_mul] using hT') (by simpa only [hOne, one_mul] using hCross')
    change ‖m.localMajorReference x 1 β - m.continuousMajorKernel T U V x β‖ ≤
      (2 + 4 * (m.crossIndices.card : ℝ)) * M * E
    simpa only [hOne, one_pow, one_mul] using h
  have hζ₁ : p.roughExponent ≤ 1 := (min_le_left _ _).trans (by norm_num : (1 / 40 : ℝ) ≤ 1)
  have hqX : (q : ℝ) ≤ 2 * x.X := by
    calc
      _ ≤ x.X ^ p.roughExponent := hqζ
      _ ≤ x.X ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le hX₁ hζ₁
      _ ≤ _ := by rw [Real.rpow_one]; linarith only [hX]
  have hq₀ : 0 < (q : ℝ) := Nat.cast_pos.mpr (Nat.succ_le_iff.mp hq)
  have hG := hGauss x q (Nat.succ_le_iff.mp hq) hqX
  have hK : (cubeRootMarkedComparison p pos neg).localMajorReference x q β - gaussPrincipal q ^ 2 * K =
      gaussPrincipal q ^ 2 * (m.localMajorReference x 1 β - K) := by
    rw [cubeRootMarkedComparison_localMajorReference_eq_gaussPrincipal_sq p pos neg x hq hqζ β]
    dsimp only [m]
    ring
  change ‖(cubeRootMarkedComparison p pos neg).localMajorReference x q β - gaussPrincipal q ^ 2 * K‖ ≤ _
  rw [hK, norm_mul, norm_pow]
  calc
    _ ≤ (D * x.X ^ η / (q : ℝ)) ^ 2 * (W * M * E) :=
      mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) hG 2) hUnit (norm_nonneg _) (by positivity)
    _ = C * (x.X ^ (2 * η) * x.X ^ (1 + η) * x.X ^ (1 - δ)) /
        ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2) := by
      dsimp only [C, M, E]
      rw [div_pow, mul_pow, ← Real.rpow_mul_natCast hX.le]
      norm_num only [Nat.cast_ofNat]
      rw [mul_comm η 2]
      field_simp [hq₀.ne', hDen.ne']
    _ = _ := by
      have hExp : (2 * η + (1 + η)) + (1 - δ) = 2 - p.roughExponent / 32 := by dsimp only [η, δ]; ring
      rw [← Real.rpow_add hX (2 * η) (1 + η), ← Real.rpow_add hX (2 * η + (1 + η)) (1 - δ), hExp]
/-- Approximate the major-arc sum uniformly on a dyadic interval by the singular series times the continuous Fourier coefficient. -/
theorem cubeRootMarkedComparison_majorArcFiniteSum_approx (hGRH : DirichletLZerosOnLine)
    (p : CubeRootParameters c) (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ)
    (hPos : pos.SmoothWeights) (hNeg : neg.SmoothWeights) (ε : ℝ) (hε : 0 < ε) :
    let m := cubeRootMarkedComparison p pos neg
    ∃ Y : ℝ, 16 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      (∀ q ∈ Icc 1 x.Q0, IntegrableOn (m.localMajorReference x q) (Set.Icc (-x.majorRadius q) (x.majorRadius q))) ∧
      ∀ N : ℕ, x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X →
        ‖majorArcFiniteSum x (m.localMajorReference x) N -
          (singularSeries N : ℂ) * majorArcContinuousCoefficient (cubeRootMarkedMajorKernel p pos neg x) N‖ ≤
            ε * x.X := by
  let m := cubeRootMarkedComparison p pos neg
  let α := p.roughExponent / 2
  let ρ := p.roughExponent / 32
  have hα : 0 < α := half_pos p.roughExponent_pos
  have hα' : α < 1 / 3 := by
    have h := (min_le_left (1 / 40 : ℝ) (p.width / 2))
    change p.roughExponent ≤ 1 / 40 at h
    dsimp only [α]
    linarith only [h]
  have hρ : 0 < ρ := div_pos p.roughExponent_pos (by norm_num)
  have hF : mangoldtSignal.HasArcBounds := fun η hη => mangoldt_arcBounds hGRH η hη
  have hT : m.comparisonSignal.HasArcBounds := cubeRootMarkedComparison_hasArcBounds hGRH p pos neg
  have hCross := cubeRootMarkedComparison_cross_hasArcBounds hGRH p pos neg hPos.1 hNeg.1 hPos.2 hNeg.2
  refine m.majorArcFiniteSum_approx_of_decay hα hα' hρ (cubeRootMarkedMajorKernel p pos neg) hF hT hCross
    (measurable_cubeRootMarkedMajorKernel p pos neg) (cubeRootMarkedMajorKernel_decay p pos neg hPos hNeg) ?_ ε hε
  obtain ⟨C, X₀, hC, _, hApprox⟩ := cubeRootMarkedComparison_localMajorReference_sub_kernel hGRH p pos neg hPos hNeg
  refine ⟨C, X₀, hC, fun x hx q hq β _ => ?_⟩
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith only [x.two_le]
  have hQ := Finset.mem_Icc.mp hq
  have hqα : (q : ℝ) ≤ x.X ^ α := (Nat.cast_le.mpr hQ.2).trans (Nat.floor_le (by positivity))
  have hαζ : α ≤ p.roughExponent := by dsimp only [α]; linarith only [p.roughExponent_pos]
  have hqζ := hqα.trans (Real.rpow_le_rpow_of_exponent_le hX₁ hαζ)
  exact hApprox x hx q hQ.1 hqζ β

end LeanGoldbach
