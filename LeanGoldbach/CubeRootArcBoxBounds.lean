/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcBoxEstimates

/-! The three arc inequalities for the actual weighted dyadic signals. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped ArithmeticFunction.Moebius SchwartzMap

namespace LeanGoldbach
/-- Uniformly in the allowed moduli, the number of rough gcd layers costs at most an arbitrarily small power of the scale. -/
private theorem exists_card_roughGcdLayers_le_scale (k : ℕ) {η : ℝ} (hη : 0 < η) :
    ∃ D : ℝ, 0 < D ∧ ∀ (x : Scale) (q : ℕ), (q : ℝ) ≤ 2 * x.X →
      ((roughGcdLayers q k).card : ℝ) ≤ D * x.X ^ η := by
  let δ := η / ((k : ℝ) + 1)
  have hδ : 0 < δ := by dsimp only [δ]; positivity
  have hE : δ * (k : ℝ) ≤ η := by
    dsimp only [δ]
    rw [div_mul_eq_mul_div]
    exact (div_le_iff₀ (by positivity : 0 < (k : ℝ) + 1)).mpr (by linarith only [hη])
  obtain ⟨D, hD, hDiv⟩ := TauCeti.exists_pos_card_divisors_le_rpow hδ
  refine ⟨D ^ k * (2 : ℝ) ^ η, by positivity, ?_⟩
  intro x q hq
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hX₁ : 1 ≤ 2 * x.X := by linarith only [x.two_le]
  calc
    _ ≤ (q.divisors.card : ℝ) ^ k := by exact_mod_cast card_roughGcdLayers_le q k
    _ ≤ (D * (q : ℝ) ^ δ) ^ k := pow_le_pow_left₀ (Nat.cast_nonneg _) (hDiv q) _
    _ ≤ (D * (2 * x.X) ^ δ) ^ k := by
      exact pow_le_pow_left₀ (by positivity) (mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow (Nat.cast_nonneg _) hq hδ.le) hD.le) _
    _ = D ^ k * (2 * x.X) ^ (δ * (k : ℝ)) := by
      rw [mul_pow, Real.rpow_mul_natCast (by positivity)]
    _ ≤ D ^ k * (2 * x.X) ^ η := mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_le hX₁ hE) (by positivity)
    _ = _ := by rw [Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 2) hX.le, mul_assoc]
/-- Bound the principal Gauss factor uniformly over the major-arc moduli with a small power loss. -/
theorem exists_norm_gaussPrincipal_le_scale {η : ℝ} (hη : 0 < η) :
    ∃ D : ℝ, 0 < D ∧ ∀ (x : Scale) (q : ℕ), 0 < q → (q : ℝ) ≤ 2 * x.X →
      ‖gaussPrincipal q‖ ≤ D * x.X ^ η / (q : ℝ) := by
  obtain ⟨D, hD, hDiv⟩ := TauCeti.exists_pos_card_divisors_le_rpow hη
  refine ⟨D * (2 : ℝ) ^ η, by positivity, ?_⟩
  intro x q hq hqX
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hq₀ : 0 < (q : ℝ) := Nat.cast_pos.mpr hq
  have hφ : 0 < (q.totient : ℝ) := Nat.cast_pos.mpr (Nat.totient_pos.mpr hq)
  have hTot : (q : ℝ) ≤ (q.divisors.card : ℝ) * (q.totient : ℝ) := by
    exact_mod_cast (show q ≤ q.divisors.card * q.totient from calc
      q = ∑ d ∈ q.divisors, d.totient := (Nat.sum_totient q).symm
      _ ≤ ∑ _ ∈ q.divisors, q.totient :=
        Finset.sum_le_sum (fun d hd => Nat.le_of_dvd (Nat.totient_pos.mpr hq)
          (Nat.totient_dvd_of_dvd (Nat.dvd_of_mem_divisors hd)))
      _ = _ := by simp)
  have hμ : ‖((μ q : ℤ) : ℂ)‖ ≤ 1 := by
    exact_mod_cast ArithmeticFunction.abs_moebius_le_one (n := q)
  have hCount : (q.divisors.card : ℝ) ≤ (D * (2 : ℝ) ^ η) * x.X ^ η := by
    rw [mul_assoc, ← Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 2) hX.le]
    exact (hDiv q).trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hq₀.le hqX hη.le) hD.le)
  rw [gaussPrincipal, norm_div, Complex.norm_natCast]
  refine (div_le_div_of_nonneg_right hμ hφ.le).trans ?_
  apply (div_le_div_iff₀ hφ hq₀).mpr
  rw [one_mul]
  exact hTot.trans (mul_le_mul_of_nonneg_right hCount hφ.le)
