/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootBilinear
import LeanGoldbach.CubeRootRoughPrefix

/-! Summing the Type I and bilinear terms on one block of actual samples. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Enlarging the exponent loss weakens the dual-height sample bound. -/
theorem DualHeightSampleBound.mono_exponent {x : Scale} {p : DualHeightParameters} {ι : Type*}
    {S : DualHeightSamples x p ι} {η η' A : ℝ} (h : DualHeightSampleBound S η A)
    (hη : η ≤ η') (hA : 0 ≤ A) : DualHeightSampleBound S η' A := by
  have hX : 1 ≤ x.X := by linarith [x.two_le]
  constructor
  · intro q
    exact (h.1 q).trans (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_le hX (add_le_add_right hη _)) hA)
  · intro k z hk hkX hz hz'
    exact (h.2 k z hk hkX hz hz').trans (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX (add_le_add_right hη _)) hA)
      (by positivity))

/-- A first factor is small in average on every block satisfying both
geometric counts and the two-height sample cutoff. -/
def HasDualHeightMeanSaving (p : DualHeightParameters) (F : Scale → Circle → ℂ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ η : ℝ, 0 < η ∧ ∀ A : ℝ, 0 < A →
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι) (γ : ℝ),
      Y ≤ x.X → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
      DualHeightSampleBound S η A →
      (∑ i ∈ S.indices, ‖F x (S.point i)‖) ≤ ε * (S.indices.card : ℝ) * x.dualHeight S.layer.a

namespace HasDualHeightMeanSaving

variable {p : DualHeightParameters} {F G : Scale → Circle → ℂ}
/-- Pointwise equal signals have the same dual-height mean saving. -/
theorem congr (hF : HasDualHeightMeanSaving p F) (hEq : ∀ x θ, F x θ = G x θ) :
    HasDualHeightMeanSaving p G := by
  have h : F = G := funext (fun x => funext (hEq x))
  rwa [← h]
/-- Agreement at all sufficiently large scales transfers the dual-height mean saving. -/
theorem congr_eventually (hF : HasDualHeightMeanSaving p F)
    (hEq : ∃ Z : ℝ, ∀ (x : Scale), Z ≤ x.X → ∀ θ, F x θ = G x θ) : HasDualHeightMeanSaving p G := by
  obtain ⟨Z, hZ⟩ := hEq
  intro ε hε
  obtain ⟨η, hη, hBounds⟩ := hF ε hε
  refine ⟨η, hη, fun A hA => ?_⟩
  obtain ⟨Y, hY, hF⟩ := hBounds A hA
  refine ⟨max Y Z, hY.trans (le_max_left _ _), fun x ι S γ hx hBlock hCard hSamples => ?_⟩
  simpa only [hZ x ((le_max_right Y Z).trans hx)] using
    hF x S γ ((le_max_left Y Z).trans hx) hBlock hCard hSamples
/-- The stated uniform pointwise estimate implies the required mean saving. -/
theorem of_uniform_bound (p : DualHeightParameters) (F : Scale → Circle → ℂ) {r : ℝ}
    (hr : r < 3 / 4 - p.delta / 2)
    (hBound : ∃ C Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ θ, ‖F x θ‖ ≤ C * x.X ^ r) :
    HasDualHeightMeanSaving p F := by
  obtain ⟨C, Y, hY, hW⟩ := hBound
  let s := 3 / 4 - p.delta / 2
  have hs : 0 < s - r := sub_pos.mpr hr
  have hLimit : Filter.Tendsto (fun X : ℝ => C * X ^ (-(s - r))) Filter.atTop (nhds 0) := by
    simpa only [mul_zero] using (tendsto_rpow_neg_atTop hs).const_mul C
  intro ε hε
  obtain ⟨Z, hZ⟩ := Filter.eventually_atTop.mp (hLimit.eventually_le_const hε)
  refine ⟨1, zero_lt_one, fun A _ => ⟨max Y Z, hY.trans (le_max_left _ _), ?_⟩⟩
  intro x ι S γ hx _ _ _
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hPoint (θ : Circle) : ‖F x θ‖ ≤ ε * x.dualHeight S.layer.a := calc
    _ ≤ C * x.X ^ r := hW x ((le_max_left Y Z).trans hx) θ
    _ = (C * x.X ^ (-(s - r))) * x.X ^ s := by
      rw [mul_assoc, ← Real.rpow_add hX, neg_sub, sub_add_cancel]
    _ ≤ ε * x.X ^ s := mul_le_mul_of_nonneg_right (hZ x.X ((le_max_right Y Z).trans hx)) (Real.rpow_nonneg hX.le _)
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_le hX₁ (by dsimp only [s]; linarith only [S.layer.a_le_delta])) hε.le
  calc
    _ ≤ ∑ _i ∈ S.indices, ε * x.dualHeight S.layer.a := Finset.sum_le_sum (fun i _ => hPoint (S.point i))
    _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]; ring
