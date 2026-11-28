/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootProjectionBoxCheck
import LeanGoldbach.CubeRootGroupFloorDensity
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-! Direct harmonic bounds using a certified lower bound for one deleted coordinate
and a product of ordered boxes in the remaining coordinates. -/

noncomputable section
open Finset MeasureTheory

namespace LeanGoldbach

/-- Upper Taylor bound for the logarithmic width of an interval. -/
def cubeRootBoxLogBound (n : ℕ) (l u : ℚ) : ℚ :=
  let t := (u-l)/(u+l)
  2 * ((∑ i ∈ range n, t^(2*i+1)/(2*i+1)) + t^(2*n+1)/(1-t^2))
/-- Bound the logarithmic width of a positive interval by the rational quadrature estimate for that box. -/
theorem cubeRootBox_log_le (n : ℕ) {l u : ℚ} (hl : 0 < l) (hu : l ≤ u) :
    Real.log (u : ℝ) - Real.log (l : ℝ) ≤ (cubeRootBoxLogBound n l u : ℝ) := by
  let t : ℝ := ((u:ℝ)-l)/(u+l)
  have hl' : 0 < (l : ℝ) := by exact_mod_cast hl
  have hu' : (l : ℝ) ≤ u := by exact_mod_cast hu
  have hs : 0 < (u : ℝ)+l := by linarith
  have h0 : 0 ≤ t := div_nonneg (sub_nonneg.mpr hu') hs.le
  have h1 : t < 1 := (div_lt_one hs).mpr (by linarith)
  have he : (1+t)/(1-t) = (u:ℝ)/l := by
    apply (div_eq_div_iff (sub_pos.mpr h1).ne' hl'.ne').mpr
    dsimp only [t]
    field_simp [hs.ne']
    ring
  have h := Real.log_div_le_sum_range_add h0 h1 n
  rw [he, Real.log_div (hl'.trans_le hu').ne' hl'.ne'] at h
  unfold cubeRootBoxLogBound
  push_cast
  change _ ≤ 2 * ((∑ i ∈ range n, t^(2*i+1)/(2*(i:ℝ)+1)) + t^(2*n+1)/(1-t^2))
  linarith only [h]
/-- Identify the harmonic integral on the ordered selected coordinates with the integral on the marked projection. -/
private theorem projected_harmonic_integral {k d : ℕ} (I : Finset (Fin k)) (hd : I.card = d)
    {K : Set (Fin k → ℝ)} :
    (∫ a in (fun θ => θ ∘ I.orderEmbOfFin hd) '' K, ∏ j, (a j)⁻¹) =
      ∫ a in cubeRootMarkProjection I '' K, ∏ j, (a j)⁻¹ := by
  subst d
  rfl

/-- On the fixed-sum hyperplane one can delete any label at unit Jacobian.
The omitted reciprocal is bounded using the chosen lower endpoint. -/
theorem cubeRootSimplexHarmonic_le_erase {d : ℕ} (pivot : Fin (d+1))
    {K : Set (Fin (d+1) → ℝ)} (hK : IsCompact K) (hs : ∀ θ ∈ K, ∑ i, θ i = 1)
    (hp : ∀ θ ∈ K, ∀ i, 0 < θ i) {l : ℝ} (hl : 0 < l) (hPivot : ∀ θ ∈ K, l ≤ θ pivot) :
    (∫ a in cubeRootSimplexProjection '' K, cubeRootSimplexHarmonic 1 a) ≤
      l⁻¹ * ∫ a in cubeRootMarkProjection (univ.erase pivot) '' K, ∏ j, (a j)⁻¹ := by
  let I := univ.erase pivot
  have hd : I.card = d := by simp [I]
  have hEmb : pivot.succAbove = I.orderEmbOfFin hd :=
    Finset.orderEmbOfFin_unique hd (fun j => mem_erase.mpr ⟨Fin.succAbove_ne _ _, mem_univ _⟩)
      (Fin.strictMono_succAbove pivot)
  let ρ := (finSuccEquivLast (n := d)).trans (finSuccEquiv' pivot).symm
  have hρ (j : Fin d) : ρ j.castSucc = pivot.succAbove j := by simp [ρ]
  let D := cubeRootSimplexProjection '' K
  let P := (fun θ : Fin (d+1) → ℝ => θ ∘ pivot.succAbove) '' K
  let F := cubeRootSimplexPermute (k := d) 1 ρ
  have hMap (θ : Fin (d+1) → ℝ) (hθ : θ ∈ K) : F (cubeRootSimplexProjection θ) = θ ∘ pivot.succAbove := by
    funext i
    change cubeRootSimplexLift 1 (cubeRootSimplexProjection θ) (ρ i.castSucc) = _
    rw [cubeRootSimplexLift_projection (hs θ hθ), hρ]
    rfl
  have hImage : F '' D = P := by
    ext b
    constructor
    · rintro ⟨_, ⟨θ, hθ, rfl⟩, rfl⟩
      exact ⟨θ, hθ, (hMap θ hθ).symm⟩
    · rintro ⟨θ, hθ, rfl⟩
      exact ⟨_, ⟨θ, hθ, rfl⟩, hMap θ hθ⟩
  have hD := hK.image (continuous_pi fun i : Fin d => continuous_apply i.castSucc)
  let W (a : Fin d → ℝ) := ∏ i, (a i)⁻¹
  have hCon : ContinuousOn (cubeRootSimplexHarmonic (k := d) 1) D := by
    refine continuousOn_finsetProd _ (fun i _ => ((continuous_apply i).comp
      (continuous_cubeRootSimplexLift 1)).continuousOn.inv₀ ?_)
    rintro _ ⟨θ, hθ, rfl⟩
    exact (cubeRootSimplexLift_projection (hs θ hθ) ▸ hp θ hθ i).ne'
  have hW : ContinuousOn (fun a => l⁻¹ * W (F a)) D := by
    refine continuousOn_const.mul (continuousOn_finsetProd _ (fun j _ => ((continuous_apply (ρ j.castSucc)).comp
      (continuous_cubeRootSimplexLift 1)).continuousOn.inv₀ ?_))
    rintro _ ⟨θ,hθ,rfl⟩
    simpa only [Function.comp_apply, cubeRootSimplexLift_projection (hs θ hθ)] using (hp θ hθ (ρ j.castSucc)).ne'
  have hI := setIntegral_mono_on (μ := volume) (hCon.integrableOn_compact hD) (hW.integrableOn_compact hD)
    hD.measurableSet (fun a ha => by
      obtain ⟨θ, hθ, rfl⟩ := ha
      change cubeRootSimplexHarmonic 1 (cubeRootSimplexProjection θ) ≤ l⁻¹ * W (F (cubeRootSimplexProjection θ))
      rw [hMap θ hθ]
      change (∏ i, (cubeRootSimplexLift 1 (cubeRootSimplexProjection θ) i)⁻¹) ≤ _
      rw [cubeRootSimplexLift_projection (hs θ hθ), pivot.prod_univ_succAbove]
      exact mul_le_mul_of_nonneg_right (inv_anti₀ hl (hPivot θ hθ))
        (prod_nonneg fun i _ => inv_nonneg.mpr (hp θ hθ _).le))
  change (∫ a in D, cubeRootSimplexHarmonic 1 a) ≤ ∫ a in D, l⁻¹ * W (F a) at hI
  have hTransport : (∫ a in D, W (F a)) = ∫ a in F '' D, W a :=
    ((measurePreserving_cubeRootSimplexPermute 1 ρ).setIntegral_image_emb
      (cubeRootSimplexPermuteEquiv 1 ρ).measurableEmbedding W D).symm
  rw [integral_const_mul, hTransport, hImage] at hI
  have hMass : (∫ a in P, W a) = ∫ a in cubeRootMarkProjection I '' K, ∏ j, (a j)⁻¹ := by
    dsimp only [P, W]
    rw [hEmb]
    exact projected_harmonic_integral I hd
  rw [hMass] at hI
  exact hI
/-- A direct-cost certificate stores the pivot bound, projection boxes and rational logarithmic estimates for a table row. -/
structure CubeRootDirectBoxCertificate (m : ℕ) where
  row : CubeRoot31MarkRow
  pivot : Fin (m+2)
  lowerDual : CubeRootCellDual (m+1)
  boxes : List (CubeRootCellProjectionBox (m+1))
  logs : List (ℕ × ℚ)

namespace CubeRootDirectBoxCertificate

variable {m : ℕ} (s : CubeRootDirectBoxCertificate m)
/-- Select all coordinates except the distinguished pivot for the harmonic projection. -/
def selected : Finset (Fin (m+2)) := univ.erase s.pivot
/-- Removing the pivot from these coordinates leaves a nonempty projection. -/
instance : NeZero s.selected.card := ⟨by simp [selected]⟩
/-- Read the rational logarithmic cap and its quadrature parameter for one box. -/
private def logEntry (i : Fin s.boxes.length) : ℕ × ℚ := s.logs[i.val]?.getD (0, 0)
/-- Bound one ordered block by its logarithmic cap to the block size divided by the factorial. -/
private def logCap (i : Fin s.boxes.length) : ℚ :=
  (s.logEntry i).2^(s.boxes.get i).size / (s.boxes.get i).size.factorial
/-- Check one box's rational upper estimate for logarithmic width against the stored cap. -/
private def checkLog (i : Fin s.boxes.length) : Bool :=
  let b := s.boxes.get i
  decide (cubeRootBoxLogBound (s.logEntry i).1 (b.lower s.row) (b.upper s.row) ≤ (s.logEntry i).2)
/-- Multiply the inverse pivot lower bound by all the ordered box caps to bound the harmonic volume. -/
def volumeBound : ℚ := (-s.lowerDual.bound s.row)⁻¹ * ∏ i, s.logCap i
/-- Verify the positive pivot bound, projected coordinate cover, logarithmic bounds and direct cost of the certificate. -/
def valid : Bool :=
  s.lowerDual.check s.row (fun j => if s.pivot = j then -1 else 0) &&
    decide (0 < -s.lowerDual.bound s.row) && decide (CubeRootCellProjectionBox.checkLabels s.boxes s.selected s.row) &&
    (List.finRange s.boxes.length).all s.checkLog &&
    decide (|(s.row.coefficient : ℚ)| * s.volumeBound ≤ (s.row.directUnits : ℚ)/10^12) &&
    decide (0 ≤ s.volumeBound)
/-- A valid direct-box certificate bounds the row's continuous window density by its recorded units. -/
theorem windowDensity_le_units (hm : m+2 ≤ groupedMaxAtoms) (hr : s.row ∈ cubeRoot31MarkRows (m+2))
    (h : s.valid = true) (x : Scale) (p : CubeRootParameters .saving31Over200) (hCells : CubeRoot31ClosedCellsCover p)
    (part : RoughLogPart) {η : ℝ} (hη : 0 < η) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (s.row.directWindow (m+1) p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((s.row.directUnits : ℝ) / 10^12) := by
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨hDual, hLo⟩, hLabels⟩, hLogs⟩, hCost⟩, hV⟩ := h
  have hBoxes := CubeRootCellProjectionBox.check_of_checkLabels hLabels
  apply s.row.windowDensity_le_units_of_harmonic hm hr x p hCells part hη hu hScale hV _ hCost
  let I := s.selected
  have hL : 0 < -(s.lowerDual.bound s.row : ℝ) := by exact_mod_cast hLo
  have hGeom := cubeRootSimplexHarmonic_le_erase s.pivot (s.row.cell_compact _ p 0)
    (fun θ hθ => (s.row.cell_subset _ p 0 hθ).2.2.1)
    (fun θ hθ i => lt_of_lt_of_le (by linarith only [p.width_bounds.1]) ((s.row.cell_subset _ p 0 hθ).1 i).1) hL
    (fun θ hθ => by
      have hc := s.lowerDual.sound s.row _ hDual p hθ
      simp only [apply_ite (fun a : ℚ => (a : ℝ)), Rat.cast_neg, Rat.cast_one, Rat.cast_zero,
        ite_mul, neg_one_mul, zero_mul, sum_ite_eq, mem_univ, ite_true] at hc
      linarith only [hc])
  have hCap (i : Fin s.boxes.length) :
      (∫ a in cubeRootOrderedBox (s.boxes.get i).size ((s.boxes.get i).lower s.row : ℝ)
        ((s.boxes.get i).upper s.row : ℝ), ∏ j, (a j)⁻¹) ≤ (s.logCap i : ℝ) := by
    let b := s.boxes.get i
    obtain ⟨_, hl, hu, _, _⟩ := hBoxes.2 i
    have hLog := cubeRootBox_log_le (s.logEntry i).1 hl hu
    have hUnit := of_decide_eq_true (List.all_eq_true.mp hLogs i (List.mem_finRange _))
    have hR : (cubeRootBoxLogBound (s.logEntry i).1 (b.lower s.row) (b.upper s.row) : ℝ) ≤ ((s.logEntry i).2 : ℝ) := by
      exact_mod_cast hUnit
    rw [integral_cubeRootOrderedBox_harmonic _ (Rat.cast_pos.mpr hl) (Rat.cast_le.mpr hu)]
    unfold logCap
    push_cast
    exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (sub_nonneg.mpr (Real.log_le_log
      (Rat.cast_pos.mpr hl) (Rat.cast_le.mpr hu))) (hLog.trans hR) _) (Nat.cast_nonneg _)
  have hMass := CubeRootCellProjectionBox.harmonic_le_caps s.boxes p s.row I hBoxes hCap
  have hv : (s.volumeBound : ℝ) = (-(s.lowerDual.bound s.row : ℝ))⁻¹ * ∏ i, (s.logCap i : ℝ) := by
    unfold volumeBound
    push_cast
    rfl
  rw [hv]
  exact hGeom.trans (mul_le_mul_of_nonneg_left hMass (inv_nonneg.mpr hL.le))

end CubeRootDirectBoxCertificate
end LeanGoldbach
