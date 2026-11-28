/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcPartition
import LeanGoldbach.CubeRootMajorReplacement

/-! Ordinary and higher-power coordinates on the normalized Mellin boxes. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff
open scoped ENNReal

namespace LeanGoldbach
/-- Prime-box amplitude formed by multiplying the box weight by the smooth rough-prime window. -/
def cubeRootPrimeBoxWeight (Y cutoff : ℝ) (w : ℝ → ℂ) (u : ℝ) : ℂ :=
  w u * (groupedPrimeWindow cutoff (Y * u) : ℂ)
/-- Inserting the prime window preserves uniform derivative bounds on the box weight. -/
theorem smoothBoxWeight_cubeRootPrimeBoxWeight (bounds : ℕ → ℝ) :
    ∃ B : ℕ → ℝ, ∀ (Y cutoff : ℝ) (w : ℝ → ℂ),
      0 ≤ Y → 0 < cutoff → SmoothBoxWeight bounds w →
      SmoothBoxWeight B (cubeRootPrimeBoxWeight Y cutoff w) := by
  obtain ⟨B, hB⟩ := smoothBoxWeight_mul_affine_cutoff bounds
  refine ⟨B, fun Y cutoff w hY hcutoff hw => ?_⟩
  convert hB w (Y / cutoff) hw (div_nonneg hY hcutoff.le) using 1
  ext u
  simp only [cubeRootPrimeBoxWeight, groupedPrimeWindow]
  rw [mul_div_right_comm]

/-- A free ordinary-prime coordinate. Its unit filter is the modulus still
present at this coordinate, while the twist uses the final residual modulus. -/
def cubeRootOrdinaryPrimeMellin {v : ℕ} [NeZero v] (χ : DirichletCharacter ℂ v)
    (r : ℕ) (Y cutoff : ℝ) (w : ℝ → ℂ) (t : ℝ) : ℂ :=
  ∑ a ∈ ((Icc 2 ⌊2 * Y⌋₊).filter Nat.Prime).filter (fun a => a.Coprime r),
    cubeRootPrimeBoxWeight Y cutoff w ((a : ℝ) / Y) * χ (a : ZMod v) *
      mellinBoxPhase t ((a : ℝ) / Y)
/-- Continuous Mellin integral for a windowed prime box at physical scale Y. -/
def cubeRootContinuousPrimeMellin (Y cutoff : ℝ) (w : ℝ → ℂ) (t : ℝ) : ℂ :=
  (Y : ℂ) * ∫ u in Set.Icc (1 / 2 : ℝ) 2,
    (normalizedPrimeContinuousWeight Y (cubeRootPrimeBoxWeight Y cutoff w) u / (u : ℂ)) *
      mellinBoxPhase t u