/-- Convert the scale of a dyadic product box into a bound on a frequency band of height H. -/
private theorem cubeRootBoxScale_div_band_le {k : ℕ} (x : Scale) (r : Fin k → ℕ)
    (hr : cubeRootBoxScalesValid x r) {H β : ℝ} (hH : 1 ≤ H) (hβ : β ∈ arcBand x H) :
    cubeRootBoxScale r / (1 + cubeRootBoxScale r * |β|) ≤ (2 : ℝ) ^ k * (x.X * x.log ^ 2) / H := by
  let P := cubeRootBoxScale r
  let U := (2 : ℝ) ^ k * (x.X * x.log ^ 2)
  have hX : 0 ≤ x.X := zero_le_two.trans x.two_le
  have hP : 0 < P := Finset.prod_pos (fun _ _ => by positivity)
  have hU : 0 ≤ U := by dsimp only [U]; positivity
  have hU' : x.X ≤ U := by
    calc
      _ ≤ x.X * x.log ^ 2 := le_mul_of_one_le_right hX (one_le_pow₀ (one_le_arcScaleLog x))
      _ ≤ U := le_mul_of_one_le_left (by positivity) (one_le_pow₀ (by norm_num))
  apply (div_le_div_iff₀ (by positivity) (zero_lt_one.trans_le hH)).mpr
  calc
    P * H ≤ P * (1 + x.X * |β|) := mul_le_mul_of_nonneg_left hβ.2.1 hP.le
    _ ≤ U * (1 + P * |β|) := by
      have h := mul_le_mul_of_nonneg_right hU' (mul_nonneg hP.le (abs_nonneg β))
      nlinarith only [h, hr.2]