/-- The zero signal satisfies the dual-height mean saving. -/
theorem zero (p : DualHeightParameters) : HasDualHeightMeanSaving p (fun _ _ => 0) := by
  refine fun ε hε => ⟨1, zero_lt_one, fun A _ => ⟨2, le_rfl, ?_⟩⟩
  intro x ι S γ _ _ _ _
  simp only [norm_zero, Finset.sum_const_zero]
  exact mul_nonneg (mul_nonneg hε.le (Nat.cast_nonneg _)) (x.dualHeight_pos _).le
/-- Adding two signals with dual-height mean saving preserves the saving. -/
theorem add (hF : HasDualHeightMeanSaving p F) (hG : HasDualHeightMeanSaving p G) :
    HasDualHeightMeanSaving p (fun x θ => F x θ + G x θ) := by
  intro ε hε
  obtain ⟨ζ, hζ, hF⟩ := hF (ε / 2) (half_pos hε)
  obtain ⟨η, hη, hG⟩ := hG (ε / 2) (half_pos hε)
  refine ⟨min ζ η, lt_min hζ hη, fun A hA => ?_⟩
  obtain ⟨Y, hY, hF⟩ := hF A hA
  obtain ⟨Z, _, hG⟩ := hG A hA
  refine ⟨max Y Z, hY.trans (le_max_left _ _), ?_⟩
  intro x ι S γ hx hBlock hCard hs
  have hFin := hF x S γ ((le_max_left Y Z).trans hx) hBlock hCard (hs.mono_exponent (min_le_left _ _) hA.le)
  have hGin := hG x S γ ((le_max_right Y Z).trans hx) hBlock hCard (hs.mono_exponent (min_le_right _ _) hA.le)
  calc
    _ ≤ (∑ i ∈ S.indices, ‖F x (S.point i)‖) + ∑ i ∈ S.indices, ‖G x (S.point i)‖ := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_le_sum (fun _ _ => norm_add_le _ _)
    _ ≤ _ := (add_le_add hFin hGin).trans_eq (by ring)
/-- Negating a signal preserves its dual-height mean saving. -/
theorem neg (hF : HasDualHeightMeanSaving p F) : HasDualHeightMeanSaving p (fun x θ => -F x θ) := by
  simpa only [HasDualHeightMeanSaving, norm_neg] using hF
/-- Subtracting two signals with dual-height mean saving preserves the saving. -/
theorem sub (hF : HasDualHeightMeanSaving p F) (hG : HasDualHeightMeanSaving p G) :
    HasDualHeightMeanSaving p (fun x θ => F x θ - G x θ) := by
  simpa only [sub_eq_add_neg] using hF.add hG.neg
/-- A finite sum of signals with the prescribed mean saving retains the saving. -/
theorem finsetSum {κ : Type*} (I : Finset κ) (F : κ → Scale → Circle → ℂ)
    (hF : ∀ k ∈ I, HasDualHeightMeanSaving p (F k)) :
    HasDualHeightMeanSaving p (fun x θ => ∑ k ∈ I, F k x θ) := by
  classical
  induction I using Finset.induction_on with
  | empty => simpa only [Finset.sum_empty] using zero p
  | insert k I hk ih =>
    simp only [Finset.sum_insert hk]
    exact (hF k (mem_insert_self _ _)).add (ih (fun j hj => hF j (mem_insert_of_mem hj)))