/-- Under Dirichlet GRH, bound the error of replacing the twisted ordinary-prime Mellin sum by its principal contribution. -/
theorem norm_cubeRootOrdinaryPrimeMellin_sub_principal (hGRH : DirichletLZerosOnLine)
    (bounds : ℕ → ℝ) (B ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (q r v : ℕ) [NeZero v]
      (χ : DirichletCharacter ℂ v) (Y cutoff t : ℝ) (w : ℝ → ℂ),
      r ∣ q → v ∣ r → 0 < q → (q : ℝ) ≤ 2 * x.X → 4 ≤ Y → Y ≤ x.X ^ B →
      0 < cutoff → |t| ≤ x.X ^ B → SmoothBoxWeight bounds w →
      ‖cubeRootOrdinaryPrimeMellin χ r Y cutoff w t -
        (if χ = 1 then cubeRootContinuousPrimeMellin Y cutoff w t else 0)‖ ≤
          C * x.X ^ ε * Real.sqrt Y := by
  obtain ⟨D, hD⟩ := smoothBoxWeight_cubeRootPrimeBoxWeight bounds
  obtain ⟨C, hC, hTwist⟩ := centeredPrimeTwist_bound hGRH D B ε hε
  obtain ⟨A, hA, hDiv⟩ := TauCeti.exists_pos_card_divisors_le_rpow hε
  let K := A * (2 : ℝ) ^ ε * max 0 (D 0)
  have hK : 0 ≤ K := by dsimp only [K]; positivity
  refine ⟨C + K, by linarith, fun x q r v _ χ Y cutoff t w hr hv hq hqX hY hYX hc ht hw => ?_⟩
  let ψ := cubeRootPrimeBoxWeight Y cutoff w
  let S := (Icc 2 ⌊2 * Y⌋₊).filter Nat.Prime
  let f (a : ℕ) := ψ ((a : ℝ) / Y) * χ (a : ZMod v) * mellinBoxPhase t ((a : ℝ) / Y)
  let I := if χ = 1 then cubeRootContinuousPrimeMellin Y cutoff w t else 0
  have hψ : SmoothBoxWeight D ψ := hD Y cutoff w (by linarith) hc hw
  have hvX : (v : ℝ) ≤ 2 * x.X :=
    (Nat.cast_le.mpr (Nat.le_of_dvd hq (hv.trans hr))).trans hqX
  have hWeight (a : ℕ) (_ : a ∈ S) : ‖f a‖ ≤ max 0 (D 0) := by
    rw [show f a = ψ ((a : ℝ) / Y) * χ (a : ZMod v) * mellinBoxPhase t ((a : ℝ) / Y) from rfl,
      norm_mul, norm_mul, norm_mellinBoxPhase, mul_one]
    exact (mul_le_of_le_one_right (norm_nonneg _) (χ.norm_le_one _)).trans
      ((by simpa only [iteratedDeriv_zero] using hψ.2.2 0 ((a : ℝ) / Y) :
        ‖ψ ((a : ℝ) / Y)‖ ≤ D 0).trans (le_max_right _ _))
  have hFilter := norm_sum_prime_sub_unit_filter_le hq.ne' hr S f (le_max_left 0 (D 0))
    (fun _ ha => (Finset.mem_filter.mp ha).2) hWeight
  have hCard : (q.divisors.card : ℝ) ≤ A * ((2 : ℝ) ^ ε * x.X ^ ε) := by
    rw [← Real.mul_rpow (by norm_num) (by linarith [x.two_le])]
    exact (hDiv q).trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (Nat.cast_nonneg _) hqX hε.le) hA.le)
  have hFilter' : ‖(∑ a ∈ S.filter (fun a => a.Coprime r), f a) - ∑ a ∈ S, f a‖ ≤
      K * x.X ^ ε := by
    rw [norm_sub_rev]
    exact hFilter.trans ((mul_le_mul_of_nonneg_right hCard (le_max_left _ _)).trans_eq (by dsimp [K]; ring))
  have hEq : centeredPrimeTwist χ Y t ψ false = (∑ a ∈ S, f a) - I := by
    rw [centeredPrimeTwist_eq_normalizedMellin χ hY t ψ]
    rfl
  have hCenter : ‖(∑ a ∈ S, f a) - I‖ ≤ C * x.X ^ ε * Real.sqrt Y := by
    rw [← hEq]
    exact hTwist x v χ Y t ψ false hvX (by linarith) hYX ht hψ
  have hSqrt : 1 ≤ Real.sqrt Y := Real.le_sqrt_of_sq_le (by linarith)
  have hKX : 0 ≤ K * x.X ^ ε := mul_nonneg hK (Real.rpow_nonneg (by linarith [x.two_le]) _)
  change ‖(∑ a ∈ S.filter (fun a => a.Coprime r), f a) - I‖ ≤ _
  calc
    _ ≤ ‖(∑ a ∈ S.filter (fun a => a.Coprime r), f a) - ∑ a ∈ S, f a‖ +
        ‖(∑ a ∈ S, f a) - I‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
    _ ≤ K * x.X ^ ε + C * x.X ^ ε * Real.sqrt Y := add_le_add hFilter' hCenter
    _ ≤ (C + K) * x.X ^ ε * Real.sqrt Y := by
      calc
        _ ≤ K * x.X ^ ε * Real.sqrt Y + C * x.X ^ ε * Real.sqrt Y :=
          add_le_add (le_mul_of_one_le_right hKX hSqrt) le_rfl
        _ = _ := by ring