set_option maxHeartbeats 750000 in
/-- Under GRH a smooth dyadic prime-power box satisfies the arc bounds, including the short-support condition at arity one. -/ theorem cubeRootWeightedBox_arcBounds (hGRH : DirichletLZerosOnLine) {k : ℕ} (i₀ : Fin k)
    (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X →
      ∀ (cutoff : Fin k → ℝ) (w : (Fin k → ℝ) → ℝ) (j r : Fin k → ℕ),
        (∀ i, 8 ≤ cutoff i) → (∀ i, 0 < j i) → CubeRootBoxWeight x G w →
        (k = 1 → ∀ t, (∀ i, 1 ≤ t i) → w t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X) →
        ArcBounds x (cubeRootWeightedBoxValue x cutoff w j r)
          (cubeRootWeightedTupleReference x cutoff j (fun t => w t * cubeRootDyadicWeight r t)) ε C := by
  let η := ε / (2 * (k : ℝ) + 6)
  let γ := (2 * (k : ℝ) + 2) * η
  let B := (((2 * k + 13 : ℕ) : ℝ) + η)
  have hDen : 0 < 2 * (k : ℝ) + 6 := by positivity
  have hη : 0 < η := div_pos hε hDen
  have hBudget : (2 * (k : ℝ) + 6) * η = ε := by dsimp only [η]; field_simp
  obtain ⟨bounds, hw⟩ := smoothDyadicBox_has_bounds
  obtain ⟨C₁, hC₁, hCenter⟩ := norm_cubeRootLayerCenteredMellin_le hGRH bounds B η hη
  obtain ⟨C₂, hC₂, hMass⟩ := norm_cubeRootLayerCenteredMellin_le_mass bounds
  obtain ⟨C₃, hC₃, hDecay⟩ := norm_cubeRootLayerContinuousMellin_le bounds 3
  let C₀ := max C₁ C₂
  let R₀ := max (3 * max 1 (bounds 0)) C₃
  have hC₀ : 0 < C₀ := hC₁.trans_le (le_max_left _ _)
  have hR₀ : 0 < R₀ := hC₃.trans_le (le_max_right _ _)
  obtain ⟨D, Y₀, hD, hY₀, hMellin⟩ := cubeRootBoxMellinTransform_bandBounds i₀ G hη hC₀
  obtain ⟨K, hK, hMellinRef⟩ := norm_cubeRootBoxMellinTransform_le_of_decay i₀ G
  obtain ⟨Dg, hDg, hGauss⟩ := exists_norm_gaussPrincipal_le_scale hη
  obtain ⟨Dl, hDl, hLayers⟩ := exists_card_roughGcdLayers_le_scale k hη
  obtain ⟨Y₁, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 3 η hη
  let X₀ := max 16 (max Y₀ Y₁)
  let CRef := (2 : ℝ) ^ k * (Dg * K * R₀ ^ k * (2 : ℝ) ^ k)
  let C := max (Dl * CRef) (Dl ^ 2 * D)
  refine ⟨C, X₀, by dsimp only [C]; positivity,
    (by norm_num : (2 : ℝ) ≤ 16).trans (le_max_left _ _), ?_⟩
  intro x hx cutoff w j r hCut hj hW hSingle q H hq hqX hH
  have hk : 0 < k := Nat.zero_lt_of_lt i₀.prop
  have hq₀ : 0 < q := Nat.succ_le_iff.mp hq
  have hqR : 0 < (q : ℝ) := Nat.cast_pos.mpr hq₀
  have hH₀ : 0 < H := zero_lt_one.trans_le hH
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith only [x.two_le]
  have hLog₀ : 0 ≤ x.log := zero_le_one.trans (one_le_arcScaleLog x)
  have hCut' (i : Fin k) : 1 < cutoff i := (by norm_num : (1 : ℝ) < 8).trans_le (hCut i)
  have hCut₀ (i : Fin k) : 0 < cutoff i := zero_lt_one.trans (hCut' i)
  have h16 := (le_max_left 16 (max Y₀ Y₁)).trans hx
  have hx₀ := ((le_max_left Y₀ Y₁).trans (le_max_right 16 (max Y₀ Y₁))).trans hx
  have hx₁ := ((le_max_right Y₀ Y₁).trans (le_max_right 16 (max Y₀ Y₁))).trans hx
  by_cases hr : cubeRootBoxScalesValid x r
  · let Y (i : Fin k) : ℝ := (2 : ℝ) ^ r i
    let P := cubeRootBoxScale r
    have hP₀ : 0 ≤ P := Finset.prod_nonneg (fun _ _ => by positivity)
    let L := roughGcdLayers q k
    let I := L.attach
    let Jset := (Finset.univ : Finset (Fin k)).powerset.erase ∅
    have hPos (g : {g // g ∈ L}) (i : Fin k) : 0 < g.val i :=
      Nat.pos_of_mem_divisors (Fintype.mem_piFinset.mp (Finset.mem_filter.mp g.property).1 i)
    have hDiv (g : {g // g ∈ L}) : (∏ i, g.val i) ∣ q := (Finset.mem_filter.mp g.property).2
    let v (g : {g // g ∈ L}) := q / ∏ i, g.val i
    have hv (g : {g // g ∈ L}) : 0 < v g := roughGcdLayer_residual_pos hq₀ g.property
    have hdv (g : {g // g ∈ L}) : v g ∣ q := Nat.div_dvd_of_dvd (hDiv g)
    let E (g : {g // g ∈ L}) (a : ℕ) (β : ℝ) : ℂ :=
      letI : NeZero (v g) := ⟨(hv g).ne'⟩
      gaussArcExpansion (fun χ : DirichletCharacter ℂ (v g) => cubeRootLayerFixedCharacter j g.val χ *
        cubeRootBoxMellinTransform x Y i₀ G (cubeRootBoxCenteredMellin x q cutoff j r g.val χ) β) a
    let Ref (g : {g // g ∈ L}) (β : ℝ) := gaussPrincipal (v g) *
      cubeRootWeightedBoxLayerReference x q cutoff w j r g.val β
    have hRpoints (β : ℝ) : cubeRootWeightedTupleReference x cutoff j (fun t => w t * cubeRootDyadicWeight r t) q β =
        ∑ g ∈ I, Ref g β := by
      unfold cubeRootWeightedTupleReference
      rw [← Finset.sum_attach L]
      rfl
    have hErr (a : ℕ) (ha : a ∈ reducedNumerators q) (β : ℝ) :
        arcError (cubeRootWeightedBoxValue x cutoff w j r)
          (cubeRootWeightedTupleReference x cutoff j (fun t => w t * cubeRootDyadicWeight r t)) q a β =
          ∑ g ∈ I, E g a β :=
      cubeRootWeightedBoxError_eq_sum_gauss x hq₀ (Finset.mem_filter.mp ha).2 cutoff hCut' w j r i₀ G hW β
    have hYpow (i : Fin k) : Y i ≤ x.X ^ B := by
      have hY' : Y i ≤ x.X * x.log ^ 2 := by have h := (hr.1 i).2; linarith only [h, show 0 ≤ Y i by positivity]
      have h' : x.X * x.log ^ 2 ≤ x.X ^ (2 * k + 5) :=
        (le_mul_of_one_le_left (mul_nonneg hX.le (sq_nonneg _))
          (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 4))).trans (cubeRootBoxRadialScale_le_power x k)
      refine (hY'.trans h').trans ?_
      rw [← Real.rpow_natCast]
      exact Real.rpow_le_rpow_of_exponent_le hX₁ (by dsimp only [B]; push_cast; linarith only [hη])
    have hDecayTerm (g : {g // g ∈ L}) (J : Finset (Fin k)) (hJ : J ∈ Jset) (β : ℝ) :
        ‖cubeRootWeightedBoxMixedTerm x q cutoff w j r g.val J β‖ ≤
          K * (R₀ ^ k * P / ((∏ i, g.val i : ℕ) : ℝ)) * x.log / (1 + P * |β|) := by
      let _ : NeZero (v g) := ⟨(hv g).ne'⟩
      obtain ⟨iC, hiC⟩ := Finset.nonempty_iff_ne_empty.mpr (Finset.mem_erase.mp hJ).1
      let F := cubeRootBoxMixedMellin x q cutoff j r g.val (1 : DirichletCharacter ℂ (v g)) J
      let M (i : Fin k) := R₀ * Y i / (g.val i : ℝ)
      have hM (i : Fin k) : 0 ≤ M i := by dsimp only [M]; positivity
      have hF (i : Fin k) : Measurable (F i) := by
        unfold F cubeRootBoxMixedMellin
        by_cases hi : i ∈ J
        · rw [ite_eq_left hi]
          exact measurable_cubeRootLayerContinuousMellin x _ _ _ (hCut' i) hw.1.continuous.measurable
        · rw [ite_eq_right hi]
          exact measurable_cubeRootLayerDiscreteMellin _ x _ _ _ (by positivity) _ smoothDyadicBox
      have hC (i : Fin k) (hi : i ∈ J) (t : ℝ) :
          ‖F i t‖ ≤ M i / (1 + |t|) ^ (3 : ℕ) := by
        change ‖(if i ∈ J then cubeRootBoxContinuousMellin x cutoff j r g.val i else _) t‖ ≤ _
        rw [ite_eq_left hi]
        refine (hDecay x (j i) (g.val i) (Y i) (cutoff i) t smoothDyadicBox (hPos g i)
          (hr.1 i).1 (hr.1 i).2 (hCut₀ i) hw).trans ?_
        dsimp only [M]
        rw [div_div]
        exact div_le_div_of_nonneg_right
          (mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity)) (by positivity)
      have hAll (i : Fin k) (t : ℝ) : ‖F i t‖ ≤ M i := by
        by_cases hi : i ∈ J
        · exact (hC i hi t).trans (div_le_self (hM i) (one_le_pow₀ (le_add_of_nonneg_right (abs_nonneg _))))
        · change ‖(if i ∈ J then _ else cubeRootBoxDiscreteMellin x q cutoff j r g.val 1 i) t‖ ≤ _
          rw [ite_eq_right hi]
          refine (norm_cubeRootLayerDiscreteMellin_le_div_gcd _ x _ (hj i) (hPos g i)
            (by have h := (hr.1 i).1; linarith only [h]) (cutoff i) t hw).trans ?_
          exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity))
            (Nat.cast_nonneg _)
      have hProd : (∏ i, M i) = R₀ ^ k * P / ((∏ i, g.val i : ℕ) : ℝ) := by
        simp only [M, Y, P, cubeRootBoxScale, Finset.prod_div_distrib, Finset.prod_mul_distrib, Finset.prod_const,
          Finset.card_univ, Fintype.card_fin, Nat.cast_prod]
      rw [cubeRootWeightedBoxMixedTerm_eq_mellin x q cutoff hCut' w j r g.val g.property J i₀ G hW, ← hProd]
      exact hMellinRef x r F M hr hF hM hAll iC (hC iC hiC) β
    have hRefLayer (g : {g // g ∈ L}) (β : ℝ) (hβ : β ∈ arcBand x H) :
        ‖Ref g β‖ ≤ CRef * x.X ^ (1 + 2 * η) / ((q : ℝ) * H) := by
      have hvR : 0 < (v g : ℝ) := Nat.cast_pos.mpr (hv g)
      have hDR : 0 < ((∏ i, g.val i : ℕ) : ℝ) := Nat.cast_pos.mpr
        (Nat.pos_of_dvd_of_pos (hDiv g) hq₀)
      have hvX : (v g : ℝ) ≤ 2 * x.X :=
        (Nat.cast_le.mpr (Nat.le_of_dvd hq₀ (hdv g))).trans hqX
      have hvD : (v g : ℝ) * ((∏ i, g.val i : ℕ) : ℝ) = (q : ℝ) := by
        exact_mod_cast Nat.div_mul_cancel (hDiv g)
      have hR : ‖∑ J ∈ Jset, (-1 : ℂ) ^ (J.card + 1) * cubeRootWeightedBoxMixedTerm x q cutoff w j r g.val J β‖ ≤
          ∑ _ ∈ Jset, K * (R₀ ^ k * P / ((∏ i, g.val i : ℕ) : ℝ)) * x.log / (1 + P * |β|) :=
        (norm_sum_le Jset _).trans (Finset.sum_le_sum fun J hJ => by
          simpa only [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul] using hDecayTerm g J hJ β)
      rw [Finset.sum_const, nsmul_eq_mul] at hR
      have hJcard : (Jset.card : ℝ) ≤ (2 : ℝ) ^ k := by
        exact_mod_cast (Finset.card_le_card (Finset.erase_subset _ _)).trans_eq
          (by rw [Finset.card_powerset, Finset.card_univ, Fintype.card_fin])
      have hRefNorm :
          ‖cubeRootWeightedBoxLayerReference x q cutoff w j r g.val β‖ ≤
            (2 : ℝ) ^ k * (K * (R₀ ^ k * P / ((∏ i, g.val i : ℕ) : ℝ)) * x.log / (1 + P * |β|)) :=
        hR.trans (mul_le_mul_of_nonneg_right hJcard (by positivity))
      unfold Ref
      rw [norm_mul]
      calc
        _ ≤ (Dg * x.X ^ η / (v g : ℝ)) *
            ((2 : ℝ) ^ k * (K * (R₀ ^ k * P / ((∏ i, g.val i : ℕ) : ℝ)) * x.log / (1 + P * |β|))) :=
          mul_le_mul (hGauss x _ (hv g) hvX) hRefNorm (norm_nonneg _) (by positivity)
        _ = ((2 : ℝ) ^ k * Dg * K * R₀ ^ k) * x.X ^ η * x.log / (q : ℝ) *
            (P / (1 + P * |β|)) := by rw [← hvD]; simp only [div_eq_mul_inv, mul_inv_rev]; ring
        _ ≤ ((2 : ℝ) ^ k * Dg * K * R₀ ^ k) * x.X ^ η * x.log / (q : ℝ) *
            ((2 : ℝ) ^ k * (x.X * x.log ^ 2) / H) :=
          mul_le_mul_of_nonneg_left (cubeRootBoxScale_div_band_le x r hr hH hβ) (by positivity)
        _ = CRef * x.X * x.X ^ η * x.log ^ (3 : ℕ) / ((q : ℝ) * H) := by dsimp only [CRef]; ring
        _ ≤ CRef * x.X * x.X ^ η * x.X ^ η / ((q : ℝ) * H) := by gcongr; exact hLog x hx₁
        _ = _ := by
          rw [Real.rpow_add hX, Real.rpow_one, show 2 * η = η + η by ring, Real.rpow_add hX η η]
          ring
    have hLayer (g : {g // g ∈ L}) :
        (∀ a, Measurable (E g a)) ∧
        (∀ a ∈ reducedNumerators q, ∀ β ∈ arcBand x H, ‖E g a β‖ ^ 2 ≤ (q : ℝ) * (D * x.X ^ (1 + γ) * H)) ∧
        (∑ a ∈ reducedNumerators q, ∫ β in arcBand x H, ‖E g a β‖ ^ 2) ≤ (q : ℝ) * (D * x.X ^ γ * H) := by
      let _ : NeZero (v g) := ⟨(hv g).ne'⟩
      let F (χ : DirichletCharacter ℂ (v g)) := cubeRootBoxCenteredMellin x q cutoff j r g.val χ
      let T (χ : DirichletCharacter ℂ (v g)) := cubeRootBoxMellinTransform x Y i₀ G (F χ)
      let f (χ : DirichletCharacter ℂ (v g)) (β : ℝ) := cubeRootLayerFixedCharacter j g.val χ * T χ β
      have hF (χ : DirichletCharacter ℂ (v g)) (i : Fin k) : Measurable (F χ i) :=
        measurable_cubeRootLayerCenteredMellin χ x _ _ _ (by positivity) (hCut' i) hw.1.continuous.measurable
      have hM (χ : DirichletCharacter ℂ (v g)) (i : Fin k) (t : ℝ) : ‖F χ i t‖ ≤ C₀ * Y i :=
        (hMass x _ _ χ (j i) (g.val i) (Y i) (cutoff i) t smoothDyadicBox (hj i) (hPos g i)
          (hr.1 i).1 (hr.1 i).2 (hCut₀ i) hw).trans
          ((div_le_self (by positivity) (by exact_mod_cast (Nat.succ_le_iff.mpr (hPos g i))))
            |>.trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity)))
      have hHead (χ : DirichletCharacter ℂ (v g)) (i : Fin k) (t : ℝ) (ht : |t| ≤ x.X ^ B) :
          ‖F χ i t‖ ≤ C₀ * x.X ^ η * Real.sqrt (Y i) :=
        (hCenter x q _ _ χ (j i) (g.val i) (Y i) (cutoff i) t smoothDyadicBox
          (roughGcdLayer_coordinate_dvd g.property i) (roughGcdLayer_reduced_dvd_coordinate g.property i)
          hq₀ hqX (hj i) (hPos g i) (hr.1 i).1 (hr.1 i).2 (hYpow i) (hCut₀ i) ht hw).trans
          (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity))
            (Real.sqrt_nonneg _))
      have hT (χ : DirichletCharacter ℂ (v g)) :=
        hMellin x r (F χ) hx₀ hr (hF χ) (hM χ) (hHead χ) H hH
      have hf (χ : DirichletCharacter ℂ (v g)) : Measurable (f χ) := (hT χ).1.const_mul _
      have hPoint (χ : DirichletCharacter ℂ (v g)) (β : ℝ) : ‖f χ β‖ ^ 2 ≤ ‖T χ β‖ ^ 2 := by
        unfold f
        rw [norm_mul]
        exact pow_le_pow_left₀ (by positivity)
          (mul_le_of_le_one_left (norm_nonneg _) (norm_cubeRootLayerFixedCharacter_le _ _ _)) 2
      have hInt (χ : DirichletCharacter ℂ (v g)) : IntegrableOn (fun β => ‖f χ β‖ ^ 2) (arcBand x H) :=
        (hT χ).2.1.mono' ((hf χ).norm.pow_const 2).aestronglyMeasurable (Eventually.of_forall fun β => by
          rw [Real.norm_of_nonneg (sq_nonneg _)]
          exact hPoint χ β)
      have hMean (χ : DirichletCharacter ℂ (v g)) :
          (∫ β in arcBand x H, ‖f χ β‖ ^ 2) ≤ D * x.X ^ γ * H :=
        (integral_mono (hInt χ) (hT χ).2.1 (hPoint χ)).trans (hT χ).2.2.2
      have hMeas (a : ℕ) : Measurable (E g a) := by
        change Measurable (fun β => gaussArcExpansion (fun χ => f χ β) a)
        unfold gaussArcExpansion
        exact (Finset.measurable_sum _ (fun χ _ => (hf χ⁻¹).const_mul _)).const_mul _
      exact ⟨hMeas, gaussArcExpansion_lift_bounds hq₀ (hdv g) f (arcBand x H) (by positivity)
        (by positivity) hf hInt (fun χ β hβ => (hPoint χ β).trans ((hT χ).2.2.1 β hβ)) hMean⟩
    have hFinite : volume (arcBand x H) < ⊤ :=
      (measure_mono (show arcBand x H ⊆ Set.Icc (-1 : ℝ) 1 from fun _ hβ => abs_le.mp hβ.1)).trans_lt
        measure_Icc_lt_top
    have hIE (g : {g // g ∈ L}) (a : ℕ) (ha : a ∈ reducedNumerators q) :
        IntegrableOn (fun β => ‖E g a β‖ ^ 2) (arcBand x H) :=
      IntegrableOn.of_bound hFinite (((hLayer g).1 a).norm.pow_const 2).aestronglyMeasurable _
        ((ae_restrict_mem (measurableSet_arcBand x H)).mono fun β hβ => by
          rw [Real.norm_of_nonneg (sq_nonneg _)]
          exact (hLayer g).2.1 a ha β hβ)
    have hCount : (I.card : ℝ) ≤ Dl * x.X ^ η := by
      simpa only [I, L, Finset.card_attach] using hLayers x q hqX
    have hCount₂ : (I.card : ℝ) ^ 2 ≤ Dl ^ 2 * x.X ^ (2 * η) := by
      convert pow_le_pow_left₀ (Nat.cast_nonneg I.card) hCount 2 using 1
      rw [mul_pow, ← Real.rpow_mul_natCast hX.le]
      norm_num only [Nat.cast_ofNat]
      rw [mul_comm η]
    have hγ : γ + 2 * η ≤ ε := by dsimp only [γ]; nlinarith only [hBudget, hη]
    have hη' : 3 * η ≤ ε := by
      have hk₀ : 0 ≤ (k : ℝ) := Nat.cast_nonneg _
      nlinarith only [hBudget, hη, mul_nonneg hk₀ hη.le]
    have hP (a : ℕ) (ha : a ∈ reducedNumerators q) (β : ℝ) (hβ : β ∈ arcBand x H) :
        ‖∑ g ∈ I, E g a β‖ ^ 2 ≤ (I.card : ℝ) ^ 2 * ((q : ℝ) * (D * x.X ^ (1 + γ) * H)) := by
      refine (norm_finsetSum_sq_le I (fun g => E g a β)).trans ?_
      refine (mul_le_mul_of_nonneg_left
        (Finset.sum_le_sum fun g _ => (hLayer g).2.1 a ha β hβ) (Nat.cast_nonneg _)).trans_eq ?_
      rw [Finset.sum_const, nsmul_eq_mul]
      ring
    refine ⟨?_, ?_, ?_⟩
    · intro β hβ
      rw [hRpoints]
      calc
        _ ≤ (I.card : ℝ) * (CRef * x.X ^ (1 + 2 * η) / ((q : ℝ) * H)) := by
          simpa only [Finset.sum_const, nsmul_eq_mul] using
            (norm_sum_le I (fun g => Ref g β)).trans (Finset.sum_le_sum fun g _ => hRefLayer g β hβ)
        _ ≤ (Dl * x.X ^ η) * (CRef * x.X ^ (1 + 2 * η) / ((q : ℝ) * H)) := by gcongr
        _ = (Dl * CRef) * x.X ^ (1 + 3 * η) / ((q : ℝ) * H) := by
          rw [show 1 + 3 * η = η + (1 + 2 * η) by ring, Real.rpow_add hX η (1 + 2 * η)]
          ring
        _ ≤ _ := by
          exact div_le_div_of_nonneg_right (mul_le_mul (le_max_left _ _)
            (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hη'])) (by positivity) (by positivity))
            (by positivity)
    · intro a ha β hβ
      rw [hErr a ha]
      calc
        _ ≤ (I.card : ℝ) ^ 2 * ((q : ℝ) * (D * x.X ^ (1 + γ) * H)) := hP a ha β hβ
        _ ≤ (Dl ^ 2 * x.X ^ (2 * η)) * ((q : ℝ) * (D * x.X ^ (1 + γ) * H)) := by gcongr
        _ = (Dl ^ 2 * D) * x.X ^ (1 + (γ + 2 * η)) * (q : ℝ) * H := by
          rw [show 1 + (γ + 2 * η) = 2 * η + (1 + γ) by ring, Real.rpow_add hX (2 * η) (1 + γ)]
          ring
        _ ≤ _ := by
          exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (mul_le_mul (le_max_right _ _)
            (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hγ])) (by positivity) (by positivity))
            hqR.le) hH₀.le
    · have hNu (a : ℕ) (ha : a ∈ reducedNumerators q) :
          (∫ β in arcBand x H, ‖arcError (cubeRootWeightedBoxValue x cutoff w j r)
            (cubeRootWeightedTupleReference x cutoff j (fun t => w t * cubeRootDyadicWeight r t)) q a β‖ ^ 2) ≤
            (I.card : ℝ) * ∑ g ∈ I, ∫ β in arcBand x H, ‖E g a β‖ ^ 2 := by
        simp_rw [hErr a ha]
        exact integral_norm_finsetSum_sq_le I (fun g => E g a) _ (fun g _ => hIE g a ha)
      calc
        _ ≤ ∑ a ∈ reducedNumerators q, (I.card : ℝ) * ∑ g ∈ I, ∫ β in arcBand x H, ‖E g a β‖ ^ 2 :=
          Finset.sum_le_sum hNu
        _ = (I.card : ℝ) * ∑ g ∈ I, ∑ a ∈ reducedNumerators q, ∫ β in arcBand x H, ‖E g a β‖ ^ 2 := by
          rw [← Finset.mul_sum, Finset.sum_comm]
        _ ≤ (I.card : ℝ) * ∑ _ ∈ I, (q : ℝ) * (D * x.X ^ γ * H) :=
          mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun g _ => (hLayer g).2.2) (Nat.cast_nonneg _)
        _ = (I.card : ℝ) ^ 2 * ((q : ℝ) * (D * x.X ^ γ * H)) := by rw [Finset.sum_const, nsmul_eq_mul]; ring
        _ ≤ (Dl ^ 2 * x.X ^ (2 * η)) * ((q : ℝ) * (D * x.X ^ γ * H)) := by gcongr
        _ = (Dl ^ 2 * D) * x.X ^ (γ + 2 * η) * (q : ℝ) * H := by
          rw [Real.rpow_add hX]
          ring
        _ ≤ _ := by
          exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (mul_le_mul (le_max_right _ _)
            (Real.rpow_le_rpow_of_exponent_le hX₁ hγ) (by positivity) (by positivity)) hqR.le) hH₀.le
  · obtain ⟨hValue, hRef⟩ := cubeRootWeightedBox_zero_of_invalid x hk h16 cutoff w j r hCut hj
      hW.zero_of_product_lt hSingle hr
    simp only [arcError, hValue, hRef, sub_self, norm_zero, zero_pow (by decide : 2 ≠ 0), integral_zero,
      Finset.sum_const_zero]
    exact ⟨fun _ _ => by positivity, fun _ _ _ _ => by positivity, by positivity⟩

end LeanGoldbach
