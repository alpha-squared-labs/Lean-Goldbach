/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootDirectBoxCertificate
import LeanGoldbach.CubeRootProjectionShell

/-! Recursive harmonic bounds for an ordered selection of atom coordinates. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- Dual certificates for the lower and upper endpoints of a linear form. -/
structure CubeRootCellFormBounds (d : ℕ) where
  lowerDual : CubeRootCellDual d
  upperDual : CubeRootCellDual d

namespace CubeRootCellFormBounds

variable {d n : ℕ}
/-- Lower endpoint certified by the dual for the negative of the form. -/
def lower (b : CubeRootCellFormBounds d) (r : CubeRoot31MarkRow) : ℚ := -b.lowerDual.bound r
/-- Upper endpoint certified by the dual for the form. -/
def upper (b : CubeRootCellFormBounds d) (r : CubeRoot31MarkRow) : ℚ := b.upperDual.bound r
/-- Pulls a linear form on projected coordinates back to the original labelled coordinates. -/
private def target (labels : Fin n → Fin (d+1)) (form : Fin n → ℚ) (j : Fin (d+1)) : ℚ :=
  ∑ i, if labels i = j then form i else 0
/-- Checks the two dual inequalities defining the lower and upper projected-form bounds. -/
def valid (b : CubeRootCellFormBounds d) (r : CubeRoot31MarkRow)
    (labels : Fin n → Fin (d+1)) (form : Fin n → ℚ) : Bool :=
  b.lowerDual.check r (target labels (fun i => -form i)) && b.upperDual.check r (target labels form)
/-- A valid cell dual bounds evaluation of the labelled linear form. -/
private theorem sound_bound (c : CubeRootCellDual d) (r : CubeRoot31MarkRow)
    (labels : Fin n → Fin (d+1)) (form : Fin n → ℚ) (h : c.check r (target labels form) = true)
    (p : CubeRootParameters .saving31Over200) {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0) :
    (∑ i, (form i : ℝ) * θ (labels i)) ≤ (c.bound r : ℝ) := by
  have hBound := c.sound r _ h p hθ
  unfold target at hBound
  push_cast at hBound
  simp_rw [sum_mul] at hBound
  rw [sum_comm] at hBound
  simpa only [apply_ite (fun a : ℚ => (a : ℝ)), Rat.cast_zero, ite_mul, zero_mul,
    sum_ite_eq, mem_univ, ite_true] using hBound
/-- The evaluated projected form lies in the certified closed interval. -/
theorem sound (b : CubeRootCellFormBounds d) (r : CubeRoot31MarkRow)
    (labels : Fin n → Fin (d+1)) (form : Fin n → ℚ) (h : b.valid r labels form = true)
    (p : CubeRootParameters .saving31Over200) {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0) :
    (∑ i, (form i : ℝ) * θ (labels i)) ∈ Set.Icc (b.lower r : ℝ) (b.upper r : ℝ) := by
  obtain ⟨hLo, hHi⟩ := Bool.and_eq_true_iff.mp h
  have hl := sound_bound b.lowerDual r labels _ hLo p hθ
  simp only [Rat.cast_neg, neg_mul, sum_neg_distrib] at hl
  exact ⟨by simpa only [lower, Rat.cast_neg] using neg_le.mp hl, sound_bound b.upperDual r labels _ hHi p hθ⟩

end CubeRootCellFormBounds

/-- The dimension records the number of ordered coordinates still integrated. -/
inductive CubeRootProjectionCertificate (d : ℕ) : ℕ → Type
  | box (tail : ℕ) (lowerDual upperDual : CubeRootCellDual d) (terms : ℕ) (logCap : ℚ) :
      CubeRootProjectionCertificate d (tail+1)
  | split (m n : ℕ) (left : CubeRootProjectionCertificate d m) (right : CubeRootProjectionCertificate d n) :
      CubeRootProjectionCertificate d (m+n)
  | fiber (tail : ℕ) (pivot : Fin (tail+1)) (form : Fin (tail+1) → ℚ)
      (lowerDual : CubeRootCellDual d) (fiberBounds : CubeRootCellFormBounds d)
      (remaining : CubeRootProjectionCertificate d tail) : CubeRootProjectionCertificate d (tail+1)
  | shell (tail : ℕ) (lowerDual : CubeRootCellDual d) (sumBounds : CubeRootCellFormBounds d) (productLower : ℚ) :
      CubeRootProjectionCertificate d (tail+1)

namespace CubeRootProjectionCertificate

variable {d : ℕ}