/-- Higher powers already have a square-root bound for their absolute mass. -/
theorem norm_cubeRootHigherPowerMellin_le {v : ℕ} [NeZero v] (χ : DirichletCharacter ℂ v)
    (S : Finset ℕ) {j : ℕ} (hj : 2 ≤ j) {Y : ℝ} (cutoff t : ℝ)
    (w : ℝ → ℂ) {B : ℝ} (hB : 0 ≤ B)
    (hSupport : ∀ a ∈ S, 1 ≤ a ∧ ((a ^ j : ℕ) : ℝ) ≤ 2 * Y)
    (hWeight : ∀ a ∈ S, ‖w (((a ^ j : ℕ) : ℝ) / Y)‖ ≤ B) :
    ‖∑ a ∈ S, (cubeRootEulerPrimePowerWeight cutoff a j : ℂ) *
      w (((a ^ j : ℕ) : ℝ) / Y) * χ (((a ^ j : ℕ) : ZMod v)) *
      mellinBoxPhase t (((a ^ j : ℕ) : ℝ) / Y)‖ ≤ (B * Real.sqrt 2) * Real.sqrt Y := by
  let f (a : ℕ) := (cubeRootEulerPrimePowerWeight cutoff a j : ℂ) *
    w (((a ^ j : ℕ) : ℝ) / Y) * χ (((a ^ j : ℕ) : ZMod v))
  change ‖∑ a ∈ S, f a * _‖ ≤ _
  apply primePowerBox_twist_bound hj hB f (fun a => Real.log (((a ^ j : ℕ) : ℝ) / Y))
  · intro a ha
    exact ⟨(hSupport a ha).1, by simpa only [Nat.cast_pow] using (hSupport a ha).2⟩
  · intro a ha
    dsimp only [f]
    have hE := cubeRootEulerPrimePowerWeight_nonneg cutoff a j
    rw [norm_mul, norm_mul, Complex.norm_of_nonneg hE]
    exact (mul_le_of_le_one_right (mul_nonneg hE (norm_nonneg _)) (χ.norm_le_one _)).trans
      ((mul_le_of_le_one_left (norm_nonneg _) (cubeRootEulerPrimePowerWeight_le_one cutoff a (by omega))).trans
        (hWeight a ha))