/-- The sampled mean estimate yields simultaneous large-value exclusion for the indicated signals. -/
theorem excludes {f : ArcSignal} (hF : HasDualHeightMeanSaving p f.value) (g : ArcSignal) :
    HasDualHeightExclusion p f g := by
  obtain ⟨η, hη, hBound⟩ := hF (1 / 4) (by norm_num)
  refine ⟨η, hη, fun A hA => ?_⟩
  obtain ⟨Y, hY, hAvg⟩ := hBound A hA
  refine ⟨Y, hY, fun x ι S γ hx hBlock hLarge hSamples => ?_⟩
  by_contra! hCard
  have hUpper := hAvg x S γ hx hBlock hCard hSamples
  have hLower : (S.indices.card : ℝ) * (x.dualHeight S.layer.a / 2) ≤
      ∑ i ∈ S.indices, ‖f.value x (S.point i)‖ := by
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    exact Finset.sum_le_sum fun i hi => (hLarge i hi).1
  have hPos : (0 : ℝ) < S.indices.card :=
    (Real.rpow_pos_of_pos (by linarith [x.two_le] : 0 < x.X) _).trans_le hCard
  nlinarith only [hLower.trans hUpper, mul_pos hPos (x.dualHeight_pos S.layer.a)]

end HasDualHeightMeanSaving

/-- A finite collection of Type I boxes, all with the allowed outer length
and total amplitude, saves a power on every sufficiently large block. -/
theorem hasDualHeightMeanSaving_of_typeIExpansion (p : DualHeightParameters) (B : ℕ)
    (F : Scale → Circle → ℂ)
    (hExpand : ∀ η : ℝ, 0 < η → ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X →
      ∃ (I : Finset ℕ) (b : ℕ → CubeRootTypeIBox) (amplitude : ℕ → ℂ),
        (∀ k ∈ I, ((b k).M : ℝ) ≤ x.X ^ (3 / 4 - p.delta / 2 - p.sigma / 2) ∧ (b k).WeightsBounded x B η) ∧
        (∑ k ∈ I, ‖amplitude k‖) ≤ x.X ^ (p.sigma / 8) ∧
        (∀ θ, F x θ = ∑ k ∈ I, amplitude k * (b k).value x θ)) : HasDualHeightMeanSaving p F := by
  intro ε hε
  obtain ⟨η, C, hη, _, hTypeI⟩ := hasCubeRootTypeIFinsetBound p B
  obtain ⟨Y, _, hExpansion⟩ := hExpand η hη
  have hσ : 0 < p.sigma / 4 := div_pos p.sigma_pos (by norm_num)
  have hLimit : Filter.Tendsto (fun X : ℝ => C * X ^ (-(p.sigma / 4))) Filter.atTop (nhds 0) := by
    simpa only [mul_zero] using (tendsto_rpow_neg_atTop hσ).const_mul C
  obtain ⟨Z, hZ⟩ := Filter.eventually_atTop.mp (hLimit.eventually_le_const hε)
  refine ⟨η, hη, fun A hA => ?_⟩
  obtain ⟨X₀, hX₀, hBound⟩ := hTypeI η A le_rfl hA
  refine ⟨max X₀ (max Y Z), hX₀.trans (le_max_left _ _), ?_⟩
  intro x ι S γ hx hBlock hCard hSamples
  have hx₀ := (le_max_left X₀ (max Y Z)).trans hx
  have hxY := (le_max_left Y Z).trans ((le_max_right X₀ (max Y Z)).trans hx)
  have hxZ := (le_max_right Y Z).trans ((le_max_right X₀ (max Y Z)).trans hx)
  obtain ⟨I, b, a, hBoxes, hAmp, hEq⟩ := hExpansion x hxY
  have hPoint (i : ι) (hi : i ∈ S.indices) : ‖F x (S.point i)‖ ≤ ε * x.dualHeight S.layer.a := by
    rw [hEq]
    calc
      _ ≤ C * x.dualHeight S.layer.a * x.X ^ (-(p.sigma / 4)) :=
        hBound x S γ hx₀ hBlock hCard hSamples I b (fun k _ => a k) hBoxes (fun _ _ => hAmp) i hi
      _ = (C * x.X ^ (-(p.sigma / 4))) * x.dualHeight S.layer.a := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (hZ x.X hxZ) (x.dualHeight_pos _).le
  calc
    _ ≤ ∑ _i ∈ S.indices, ε * x.dualHeight S.layer.a := Finset.sum_le_sum hPoint
    _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]; ring