/-- A shell's lower bound on the product may use a separate certificate for
the geometry of the full cell. -/
abbrev ProductCheck (d : ℕ) := {n : ℕ} → (Fin n → Fin (d+1)) → ℚ → Bool
/-- Single-coordinate linear form with the given coefficient. -/
private def unitTarget (i : Fin (d+1)) (v : ℚ) (j : Fin (d+1)) : ℚ := if i = j then v else 0
/-- The single-coordinate dual bounds that coefficient times the selected coordinate. -/
private theorem unitTarget_sound (c : CubeRootCellDual d) (r : CubeRoot31MarkRow)
    (p : CubeRootParameters .saving31Over200) {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0)
    (i : Fin (d+1)) (v : ℚ) (h : c.check r (unitTarget i v) = true) :
    (v : ℝ) * θ i ≤ (c.bound r : ℝ) := by
  have hBound := c.sound r _ h p hθ
  simpa only [unitTarget, apply_ite (fun a : ℚ => (a : ℝ)), Rat.cast_zero, ite_mul, zero_mul,
    sum_ite_eq, mem_univ, ite_true] using hBound
/-- Applying a negative unit-coordinate dual yields a lower bound on the selected coordinate. -/
private theorem lower_sound (c : CubeRootCellDual d) (r : CubeRoot31MarkRow)
    (p : CubeRootParameters .saving31Over200) {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0)
    (i : Fin (d+1)) (h : c.check r (unitTarget i (-1)) = true) :
    -(c.bound r : ℝ) ≤ θ i := by
  have hBound := unitTarget_sound c r p hθ i (-1) h
  simp only [Rat.cast_neg, Rat.cast_one, neg_one_mul] at hBound
  exact neg_le.mp hBound
/-- Lower sum bound for the translated shell after subtracting the common floor. -/
private def shellLower (tail : ℕ) (r : CubeRoot31MarkRow) (c : CubeRootCellDual d)
    (sums : CubeRootCellFormBounds d) : ℚ := sums.lower r - (tail+1 : ℕ) * -c.bound r
/-- Upper sum bound for the translated shell after subtracting the common floor. -/
private def shellUpper (tail : ℕ) (r : CubeRoot31MarkRow) (c : CubeRootCellDual d)
    (sums : CubeRootCellFormBounds d) : ℚ := sums.upper r - (tail+1 : ℕ) * -c.bound r
/-- Computes the harmonic mass budget recursively from the projection certificate's geometric pieces. -/
def massCap (r : CubeRoot31MarkRow) : {n : ℕ} → CubeRootProjectionCertificate d n → ℚ
  | _, .box tail _ _ _ logCap => logCap^(tail+1) / (tail+1).factorial
  | _, .split _ _ left right => massCap r left * massCap r right
  | _, .fiber _ _ _ lo bounds rest => ((bounds.upper r - bounds.lower r) / -lo.bound r) * massCap r rest
  | _, .shell tail lo sums P =>
      ((shellUpper tail r lo sums)^(tail+1) - (shellLower tail r lo sums)^(tail+1)) /
        (((tail+1).factorial : ℚ)^2) / P
/-- Checks the rational inequalities and label restrictions in the projection certificate. -/
def valid (r : CubeRoot31MarkRow) :
    {n : ℕ} → CubeRootProjectionCertificate d n → (Fin n → Fin (d+1)) → Bool
  | _, .box tail lo hi terms logCap, labels =>
      let l := -lo.bound r
      let u := hi.bound r
      lo.check r (unitTarget (labels 0) (-1)) && hi.check r (unitTarget (labels (Fin.last tail)) 1) &&
        decide (0 < l) && decide (l ≤ u) && decide (cubeRootBoxLogBound terms l u ≤ logCap)
  | _, .split m n left right, labels =>
      valid r left (labels ∘ Fin.castAdd n) && valid r right (labels ∘ Fin.natAdd m)
  | _, .fiber _ pivot form lo bounds rest, labels =>
      lo.check r (unitTarget (labels pivot) (-1)) && decide (0 < -lo.bound r) &&
        decide (form pivot = 1) && bounds.valid r labels form && decide (bounds.lower r ≤ bounds.upper r) &&
        valid r rest (labels ∘ pivot.succAbove)
  | _, .shell tail lo sums P, labels =>
      lo.check r (unitTarget (labels 0) (-1)) && decide (0 < -lo.bound r) &&
        sums.valid r labels (fun _ => 1) && decide (0 ≤ shellLower tail r lo sums) &&
        decide (0 < shellUpper tail r lo sums) && decide (shellLower tail r lo sums ≤ shellUpper tail r lo sums) &&
        decide (0 < P)
/-- Checks all vertex-product requirements in a projection certificate with the supplied product checker. -/
def checkProducts (productCheck : ProductCheck d) :
    {n : ℕ} → CubeRootProjectionCertificate d n → (Fin n → Fin (d+1)) → Bool
  | _, .box .., _ => true
  | _, .split m n left right, labels =>
      checkProducts productCheck left (labels ∘ Fin.castAdd n) && checkProducts productCheck right (labels ∘ Fin.natAdd m)
  | _, .fiber _ pivot _ _ _ rest, labels => checkProducts productCheck rest (labels ∘ pivot.succAbove)
  | _, .shell _ _ _ P, labels => productCheck labels P
