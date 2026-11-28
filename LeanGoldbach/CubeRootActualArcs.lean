/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcBoxBounds

/-! Arc bounds for the signed comparison, its direct modes, and marked compensations. -/

noncomputable section

open Finset
open scoped ContDiff SchwartzMap

namespace LeanGoldbach

variable {c : CubeRootCase} {ι : Type*}

attribute [local irreducible] groupedMaxAtoms
/-- One constant and one starting scale give the arc bounds for every box in the finite family of smooth tuple weights. -/
private theorem cubeRootWeightedBox_uniformBounds (hGRH : DirichletLZerosOnLine)
    {τ : ℕ → Type*} (S : ∀ k, Finset (τ k))
    (G : ∀ k : ℕ, (Fin k → ℕ) → τ k → 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (cutoff : ∀ k : ℕ, τ k → Scale → Fin k → ℝ)
    (w : ∀ k : ℕ, (Fin k → ℕ) → τ k → Scale → (Fin k → ℝ) → ℝ)
    (hCut : ∃ Z : ℝ, ∀ (x : Scale), Z ≤ x.X → ∀ k a i, 8 ≤ cutoff k a x i)
    (hWeight : ∀ x k j a, CubeRootBoxWeight x (G k j a) (w k j a x))
    (hSingle : ∀ x k j a, a ∈ S k → k = 1 →
      ∀ t, (∀ i, 1 ≤ t i) → w k j a x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X →
      ∀ b ∈ cubeRootLogBoxes x, ∀ a ∈ S b.1,
        ArcBounds x (cubeRootWeightedBoxValue x (cutoff b.1 a x) (w b.1 b.2.1 a x) b.2.1 b.2.2)
          (cubeRootWeightedTupleReference x (cutoff b.1 a x) b.2.1
            (fun t => w b.1 b.2.1 a x t * cubeRootDyadicWeight b.2.2 t)) ε C := by
  classical
  let T := (Finset.Icc 1 groupedMaxAtoms).sigma (fun k => (roughExponents k groupedMaxAtoms).product (S k))
  have hData (s : T) :=
    cubeRootWeightedBox_arcBounds hGRH
      (⟨0, (Finset.mem_Icc.mp (Finset.mem_sigma.mp s.property).1).1⟩ : Fin s.val.1)
      (G s.val.1 s.val.2.1 s.val.2.2) ε hε
  choose C X₀ hC hX₀ hArc using hData
  obtain ⟨Z, hZ⟩ := hCut
  let Cmax := 1 + ∑ s : T, C s
  let Xmax := max Z (2 + ∑ s : T, X₀ s)
  have hCmax : 0 < Cmax :=
    zero_lt_one.trans_le (le_add_of_nonneg_right (Finset.sum_nonneg fun s _ => (hC s).le))
  have hXmax : 2 ≤ Xmax :=
    (le_add_of_nonneg_right (Finset.sum_nonneg fun s _ => zero_le_two.trans (hX₀ s))).trans (le_max_right _ _)
  refine ⟨Cmax, Xmax, hCmax, hXmax, ?_⟩
  intro x hx b hb a ha
  have hb' := Finset.mem_sigma.mp hb
  have hj := (Finset.mem_sigma.mp hb'.2).1
  let s : T := ⟨⟨b.1, (b.2.1, a)⟩, Finset.mem_sigma.mpr ⟨hb'.1, Finset.mem_product.mpr ⟨hj, ha⟩⟩⟩
  have hX' : X₀ s ≤ Xmax :=
    ((Finset.single_le_sum (fun l _ => zero_le_two.trans (hX₀ l)) (Finset.mem_univ s)).trans
      (le_add_of_nonneg_left zero_le_two)).trans (le_max_right _ _)
  have hC' : C s ≤ Cmax :=
    (Finset.single_le_sum (fun l _ => (hC l).le) (Finset.mem_univ s)).trans (le_add_of_nonneg_left zero_le_one)
  have hj' (i : Fin b.1) : 0 < b.2.1 i :=
    (Finset.mem_Icc.mp (Fintype.mem_piFinset.mp (Finset.mem_filter.mp hj).1 i)).1
  have hFinal := hArc s x (hX'.trans hx) (cutoff b.1 a x) (w b.1 b.2.1 a x) b.2.1 b.2.2
    (hZ x ((le_max_left _ _).trans hx) b.1 a) hj' (hWeight x b.1 b.2.1 a) (hSingle x b.1 b.2.1 a ha)
  exact (by simpa only [add_zero, Real.rpow_zero, mul_one] using
    hFinal.absorb_count (γ := 0) (D := Cmax) (by simpa only [Real.rpow_zero, mul_one] using hC'))
/-- At every sufficiently large scale the rough-prime cutoff is at least eight. -/
private theorem eventually_eight_le_cubeRootCutoff (p : CubeRootParameters c) :
    ∃ Z : ℝ, ∀ (x : Scale), Z ≤ x.X → 8 ≤ x.X ^ p.roughExponent := by
  refine ⟨(8 : ℝ) ^ p.roughExponent⁻¹, fun x hx => ?_⟩
  rw [← Real.rpow_inv_rpow (by norm_num : (0 : ℝ) ≤ 8) p.roughExponent_pos.ne']
  exact Real.rpow_le_rpow (by positivity) hx p.roughExponent_pos.le
/-- The logarithmic box is the weighted prime-tuple box with a common rough cutoff in every coordinate. -/
private theorem cubeRootLogBoxValue_eq_weighted (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} (j r : Fin k → ℕ) :
    cubeRootLogBoxValue x p j r =
      cubeRootWeightedBoxValue x (fun _ => x.X ^ p.roughExponent) (cubeRootLogTupleWeight x p) j r := by
  funext α
  unfold cubeRootLogBoxValue cubeRootWeightedBoxValue
  apply Finset.sum_congr rfl
  intro a _ha
  simp only [cubeRootLogTupleValue, Complex.ofReal_mul]
  ring
/-- Under Dirichlet GRH the logarithmic comparison signal satisfies the Farey arc bounds. -/
theorem cubeRootLogSignal_hasArcBounds (hGRH : DirichletLZerosOnLine) (p : CubeRootParameters c) :
    (cubeRootLogSignal p).HasArcBounds := by
  apply cubeRootLogSignal_hasArcBounds_of_dyadic
  intro ε hε
  let G (k : ℕ) (_j : Fin k → ℕ) (_a : Unit) :=
    logWindowSchwartz (cubeRootLogWindow p (k := k)) (contDiff_cubeRootLogWindow p k)
  let cutoff (k : ℕ) (_a : Unit) (x : Scale) (_i : Fin k) := x.X ^ p.roughExponent
  let w (k : ℕ) (_j : Fin k → ℕ) (_a : Unit) (x : Scale) := cubeRootLogTupleWeight x p (k := k)
  have hCut : ∃ Z : ℝ, ∀ (x : Scale), Z ≤ x.X → ∀ k a i, 8 ≤ cutoff k a x i := by
    obtain ⟨Z, hZ⟩ := eventually_eight_le_cubeRootCutoff p
    exact ⟨Z, fun x hx _ _ _ => hZ x hx⟩
  have hWeight (x : Scale) (k : ℕ) (j : Fin k → ℕ) (a : Unit) : CubeRootBoxWeight x (G k j a) (w k j a x) :=
    ⟨fun t ht => cubeRootLogTupleWeight_eq_zero_of_product_ge x p t ht.le,
      cubeRootLogTupleWeight_eq_logWindowSchwartz x p⟩
  have hSingle (x : Scale) (k : ℕ) (j : Fin k → ℕ) (a : Unit) (hk : k = 1) :
      ∀ t, (∀ i, 1 ≤ t i) → w k j a x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X := by
    subst k
    exact cubeRootLogTupleWeight_fin_one_support x p
  obtain ⟨C, X₀, hC, hX₀, hBox⟩ := cubeRootWeightedBox_uniformBounds hGRH
    (fun _ => (Finset.univ : Finset Unit)) G cutoff w hCut hWeight
    (fun x k j a _ => hSingle x k j a) ε hε
  refine ⟨C, X₀, hC, hX₀, fun x hx b hb => ?_⟩
  change ArcBounds x (cubeRootLogBoxValue x p b.2.1 b.2.2) (cubeRootLogBoxReference x p b.2.1 b.2.2) ε C
  rw [cubeRootLogBoxValue_eq_weighted]
  exact hBox x hx b hb () (Finset.mem_univ _)
/-- Under GRH a smooth window on a signed part of the tuple expansion gives a signal with arc bounds. -/
theorem cubeRootWindowSignal_hasArcBounds (hGRH : DirichletLZerosOnLine) (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ) (hWindow : ∀ k j, ContDiff ℝ ∞ (window k j)) :
    (cubeRootCoefficientSignal (fun x => cubeRootWindowCoefficient x p part window)
      (fun x => cubeRootWindowReference x p part window)
      (fun x => measurable_cubeRootWindowReference x p part (fun k j => (hWindow k j).continuous.measurable))).HasArcBounds := by
  apply cubeRootWindowSignal_hasArcBounds_of_dyadic p part window hWindow
  intro ε hε
  let G (k : ℕ) (j : Fin k → ℕ) (_a : Unit) :=
    logWindowSchwartz (cubeRootPartLogWindow p part (window k j))
      (contDiff_cubeRootPartLogWindow p part (window k j) (hWindow k j))
  let cutoff (k : ℕ) (_a : Unit) (x : Scale) (_i : Fin k) := x.X ^ p.roughExponent
  let w (k : ℕ) (j : Fin k → ℕ) (_a : Unit) (x : Scale) := cubeRootWindowTupleWeight x p part window j
  have hCut : ∃ Z : ℝ, ∀ (x : Scale), Z ≤ x.X → ∀ k a i, 8 ≤ cutoff k a x i := by
    obtain ⟨Z, hZ⟩ := eventually_eight_le_cubeRootCutoff p
    exact ⟨Z, fun x hx _ _ _ => hZ x hx⟩
  have hWeight (x : Scale) (k : ℕ) (j : Fin k → ℕ) (a : Unit) : CubeRootBoxWeight x (G k j a) (w k j a x) := by
    refine ⟨?_, cubeRootPartTupleWeight_mul_eq_logWindowSchwartz x p part (window k j) (hWindow k j)⟩
    intro t ht
    simp [w, cubeRootWindowTupleWeight, cubeRootPartTupleWeight, roughProductWindow_zero_of_ge x ht.le]
  have hSingle (x : Scale) (k : ℕ) (j : Fin k → ℕ) (a : Unit) (hk : k = 1) :
      ∀ t, (∀ i, 1 ≤ t i) → w k j a x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X := by
    subst k
    exact cubeRootWindowTupleWeight_fin_one_support x p part window j
  obtain ⟨C, X₀, hC, hX₀, hBox⟩ := cubeRootWeightedBox_uniformBounds hGRH
    (fun _ => (Finset.univ : Finset Unit)) G cutoff w hCut hWeight
    (fun x k j a _ => hSingle x k j a) ε hε
  exact ⟨C, X₀, hC, hX₀, fun x hx b hb => hBox x hx b hb () (Finset.mem_univ _)⟩
/-- Under GRH a smooth compensation mark gives a signal with arc bounds. -/
theorem cubeRootMarkedSignal_hasArcBounds (hGRH : DirichletLZerosOnLine)
    (s : CubeRootMarkedSide ι) (p : CubeRootParameters c) (a : ι)
    (hMark : ∀ k I, ContDiff ℝ ∞ (s.mark a k I)) : (s.markSignal p a).HasArcBounds := by
  apply cubeRootMarkedSignal_hasArcBounds_of_dyadic s p a hMark
  intro ε hε
  let G (k : ℕ) (j : Fin k → ℕ) (I : Finset (Fin k)) :=
    logWindowSchwartz (fun θ => cubeRootDeletionProduct p θ * cubeRootMarkedMultiplier p (s.mark a) I j θ /
      (k.factorial : ℝ)) (((contDiff_cubeRootDeletionProduct p k).mul
        (contDiff_cubeRootMarkedMultiplier p (s.mark a) I j (hMark k I))).div_const _)
  let cutoff (k : ℕ) (I : Finset (Fin k)) (x : Scale) := cubeRootMarkedCutoff x p p.compensationRoughExponent I
  let w (k : ℕ) (j : Fin k → ℕ) (I : Finset (Fin k)) (x : Scale) := cubeRootMarkedTupleWeight x p (s.mark a) I j
  have hCut : ∃ Z : ℝ, ∀ (x : Scale), Z ≤ x.X → ∀ k I i, 8 ≤ cutoff k I x i := by
    obtain ⟨Z, hZ⟩ := eventually_eight_le_cubeRootCutoff p
    refine ⟨Z, fun x hx k I i => (hZ x hx).trans ?_⟩
    apply Real.rpow_le_rpow_of_exponent_le (by linarith only [x.two_le])
    split_ifs
    · exact le_rfl
    · exact p.compensationRoughExponent_bounds.1.le
  have hWeight (x : Scale) (k : ℕ) (j : Fin k → ℕ) (I : Finset (Fin k)) : CubeRootBoxWeight x (G k j I) (w k j I x) := by
    refine ⟨?_, cubeRootMarkedTupleWeight_eq_logWindowSchwartz x p (s.mark a) I j (hMark k I)⟩
    intro t ht
    simp [w, cubeRootMarkedTupleWeight, cubeRootTupleBaseWeight, roughProductWindow_zero_of_ge x ht.le]
  have hSingle (x : Scale) (k : ℕ) (j : Fin k → ℕ) (I : Finset (Fin k))
      (hI : I ∈ groupedMarkSets k .compensation) (hk : k = 1) :
      ∀ t, (∀ i, 1 ≤ t i) → w k j I x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X := by
    have h := groupedMarkSets_compensation_two_le hI
    omega
  obtain ⟨C, X₀, hC, hX₀, hBox⟩ := cubeRootWeightedBox_uniformBounds hGRH
    (fun k => groupedMarkSets k .compensation) G cutoff w hCut hWeight hSingle ε hε
  let D := ((2 : ℝ) ^ groupedMaxAtoms) ^ 2 * C
  refine ⟨D, X₀, by dsimp only [D]; positivity, hX₀, fun x hx b hb => ?_⟩
  let I := groupedMarkSets b.1 .compensation
  let f (J : Finset (Fin b.1)) := cubeRootWeightedBoxSignal (cutoff b.1 J) (w b.1 b.2.1 J)
    (fun x => measurable_cubeRootMarkedTupleWeight x p J b.2.1 (s.measurable_mark a b.1 J)) b.2.1 b.2.2
  have hF (J : Finset (Fin b.1)) (hJ : J ∈ I) : ArcBounds x ((f J).value x) ((f J).reference x) ε C :=
    hBox x hx b hb J hJ
  have hBc := ArcBounds.finsetSum x I f hC.le hF
  have hK := (Finset.mem_Icc.mp (Finset.mem_sigma.mp hb).1).2
  have hI : (I.card : ℝ) ≤ (2 : ℝ) ^ groupedMaxAtoms := by
    have hCard : I.card ≤ (2 : ℕ) ^ b.1 := by
      unfold I groupedMarkSets
      refine (Finset.card_le_card (Finset.erase_subset _ _)).trans ((Finset.card_le_card
        (Finset.erase_subset _ _)).trans_eq ?_)
      rw [Finset.card_powerset, Finset.card_univ, Fintype.card_fin]
    exact_mod_cast hCard.trans (Nat.pow_le_pow_right (by decide) hK)
  have hD : (I.card : ℝ) ^ 2 * C ≤ D :=
    mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (Nat.cast_nonneg _) hI 2) hC.le
  change ArcBounds x ((ArcSignal.finsetSum I f).value x) ((ArcSignal.finsetSum I f).reference x) ε D
  simpa only [add_zero] using hBc.absorb_count (γ := 0) (D := D)
    (by simpa only [Real.rpow_zero, mul_one] using hD)
/-- Under Dirichlet GRH the signed comparison signal satisfies the arc bounds for any two marked sides. -/
theorem cubeRootMarkedComparison_hasArcBounds (hGRH : DirichletLZerosOnLine) (p : CubeRootParameters c)
    {κ : Type*} (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) :
    (cubeRootMarkedComparison p pos neg).comparisonSignal.HasArcBounds := by
  rw [cubeRootMarkedComparison_signal_eq]
  exact cubeRootLogSignal_hasArcBounds hGRH p
/-- Both factors in every selected cross term satisfy the arc bounds for the same smooth marks under GRH. -/
theorem cubeRootMarkedComparison_cross_hasArcBounds (hGRH : DirichletLZerosOnLine) (p : CubeRootParameters c)
    {κ : Type*} (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ)
    (hPos : ∀ i ∈ pos.modes, (∀ k j, ContDiff ℝ ∞ (pos.window i k j)) ∧
      (∀ k I, ContDiff ℝ ∞ (pos.mark i k I)))
    (hNeg : ∀ j ∈ neg.modes, (∀ k l, ContDiff ℝ ∞ (neg.window j k l)) ∧
      (∀ k I, ContDiff ℝ ∞ (neg.mark j k I)))
    (hPosBoundary : ∀ k j, ContDiff ℝ ∞ (pos.boundary k j))
    (hNegBoundary : ∀ k j, ContDiff ℝ ∞ (neg.boundary k j)) :
    let m := cubeRootMarkedComparison p pos neg
    ∀ k ∈ m.crossIndices, (m.crossFactors k).1.HasArcBounds ∧ (m.crossFactors k).2.HasArcBounds := by
  let m := cubeRootMarkedComparison p pos neg
  change ∀ k ∈ m.crossIndices, (m.crossFactors k).1.HasArcBounds ∧ (m.crossFactors k).2.HasArcBounds
  exact m.cross_hasArcBounds
    (fun i hi => ⟨cubeRootWindowSignal_hasArcBounds hGRH p .positive (pos.window i) (hPos i hi).1,
      cubeRootMarkedSignal_hasArcBounds hGRH pos p i (hPos i hi).2⟩)
    (fun j hj => ⟨cubeRootWindowSignal_hasArcBounds hGRH p .negative (neg.window j) (hNeg j hj).1,
      cubeRootMarkedSignal_hasArcBounds hGRH neg p j (hNeg j hj).2⟩)
    (cubeRootWindowSignal_hasArcBounds hGRH p .positive pos.boundary hPosBoundary)
    (cubeRootWindowSignal_hasArcBounds hGRH p .negative neg.boundary hNegBoundary)

end LeanGoldbach