/-- The long portion of the smooth rough divisor expansion contributes a
single Type I box even when the other factors vary over all marked tuples. -/
theorem hasDualHeightMeanSaving_longRoughProducts (p : DualHeightParameters) (k B : ℕ)
    (y : Scale → ℝ) (I : Scale → Finset (Fin k → ℕ)) (outer : Scale → (Fin k → ℕ) → ℕ)
    (weight : Scale → (Fin k → ℕ) → ℕ → ℂ)
    (hOuter : ∀ (x : Scale), ∀ t ∈ I x, 1 ≤ outer x t ∧ ∀ i, t i ∣ outer x t)
    (hWeight : ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X →
      ∀ t ∈ I x, ∀ d ∈ Icc 1 (x.H0 / outer x t / p.longTypeICutoff x),
        ‖weight x t (d * (x.H0 / (outer x t * d)))‖ +
          (∑ j ∈ Ico 1 (x.H0 / (outer x t * d)), ‖weight x t (d * (j + 1)) - weight x t (d * j)‖) ≤ x.log ^ B) :
    HasDualHeightMeanSaving p (fun x θ => ∑ t ∈ I x,
      cubeRootLongRoughSum x (y x) (p.longTypeICutoff x) (outer x t) (weight x t) θ) := by
  apply hasDualHeightMeanSaving_of_typeIExpansion p B
  intro η hη
  obtain ⟨Y, hY, hLen⟩ := p.eventually_longTypeI_outerLength_le
  obtain ⟨Z, _, hCoef⟩ := eventually_cubeRootLongRoughProductsBox_weightsBounded k B hη
  obtain ⟨T, _, hVar⟩ := hWeight
  refine ⟨max Y (max Z T), hY.trans (le_max_left _ _), fun x hx => ?_⟩
  have hxY := (le_max_left Y (max Z T)).trans hx
  have hxZ := (le_max_left Z T).trans ((le_max_right Y (max Z T)).trans hx)
  have hxT := (le_max_right Z T).trans ((le_max_right Y (max Z T)).trans hx)
  let b := cubeRootLongRoughProductsBox x (y x) (p.longTypeICutoff x) (I x) (outer x) (weight x)
  refine ⟨{0}, fun _ => b, fun _ => 1, fun _ _ => ⟨hLen x hxY, ?_⟩, ?_, ?_⟩
  · exact hCoef x hxZ (y x) (p.longTypeICutoff x) (I x) (outer x) (weight x) (hOuter x) (hVar x hxT)
  · simp only [Finset.sum_singleton, norm_one]
    exact Real.one_le_rpow (by linarith [x.two_le]) (by linarith only [p.sigma_pos])
  · intro θ
    simp only [Finset.sum_singleton, one_mul]
    exact (cubeRootLongRoughProductsBox_value x (y x) (p.one_le_longTypeICutoff x)
      (I x) (outer x) (weight x) θ (fun t ht => (hOuter x t ht).1)).symm