/-- Bounds harmonic mass inside an ordered box by the factorial-normalized logarithmic volume. -/
private theorem integral_le_orderedBox {n : ℕ} {P : Set (Fin n → ℝ)} {l u : ℝ}
    (hl : 0 < l) (hlu : l ≤ u) (hSub : P ⊆ cubeRootOrderedBox n l u) :
    (∫ a in P, ∏ j, (a j)⁻¹) ≤ (Real.log u - Real.log l)^n / n.factorial := by
  let B := cubeRootOrderedBox n l u
  have hB : IsCompact B := isCompact_cubeRootOrderedBox _ _ _
  have hPos (a : Fin n → ℝ) (ha : a ∈ B) (i : Fin n) : 0 < a i := hl.trans_le (ha.2.1 i)
  have hInt : IntegrableOn (fun a : Fin n → ℝ => ∏ i, (a i)⁻¹) B :=
    (continuousOn_finsetProd _ (fun i _ => (continuous_apply i).continuousOn.inv₀
    (fun a ha => (hPos a ha i).ne'))).integrableOn_compact (μ := volume) hB
  have hNN : 0 ≤ᵐ[volume.restrict B] fun a => ∏ i, (a i)⁻¹ :=
    (ae_restrict_mem hB.measurableSet).mono (fun a ha => prod_nonneg (fun i _ => inv_nonneg.mpr (hPos a ha i).le))
  exact (setIntegral_mono_set hInt hNN hSub.eventuallySubset).trans_eq (integral_cubeRootOrderedBox_harmonic n hl hlu)

/-- Every accepted composition of boxes, splits, fibers, and shells bounds
the harmonic mass of the specified projection of the closed cell. -/
theorem harmonic_le {n : ℕ} (b : CubeRootProjectionCertificate d n) (r : CubeRoot31MarkRow)
    (p : CubeRootParameters .saving31Over200) (productCheck : ProductCheck d)
    (hProduct : ∀ {m} (labels : Fin m → Fin (d+1)) P, productCheck labels P = true →
      ∀ θ ∈ r.cell d p 0, (P : ℝ) ≤ ∏ i, θ (labels i))
    (labels : Fin n → Fin (d+1)) (hLabels : StrictMono labels) (h : b.valid r labels = true)
    (hProducts : b.checkProducts productCheck labels = true) :
    (∫ a in (fun θ i => θ (labels i)) '' r.cell d p 0, ∏ i, (a i)⁻¹) ≤ (b.massCap r : ℝ) := by
  let K := r.cell d p 0
  have hCompact {m : ℕ} (I : Fin m → Fin (d+1)) : IsCompact ((fun θ i => θ (I i)) '' K) :=
    (r.cell_compact d p 0).image (continuous_pi fun i => continuous_apply (I i))
  have hPositive {m : ℕ} (I : Fin m → Fin (d+1)) : ∀ a ∈ (fun θ i => θ (I i)) '' K, ∀ i, 0 < a i := by
    rintro _ ⟨θ, hθ, rfl⟩ i
    exact (by linarith only [p.width_bounds.1] : 0 < p.width).trans_le ((r.cell_subset d p 0 hθ).1 (I i)).1
  induction b with
  | box tail lo hi terms logCap =>
    simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨⟨hLo, hHi⟩, hl⟩, hlu⟩, hLog⟩ := h
    have hl' : 0 < -(lo.bound r : ℝ) := by exact_mod_cast hl
    have hlu' : -(lo.bound r : ℝ) ≤ (hi.bound r : ℝ) := by exact_mod_cast hlu
    have hSub : (fun θ i => θ (labels i)) '' K ⊆ cubeRootOrderedBox (tail+1) (-(lo.bound r : ℝ)) (hi.bound r) := by
      rintro _ ⟨θ, hθ, rfl⟩
      have hM := (r.cell_subset d p 0 hθ).2.1.comp hLabels.monotone
      have hL := lower_sound lo r p hθ (labels 0) hLo
      have hU : θ (labels (Fin.last tail)) ≤ (hi.bound r : ℝ) := by
        simpa using unitTarget_sound hi r p hθ (labels (Fin.last tail)) 1 hHi
      exact ⟨hM, fun i => hL.trans (hM (Fin.zero_le i)), fun i => (hM (Fin.le_last i)).trans hU⟩
    have hLog' := (cubeRootBox_log_le terms hl hlu).trans (Rat.cast_le.mpr hLog)
    rw [Rat.cast_neg] at hLog'
    simp only [massCap, Rat.cast_div, Rat.cast_pow, Rat.cast_natCast]
    refine (integral_le_orderedBox hl' hlu' hSub).trans (div_le_div_of_nonneg_right ?_ (Nat.cast_nonneg _))
    exact pow_le_pow_left₀ (sub_nonneg.mpr (Real.log_le_log hl' hlu')) hLog' _
  | split m n left right ihl ihr =>
    simp only [valid, Bool.and_eq_true] at h
    simp only [checkProducts, Bool.and_eq_true] at hProducts
    have hL := ihl (labels ∘ Fin.castAdd n) (hLabels.comp (Fin.strictMono_castAdd n)) h.1 hProducts.1
    have hR := ihr (labels ∘ Fin.natAdd m) (hLabels.comp (Fin.strictMono_natAdd m)) h.2 hProducts.2
    have hGeom := cubeRootHarmonicIntegral_le_split (hCompact labels) (hPositive labels)
    rw [Set.image_image, Set.image_image] at hGeom
    have hNN : 0 ≤ ∫ a in (fun θ i => θ ((labels ∘ Fin.natAdd m) i)) '' K, ∏ i, (a i)⁻¹ :=
      setIntegral_nonneg (hCompact _).measurableSet (fun a ha => prod_nonneg
        (fun i _ => inv_nonneg.mpr (hPositive _ a ha i).le))
    have hNLC : 0 ≤ (left.massCap r : ℝ) :=
      (setIntegral_nonneg (hCompact _).measurableSet (fun a ha => prod_nonneg
        (fun i _ => inv_nonneg.mpr (hPositive _ a ha i).le))).trans hL
    simp only [massCap, Rat.cast_mul]
    exact hGeom.trans (mul_le_mul hL hR hNN hNLC)
  | fiber tail pivot form lo bounds rest ih =>
    simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨⟨⟨hLo, hl⟩, hPivot⟩, hf⟩, hWidth⟩, hRest⟩ := h
    let l : ℝ := -(lo.bound r : ℝ)
    let δ : ℝ := (bounds.upper r : ℝ) - (bounds.lower r : ℝ)
    let left (a : Fin tail → ℝ) : ℝ := (bounds.lower r : ℝ) -
      ∑ i, (form (pivot.succAbove i) : ℝ) * a i
    have hl' : 0 < l := by dsimp [l]; exact_mod_cast hl
    have hδ : 0 ≤ δ := sub_nonneg.mpr (Rat.cast_le.mpr hWidth)
    have hGeom := cubeRootHarmonicIntegral_le_fiberWidth pivot (hCompact labels) (hPositive labels) hl' hδ left
      (by
        rintro _ ⟨θ, hθ, rfl⟩
        refine ⟨lower_sound lo r p hθ (labels pivot) hLo, ?_⟩
        obtain ⟨hL, hU⟩ := bounds.sound r labels form hf p hθ
        rw [pivot.sum_univ_succAbove] at hL hU
        simp only [hPivot, Rat.cast_one, one_mul] at hL hU
        exact ⟨by dsimp [left]; linarith only [hL], by dsimp [left, δ]; linarith only [hU]⟩)
    rw [Set.image_image] at hGeom
    simp only [massCap, Rat.cast_mul, Rat.cast_div, Rat.cast_sub, Rat.cast_neg]
    exact hGeom.trans (mul_le_mul_of_nonneg_left (ih _ (hLabels.comp (Fin.strictMono_succAbove pivot)) hRest hProducts)
      (div_nonneg hδ hl'.le))
  | shell tail lo sums P =>
    simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨⟨⟨⟨hLo, hl⟩, hSums⟩, hs⟩, hu⟩, hsu⟩, hP⟩ := h
    have hl' : 0 < -(lo.bound r : ℝ) := by exact_mod_cast hl
    have hGeom := cubeRootHarmonicIntegral_le_orderedShell (hCompact labels) hl' (Rat.cast_nonneg.mpr hs)
      (Rat.cast_pos.mpr hu) (Rat.cast_le.mpr hsu) (Rat.cast_pos.mpr hP) (by
        rintro _ ⟨θ, hθ, rfl⟩
        refine ⟨(r.cell_subset d p 0 hθ).2.1.comp hLabels.monotone, lower_sound lo r p hθ (labels 0) hLo,
          ?_, hProduct labels P hProducts θ hθ⟩
        have hBound := sums.sound r labels (fun _ => 1) hSums p hθ
        simp only [Rat.cast_one, one_mul] at hBound
        unfold shellLower shellUpper
        push_cast
        exact ⟨sub_le_sub_right hBound.1 _, sub_le_sub_right hBound.2 _⟩)
    simpa only [massCap, Rat.cast_div, Rat.cast_sub, Rat.cast_pow, Rat.cast_natCast] using hGeom

end CubeRootProjectionCertificate

end LeanGoldbach