/-- Derivatives along a coordinate section equal iterated Fréchet derivatives in that coordinate direction. -/
private theorem iteratedDeriv_prod_section {F : ℝ × ℝ → ℂ} {U : Set (ℝ × ℝ)}
    (hU : IsOpen U) (hF : ContDiffOn ℝ ∞ F U) {s u : ℝ} (hu : (s, u) ∈ U) (j : ℕ) :
    iteratedDeriv j (fun v => F (s, v)) u = iteratedFDeriv ℝ j F (s, u) (fun _ => (0, 1)) := by
  let τ (z : ℝ × ℝ) := (s, 0) + z
  let T := τ ⁻¹' U
  let P := ContinuousLinearMap.inr ℝ ℝ ℝ
  let G := F ∘ τ
  have hτ : ContDiff ℝ ∞ τ := by unfold τ; fun_prop
  have hT : IsOpen T := hU.preimage hτ.continuous
  have hP : P u ∈ T := by simpa [T, τ, P] using hu
  have hG : ContDiffOn ℝ ∞ G T := hF.comp hτ.contDiffOn (fun _ hx => hx)
  have hV := hT.preimage P.continuous
  have hAt := hG.contDiffAt (hT.mem_nhds hP)
  have hComp := hAt.comp u P.contDiff.contDiffAt
  have hEq := P.iteratedFDerivWithin_comp_right hG hT.uniqueDiffOn hV.uniqueDiffOn hP
    (i := j) (by simp)
  rw [iteratedFDerivWithin_eq_iteratedFDeriv hV.uniqueDiffOn (hComp.of_le (by simp)) hP,
    iteratedFDerivWithin_eq_iteratedFDeriv hT.uniqueDiffOn (hAt.of_le (by simp)) hP] at hEq
  rw [iteratedDeriv_eq_iteratedFDeriv]
  have hCompEq : G ∘ ⇑P = fun v => F (s, v) := by ext v; simp [G, τ, P]
  rw [← hCompEq, hEq]
  simp only [ContinuousMultilinearMap.compContinuousLinearMap_apply, P, ContinuousLinearMap.inr_apply]
  change iteratedFDeriv ℝ j (fun z => F ((s, 0) + z)) (0, u) _ = _
  rw [iteratedFDeriv_comp_add_left]
  simp