/-- Bilinear terms are summed with their coefficient sequences fixed on the
entire sample block. The weights of the separated terms may cost a small power. -/
theorem hasDualHeightMeanSaving_of_bilinearExpansion (p : DualHeightParameters)
    (hBilinear : HasCubeRootBilinearEstimate p) (F : Scale → Circle → ℂ)
    (hExpand : ∀ η τ : ℝ, 0 < η → 0 < τ → ∃ Y : ℝ, 2 ≤ Y ∧
      ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι), Y ≤ x.X →
        ∃ (I : Finset ℕ) (b : ℕ → BilinearBox) (c w : ℕ → ℕ → ℂ) (amplitude : ℕ → ℂ),
          (∀ k ∈ I, (b k).productScale ≤ x.X * x.log ^ 2 ∧ (b k).CoefficientsBounded (c k) (w k) (x.X ^ η) ∧
            (p.delta - S.layer.b + p.sigma < (b k).deficit x ∨ (b k).cubeRootWindow x p)) ∧
          (∑ k ∈ I, ‖amplitude k‖) ≤ x.X ^ τ ∧
          (∀ θ, F x θ = ∑ k ∈ I, amplitude k * (b k).exponentialSum x (c k) (w k) θ)) :
    HasDualHeightMeanSaving p F := by
  intro ε hε
  obtain ⟨η, ρ, hη, hρ, hBilinear⟩ := hBilinear
  obtain ⟨Y, _, hExpansion⟩ := hExpand η (ρ / 2) hη (half_pos hρ)
  refine ⟨η, hη, fun A hA => ?_⟩
  obtain ⟨C, X₀, hC, hX₀, hBound⟩ := hBilinear A hA
  have hLimit : Filter.Tendsto (fun X : ℝ => C * X ^ (-(ρ / 2))) Filter.atTop (nhds 0) := by
    simpa only [mul_zero] using (tendsto_rpow_neg_atTop (half_pos hρ)).const_mul C
  obtain ⟨Z, hZ⟩ := Filter.eventually_atTop.mp (hLimit.eventually_le_const hε)
  refine ⟨max X₀ (max Y Z), hX₀.trans (le_max_left _ _), ?_⟩
  intro x ι S γ hx hBlock hCard hSamples
  have hx₀ := (le_max_left X₀ (max Y Z)).trans hx
  have hxY := (le_max_left Y Z).trans ((le_max_right X₀ (max Y Z)).trans hx)
  have hxZ := (le_max_right Y Z).trans ((le_max_right X₀ (max Y Z)).trans hx)
  obtain ⟨I, b, c, w, a, hBoxes, hAmplitude, hEq⟩ := hExpansion x S hxY
  let H := x.dualHeight S.layer.a
  let R : ℝ := S.indices.card
  let K := C * R * H * x.X ^ (-ρ)
  let T (k : ℕ) (i : ι) := (b k).exponentialSum x (c k) (w k) (S.point i)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hR : 0 ≤ R := Nat.cast_nonneg _
  have hH : 0 ≤ H := (x.dualHeight_pos _).le
  have hK : 0 ≤ K := by dsimp only [K]; positivity
  calc
    _ ≤ ∑ i ∈ S.indices, ∑ k ∈ I, ‖a k‖ * ‖T k i‖ := by
      refine Finset.sum_le_sum (fun i _ => ?_)
      rw [hEq]
      simpa only [norm_mul, T] using (norm_sum_le I (fun k => a k * T k i))
    _ = ∑ k ∈ I, ‖a k‖ * ∑ i ∈ S.indices, ‖T k i‖ := by
      rw [Finset.sum_comm]
      simp only [Finset.mul_sum]
    _ ≤ ∑ k ∈ I, ‖a k‖ * K := by
      refine Finset.sum_le_sum (fun k hk => ?_)
      obtain ⟨hScale, hCoef, hWindow⟩ := hBoxes k hk
      exact mul_le_mul_of_nonneg_left
        (hBound x S (b k) (c k) (w k) γ hx₀ hBlock hCard hSamples hScale hCoef hWindow) (norm_nonneg _)
    _ = (∑ k ∈ I, ‖a k‖) * K := (Finset.sum_mul _ _ _).symm
    _ ≤ x.X ^ (ρ / 2) * K := mul_le_mul_of_nonneg_right hAmplitude hK
    _ = (C * x.X ^ (-(ρ / 2))) * R * H := by
      dsimp only [K]
      have hPower : x.X ^ (ρ / 2) * x.X ^ (-ρ) = x.X ^ (-(ρ / 2)) := by
        rw [← Real.rpow_add hX]
        congr 1
        ring
      linear_combination C * R * H * hPower
    _ ≤ _ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (hZ x.X hxZ) hR) hH

end LeanGoldbach