/-- The reciprocal logarithm on a normalized continuous prime box has uniform smooth bounds.
The parameter `1 / log Y` lies in a compact interval once the prime box has scale at least four. -/
theorem smoothBoxWeight_normalizedPrimeContinuousWeight (bounds : ℕ → ℝ) :
    ∃ D : ℕ → ℝ, ∀ (Y : ℝ) (w : ℝ → ℂ), 4 ≤ Y → SmoothBoxWeight bounds w →
      SmoothBoxWeight D (normalizedPrimeContinuousWeight Y w) := by
  let L := (Real.log 4)⁻¹
  let S := Set.Icc 0 L ×ˢ Set.Icc (1 / 2 : ℝ) 2
  let den (z : ℝ × ℝ) := 1 + z.1 * Real.log z.2
  let U := {z : ℝ × ℝ | 0 < z.2 ∧ 0 < den z}
  let F (z : ℝ × ℝ) : ℂ := (z.2 * z.1 / den z : ℝ)
  have hlog₂ : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  have hlog₄ : Real.log (4 : ℝ) = 2 * Real.log 2 := by
    rw [show (4 : ℝ) = 2 * 2 by norm_num, Real.log_mul (by norm_num) (by norm_num)]
    ring
  have hL : 0 < L := by dsimp only [L]; rw [hlog₄]; positivity
  have hLogAt (z : ℝ × ℝ) (hz : 0 < z.2) : ContDiffAt ℝ ∞ (fun z : ℝ × ℝ => Real.log z.2) z :=
    (Real.contDiffAt_log.mpr hz.ne').comp z contDiff_snd.contDiffAt
  have hDenAt (z : ℝ × ℝ) (hz : 0 < z.2) : ContDiffAt ℝ ∞ den z :=
    contDiffAt_const.add (contDiff_fst.contDiffAt.mul (hLogAt z hz))
  have hU : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    intro z hz
    exact (continuous_snd.continuousAt.eventually_const_lt hz.1).and
      ((hDenAt z hz.1).continuousAt.eventually_const_lt hz.2)
  have hF : ContDiffOn ℝ ∞ F U := by
    intro z hz
    exact (Complex.ofRealCLM.contDiff.contDiffAt.comp z
      ((contDiff_snd.contDiffAt.mul contDiff_fst.contDiffAt).div (hDenAt z hz.1) hz.2.ne')).contDiffWithinAt
  have hSU : S ⊆ U := by
    rintro ⟨s, u⟩ ⟨hs, hu⟩
    have hu₀ : 0 < u := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hu.1
    have hlog : -Real.log 2 ≤ Real.log u := by
      have h := Real.log_le_log (by norm_num : (0 : ℝ) < 1 / 2) hu.1
      simpa only [one_div, Real.log_inv] using h
    have hProd : s * Real.log 2 ≤ 1 / 2 := by
      calc
        _ ≤ L * Real.log 2 := mul_le_mul_of_nonneg_right hs.2 hlog₂.le
        _ = _ := by dsimp only [L]; rw [hlog₄]; field_simp
    have hMul := mul_le_mul_of_nonneg_left hlog hs.1
    exact ⟨hu₀, by dsimp only [den]; linarith only [hProd, hMul]⟩
  have hBounds (j : ℕ) : ∃ A : ℝ, ∀ z ∈ S, ‖iteratedFDeriv ℝ j F z‖ ≤ A :=
    (isCompact_Icc.prod isCompact_Icc).exists_bound_of_continuousOn
      ((ContinuousOn.continuousOn_iteratedFDeriv hF hU (by simp)).mono hSU)
  choose A hA using hBounds
  let D (j : ℕ) := ∑ i ∈ Finset.range (j + 1), (j.choose i : ℝ) * max 0 (bounds i) * max 0 (A (j - i))
  have hD (j : ℕ) : 0 ≤ D j := Finset.sum_nonneg fun i _ => by positivity
  refine ⟨D, fun Y w hY hw => ?_⟩
  let s := (Real.log Y)⁻¹
  let g (u : ℝ) := F (s, u)
  have hY₀ : 0 < Y := by linarith
  have hlogY : Real.log 4 ≤ Real.log Y := Real.log_le_log (by norm_num) hY
  have hlogY₀ : 0 < Real.log Y := (Real.log_pos (by norm_num : (1 : ℝ) < 4)).trans_le hlogY
  have hs : s ∈ Set.Icc 0 L := ⟨(inv_pos.mpr hlogY₀).le, inv_anti₀ (Real.log_pos (by norm_num)) hlogY⟩
  have hEq : normalizedPrimeContinuousWeight Y w = w * g := by
    funext u
    by_cases hu : u ∈ Set.Icc (1 / 2 : ℝ) 2
    · have hu₀ : 0 < u := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hu.1
      have hYu : 1 < Y * u := by nlinarith only [hY, hu.1, mul_nonneg (sub_nonneg.mpr hY) (sub_nonneg.mpr hu.1)]
      have hLog : Real.log (Y * u) ≠ 0 := (Real.log_pos hYu).ne'
      have hDen := (hSU (show (s, u) ∈ S from ⟨hs, hu⟩)).2.ne'
      have hReal : u * (Real.log (Y * u))⁻¹ = u * s / den (s, u) := by
        rw [Real.log_mul hY₀.ne' hu₀.ne'] at hLog ⊢
        dsimp only [s, den] at hDen ⊢
        field_simp
      rw [normalizedPrimeContinuousWeight, Pi.mul_apply, mul_assoc, ← Complex.ofReal_inv, ← Complex.ofReal_mul, hReal]
    · simp [normalizedPrimeContinuousWeight, hw.2.1 u hu]
  have hZero (u : ℝ) (hu : u ∉ Set.Icc (1 / 2 : ℝ) 2) : (w * g) u = 0 := by simp [hw.2.1 u hu]
  have hAt (u : ℝ) (hu : u ∈ Set.Icc (1 / 2 : ℝ) 2) : ContDiffAt ℝ ∞ g u := by
    have h := hF.contDiffAt (hU.mem_nhds (hSU (show (s, u) ∈ S from ⟨hs, hu⟩)))
    exact h.comp u (by fun_prop : ContDiffAt ℝ ∞ (fun v => (s, v)) u)
  have hOff (u : ℝ) (hu : u ∉ Set.Icc (1 / 2 : ℝ) 2) : w * g =ᶠ[nhds u] (0 : ℝ → ℂ) := by
    filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hu] with v hv
    exact hZero v hv
  rw [hEq]
  refine ⟨contDiff_iff_contDiffAt.mpr (fun u => ?_), hZero, fun j u => ?_⟩
  · by_cases hu : u ∈ Set.Icc (1 / 2 : ℝ) 2
    · exact hw.1.contDiffAt.mul (hAt u hu)
    · exact contDiffAt_const.congr_of_eventuallyEq (hOff u hu)
  · by_cases hu : u ∈ Set.Icc (1 / 2 : ℝ) 2
    · have hSection (m : ℕ) : ‖iteratedDeriv m g u‖ ≤ max 0 (A m) := by
        have hz : (s, u) ∈ S := ⟨hs, hu⟩
        rw [iteratedDeriv_prod_section hU hF (hSU hz) m]
        refine (ContinuousMultilinearMap.le_opNorm _ _).trans ?_
        simp only [Prod.norm_def, norm_zero, norm_one, max_eq_right zero_le_one,
          Finset.prod_const_one, mul_one]
        exact (hA m _ hz).trans (le_max_right _ _)
      rw [iteratedDeriv_mul (hw.1.contDiffAt.of_le (by simp)) ((hAt u hu).of_le (by simp))]
      refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
      simp only [norm_mul, Complex.norm_natCast]
      exact mul_le_mul (mul_le_mul_of_nonneg_left ((hw.2.2 i u).trans (le_max_right _ _)) (Nat.cast_nonneg _))
        (hSection _) (norm_nonneg _) (by positivity)
    · rw [(hOff u hu).iteratedDeriv_eq j, iteratedDeriv_const_zero, norm_zero]
      exact hD j
/-- The windowed continuous prime Mellin integral has arbitrary fixed polynomial decay in frequency. -/
theorem norm_cubeRootContinuousPrimeMellin_le (bounds : ℕ → ℝ) (m : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (Y cutoff t : ℝ) (w : ℝ → ℂ),
      4 ≤ Y → 0 < cutoff → SmoothBoxWeight bounds w →
      ‖cubeRootContinuousPrimeMellin Y cutoff w t‖ ≤ C * Y / (1 + |t|) ^ m := by
  obtain ⟨D, hD⟩ := smoothBoxWeight_cubeRootPrimeBoxWeight bounds
  obtain ⟨E, hE⟩ := smoothBoxWeight_normalizedPrimeContinuousWeight D
  obtain ⟨C, hC, hDecay⟩ := continuousMellinCoordinate_decay E m
  refine ⟨C, hC, fun Y cutoff t w hY hc hw => ?_⟩
  have hY₀ : 0 ≤ Y := by linarith
  have hWeight := hE Y _ hY (hD Y cutoff w hY₀ hc hw)
  rw [cubeRootContinuousPrimeMellin, norm_mul, Complex.norm_of_nonneg hY₀]
  exact (mul_le_mul_of_nonneg_left (hDecay _ t hWeight) hY₀).trans_eq (by ring)
/-- Expands a discrete coordinate integral over prime powers in the specified gcd class. -/
theorem integral_cubeRootDiscreteCoordinate_eq_sum (x : Scale) (cutoff : ℝ) (q j g : ℕ)
    (F : ℝ → ℂ) :
    (∫ u, F u ∂cubeRootDiscreteCoordinate x cutoff q j g) =
      ∑ a ∈ (roughPrimeIndices x).filter (fun a => (a ^ j).gcd q = g),
        (cubeRootEulerPrimePowerWeight cutoff a j : ℂ) * F ((a ^ j : ℕ) : ℝ) := by
  unfold cubeRootDiscreteCoordinate
  rw [integral_finsetSum_measure]
  · apply Finset.sum_congr rfl
    intro a _
    rw [integral_smul_measure, integral_dirac,
      ENNReal.toReal_ofReal (cubeRootEulerPrimePowerWeight_nonneg cutoff a j), Complex.real_smul]
  · intro a _
    exact (integrable_dirac (by simp) : Integrable F (Measure.dirac ((a ^ j : ℕ) : ℝ))).smul_measure ENNReal.ofReal_ne_top

/-- The free ordinary atom of the actual tuple has the GRH box coefficient at its normalized height. -/
theorem integral_cubeRootDiscreteCoordinate_eq_ordinaryPrimeMellin {v : ℕ} [NeZero v]
    (χ : DirichletCharacter ℂ v) (x : Scale) (r : ℕ) {Y cutoff t : ℝ} {bounds : ℕ → ℝ} {w : ℝ → ℂ}
    (hY : 0 < Y) (hY' : 2 * Y ≤ x.X * x.log ^ 2) (hw : SmoothBoxWeight bounds w) :
    (∫ u, w (u / Y) * χ ((⌊u⌋₊ : ℕ) : ZMod v) * mellinBoxPhase t (u / Y)
      ∂cubeRootDiscreteCoordinate x cutoff r 1 1) = cubeRootOrdinaryPrimeMellin χ r Y cutoff w t := by
  rw [integral_cubeRootDiscreteCoordinate_eq_sum]
  unfold cubeRootOrdinaryPrimeMellin
  have hH : ⌊2 * Y⌋₊ ≤ x.H0 := Nat.floor_mono hY'
  let S := ((Finset.Icc 2 ⌊2 * Y⌋₊).filter Nat.Prime).filter (fun a => a.Coprime r)
  let T := (roughPrimeIndices x).filter (fun a => a.Coprime r)
  have hSub : S ⊆ T := by
    intro a ha
    simp only [S, T, roughPrimeIndices, Finset.mem_filter, Finset.mem_Icc] at ha ⊢
    exact ⟨⟨⟨ha.1.1.1, ha.1.1.2.trans hH⟩, ha.1.2⟩, ha.2⟩
  change (∑ a ∈ (roughPrimeIndices x).filter _, _) = ∑ a ∈ S, _
  simp only [pow_one, Nat.floor_natCast, cubeRootEulerPrimePowerWeight_one]
  have hW (a : ℕ) : cubeRootPrimeBoxWeight Y cutoff w ((a : ℝ) / Y) =
      (groupedPrimeWindow cutoff a : ℂ) * w ((a : ℝ) / Y) := by
    unfold cubeRootPrimeBoxWeight
    rw [show Y * ((a : ℝ) / Y) = a by field_simp, mul_comm]
  simp_rw [hW, mul_assoc]
  change (∑ a ∈ T, _) = ∑ a ∈ S, _
  apply (Finset.sum_subset hSub ?_).symm
  intro a ha hNot
  have hAbove : 2 * Y < (a : ℝ) := by
    apply lt_of_not_ge
    intro hle
    exact hNot (Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr
      ⟨Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp (Finset.mem_filter.mp (Finset.mem_filter.mp ha).1).1).1,
        Nat.le_floor hle⟩, (Finset.mem_filter.mp (Finset.mem_filter.mp ha).1).2⟩, (Finset.mem_filter.mp ha).2⟩)
  have hZero := hw.2.1 ((a : ℝ) / Y) (fun h => hAbove.not_ge ((div_le_iff₀ hY).mp h.2))
  simp [hZero]

/-- The continuous coordinate of the same tuple is exactly the normalized Mellin integral. -/
theorem integral_groupedContinuousCoordinate_eq_primeMellin (x : Scale) {Y cutoff t : ℝ}
    {bounds : ℕ → ℝ} {w : ℝ → ℂ} (hY : 4 ≤ Y) (hY' : 2 * Y ≤ x.X * x.log ^ 2)
    (hw : SmoothBoxWeight bounds w) :
    (∫ u, w (u / Y) * mellinBoxPhase t (u / Y) ∂groupedContinuousCoordinate x cutoff) =
      cubeRootContinuousPrimeMellin Y cutoff w t := by
  let J := Set.Icc (Y / 2) (2 * Y)
  let I := Set.Icc 1 (x.X * x.log ^ 2)
  let L (u : ℝ) := w (u / Y) * mellinBoxPhase t (u / Y) *
    (groupedPrimeWindow cutoff u : ℂ) * (Real.log u : ℂ)⁻¹
  have hY₀ : 0 < Y := by linarith
  have hMem (u : ℝ) : u / Y ∈ Set.Icc (1 / 2 : ℝ) 2 ↔ u ∈ J := by
    change (1 / 2 ≤ u / Y ∧ u / Y ≤ 2) ↔ Y / 2 ≤ u ∧ u ≤ 2 * Y
    rw [le_div_iff₀ hY₀, div_le_iff₀ hY₀, show (1 / 2 : ℝ) * Y = Y / 2 by ring]
  have hOut (u : ℝ) (hu : u ∉ J) : L u = 0 := by
    simp [L, hw.2.1 (u / Y) (fun h => hu ((hMem u).mp h))]
  have hI (u : ℝ) (hu : u ∉ I) : L u = 0 := hOut u (fun h => hu ⟨by linarith only [h.1, hY], h.2.trans hY'⟩)
  have hg : Measurable (fun u => ENNReal.ofReal (groupedPrimeWindow cutoff u / Real.log u)) := by
    have h : Continuous (groupedPrimeWindow cutoff) := by unfold groupedPrimeWindow; fun_prop
    exact (h.measurable.div Real.measurable_log).ennreal_ofReal
  calc
    _ = ∫ u in I, L u := by
      unfold groupedContinuousCoordinate
      rw [integral_withDensity_eq_integral_toReal_smul hg (ae_of_all _ (fun _ => ENNReal.ofReal_lt_top))]
      apply setIntegral_congr_fun measurableSet_Icc
      intro u hu
      have hnonneg : 0 ≤ groupedPrimeWindow cutoff u / Real.log u :=
        div_nonneg (Real.smoothTransition.nonneg _) (Real.log_nonneg hu.1)
      dsimp only
      rw [ENNReal.toReal_ofReal hnonneg, Complex.real_smul, Complex.ofReal_div]
      dsimp only [L]
      ring
    _ = ∫ u : ℝ, L u := setIntegral_eq_integral_of_forall_compl_eq_zero hI
    _ = ∫ u in J, L u := (setIntegral_eq_integral_of_forall_compl_eq_zero hOut).symm
    _ = cubeRootContinuousPrimeMellin Y cutoff w t := by
      let K := Set.Icc (1 / 2 : ℝ) 2
      let V (u : ℝ) := (normalizedPrimeContinuousWeight Y (cubeRootPrimeBoxWeight Y cutoff w) u / (u : ℂ)) *
        mellinBoxPhase t u
      let G := K.indicator V
      have hScale (u : ℝ) (hu : u ∈ J) : L u = G (u / Y) := by
        have hK := (hMem u).mpr hu
        have hC : ((u / Y : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (by linarith only [hK.1])
        rw [show G (u / Y) = V (u / Y) from Set.indicator_of_mem hK _]
        dsimp only [L, V, normalizedPrimeContinuousWeight, cubeRootPrimeBoxWeight]
        rw [show Y * (u / Y) = u by field_simp]
        field_simp
      calc
        _ = ∫ u in J, G (u / Y) := setIntegral_congr_fun measurableSet_Icc hScale
        _ = ∫ u : ℝ, G (u / Y) :=
          setIntegral_eq_integral_of_forall_compl_eq_zero (fun u hu =>
            Set.indicator_of_notMem (fun h => hu ((hMem u).mp h)) V)
        _ = _ := by
          rw [Measure.integral_comp_div, abs_of_pos hY₀, Complex.real_smul]
          dsimp only [G, cubeRootContinuousPrimeMellin]
          rw [integral_indicator measurableSet_Icc]

end LeanGoldbach
