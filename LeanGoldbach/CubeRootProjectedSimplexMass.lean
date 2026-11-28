/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCellSimplex

/-! Integrate the harmonic weight over an arbitrary marked projection by a
finite cover of rational simplices in the projected coordinate space. -/

noncomputable section
open MeasureTheory Finset
namespace LeanGoldbach
/-- Harmonic density on the projected coordinates, the product of their reciprocals. -/
private def projectionHarmonic {m : ℕ} (a : Fin m → ℝ) : ℝ := ∏ i, (a i)⁻¹
/-- The reciprocal-coordinate product is convex on the indicated positive convex domain. -/
private theorem harmonic_convex {m : ℕ} {K : Set (Fin m → ℝ)} (hK : Convex ℝ K)
    (hPos : ∀ a ∈ K, ∀ i, 0 < a i) : ConvexOn ℝ K projectionHarmonic := by
  let f (a : Fin m → ℝ) := ∑ j, -Real.log (a j)
  have he (a : Fin m → ℝ) (ha : a ∈ K) : Real.exp (f a) = projectionHarmonic a := by
    simp only [f, Real.exp_sum, Real.exp_neg, Real.exp_log (hPos a ha _), projectionHarmonic]
  refine ⟨hK, ?_⟩
  intro x hx y hy a b ha hb hab
  have h₀ (j : Fin m) : -Real.log ((a • x + b • y) j) ≤ a * (-Real.log (x j)) + b * (-Real.log (y j)) := by
    have h := strictConcaveOn_log_Ioi.concaveOn.2 (hPos x hx j) (hPos y hy j) ha hb hab
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at *
    linarith only [h]
  have h := sum_le_sum (s := univ) (fun j _ => h₀ j)
  rw [sum_add_distrib, ← mul_sum, ← mul_sum] at h
  rw [← he _ (hK hx hy ha hb hab), ← he _ hx, ← he _ hy]
  exact (Real.exp_le_exp.mpr h).trans (convexOn_exp.2 (Set.mem_univ _) (Set.mem_univ _) ha hb hab)
/-- A rational list of m+1 vertices in an m-dimensional projection. -/
abbrev CubeRootProjectionVertices (m : ℕ) := Fin (m+1) → Fin m → ℚ

namespace CubeRootProjectionVertices

variable {m : ℕ} (v : CubeRootProjectionVertices m)
/-- The real convex hull of the rational projection vertices. -/
def hull : Set (Fin m → ℝ) := convexHull ℝ (Set.range fun j i => (v j i : ℝ))
/-- Oriented determinant of the projected vertex-difference matrix. -/
def determinant : ℚ :=
  let M := cubeRootVertexMatrix v
  BirdDet.birdDet m (.ofFn fun i : Fin (m*m) => M i.divNat i.modNat)
/-- Vertex quadrature bound given by the absolute determinant times the average harmonic vertex weight divided by the volume factorial. -/
def upper : ℚ := |v.determinant| * (∑ j, ∏ i, (v j i)⁻¹) / ((m+1).factorial : ℚ)
/-- Positivity of every coordinate and nondegeneracy of the simplex determinant. -/
def valid : Prop := (∀ j i, 0 < v j i) ∧ v.determinant ≠ 0
/-- Decide whether the projected simplex has positive coordinates at every vertex and nonzero determinant. -/
instance : Decidable v.valid := by unfold valid; infer_instance
/-- All coordinates remain positive throughout the hull of valid projected vertices. -/
private theorem hull_pos (h : v.valid) {a : Fin m → ℝ} (ha : a ∈ v.hull) (i : Fin m) : 0 < a i := by
  apply convexHull_min (t := {b : Fin m → ℝ | 0 < b i}) _ _ ha
  · rintro _ ⟨j, rfl⟩
    exact (Rat.cast_pos (K := ℝ)).mpr (h.1 j i)
  · intro x hx y hy α β hα hβ hab
    change 0 < α * x i + β * y i
    change 0 < x i at hx
    change 0 < y i at hy
    rcases hα.eq_or_lt with rfl | h
    · simpa [show β = 1 by linarith only [hab]] using hy
    · exact add_pos_of_pos_of_nonneg (mul_pos h hx) (mul_nonneg hβ hy.le)
/-- Bounds the harmonic integral of a simplex by its rational vertex quadrature budget. -/
theorem integral_le (h : v.valid) : (∫ a in v.hull, ∏ i, (a i)⁻¹) ≤ (v.upper : ℝ) := by
  let V (j : Fin (m+1)) (i : Fin m) : ℝ := v j i
  have hDet : (v.determinant : ℝ) = (cubeRootVertexMatrix V).det := by
    have hq : v.determinant = (cubeRootVertexMatrix v).det := by
      unfold determinant
      rw [← BirdDet.det_eq_birdDet _ Array.size_ofFn, Matrix.ofArray_ofFn]
    have hM : (Rat.castHom ℝ).mapMatrix (cubeRootVertexMatrix v) = cubeRootVertexMatrix V := by
      ext i j
      simp [RingHom.mapMatrix, cubeRootVertexMatrix, V, Matrix.map_apply]
    rw [hq]
    exact ((Rat.castHom ℝ).map_det _).trans (congrArg Matrix.det hM)
  have hd : (cubeRootVertexMatrix V).det ≠ 0 := hDet ▸ Rat.cast_ne_zero.mpr h.2
  have hInt := cubeRootSimplex_integral_le_vertices V hd projectionHarmonic
    (Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).inv))
    (continuousOn_finsetProd _ (fun i _ => (continuous_apply i).continuousOn.inv₀ (fun a ha => (v.hull_pos h ha i).ne')))
    (harmonic_convex (convex_convexHull _ _) (fun a ha i => v.hull_pos h ha i))
  unfold upper
  push_cast
  rw [hDet]
  exact hInt

end CubeRootProjectionVertices
/-- A cover by verified projected simplices bounds the harmonic integral by the sum of their budgets. -/
theorem cubeRootProjection_harmonic_le_simplexCover {m : ℕ} (K : Set (Fin m → ℝ))
    (hK : IsCompact K) (S : List (CubeRootProjectionVertices m)) (hS : ∀ v ∈ S, v.valid)
    (hCover : ∀ a ∈ K, ∃ v ∈ S, a ∈ v.hull) :
    (∫ a in K, ∏ i, (a i)⁻¹) ≤ ((S.map (·.upper)).sum : ℚ) := by
  let f := @projectionHarmonic m
  have hH (v : CubeRootProjectionVertices m) : IsCompact v.hull := (Set.finite_range _).isCompact_convexHull ℝ
  have hInt (T : Set (Fin m → ℝ)) (hT : IsCompact T) (hPos : ∀ a ∈ T, ∀ i, 0 < a i) :
      Integrable (T.indicator f) := by
    apply (integrable_indicator_iff hT.measurableSet).mpr
    exact (continuousOn_finsetProd _ (fun i _ => (continuous_apply i).continuousOn.inv₀
      (fun a ha => (hPos a ha i).ne'))).integrableOn_compact hT
  have hKP a (ha : a ∈ K) i : 0 < a i := by
    obtain ⟨v,hv,h⟩ := hCover a ha
    exact v.hull_pos (hS v hv) h i
  let g (i : Fin S.length) := (S.get i).hull.indicator f
  have hg i : Integrable (g i) := hInt _ (hH _) (fun a ha j => (S.get i).hull_pos (hS _ (S.get_mem i)) ha j)
  have hDom (a : Fin m → ℝ) : K.indicator f a ≤ ∑ i, g i a := by
    have hNN (i : Fin S.length) : 0 ≤ g i a :=
      Set.indicator_nonneg (fun a ha => prod_nonneg (fun j _ =>
        inv_nonneg.mpr ((S.get i).hull_pos (hS _ (S.get_mem i)) ha j).le)) a
    by_cases ha : a ∈ K
    · obtain ⟨v,hv,h⟩ := hCover a ha
      obtain ⟨i,rfl⟩ := List.mem_iff_get.mp hv
      rw [Set.indicator_of_mem ha, ← show g i a = f a from Set.indicator_of_mem h f]
      exact single_le_sum (fun i _ => hNN i) (mem_univ i)
    · rw [Set.indicator_of_notMem ha]
      exact sum_nonneg (fun i _ => hNN i)
  calc
    _ = ∫ a, K.indicator f a := (integral_indicator hK.measurableSet).symm
    _ ≤ ∫ a, ∑ i, g i a := integral_mono (hInt K hK hKP) (integrable_finsetSum _ (fun i _ => hg i)) hDom
    _ = ∑ i : Fin S.length, ∫ a in (S.get i).hull, f a := by
      rw [integral_finsetSum _ (fun i _ => hg i)]
      exact sum_congr rfl (fun i _ => integral_indicator (hH (S.get i)).measurableSet)
    _ ≤ ∑ i : Fin S.length, ((S.get i).upper : ℝ) := sum_le_sum (fun i _ => (S.get i).integral_le (hS _ (S.get_mem i)))
    _ = _ := by
      rw [← List.sum_ofFn, Rat.cast_list_sum, List.map_map]
      congr 1
      exact List.ofFn_getElem_eq_map S (fun s => (s.upper : ℝ))

/-- Every point of a rational simplex belongs to a leaf of its midpoint
subdivision, including points on shared facets. -/
theorem cubeRootSubdivision_covers {m : ℕ} (edge : ℕ → Fin (m+1) × Fin (m+1))
    (depth n : ℕ) (v : Fin (m+1) → Fin (m+1) → ℚ) {a : Fin (m+1) → ℝ}
    (ha : a ∈ convexHull ℝ (Set.range fun j i => (v j i : ℝ))) :
    ∃ u ∈ cubeRootSimplexSubdivision edge depth n v, a ∈ convexHull ℝ (Set.range fun j i => (u j i : ℝ)) := by
  induction depth generalizing n v with
  | zero => exact ⟨v, List.mem_cons_self, ha⟩
  | succ depth ih =>
    rcases e : edge n with ⟨i,j⟩
    have hCast (r t : Fin (m+1)) : (fun k l => ((cubeRootMidpointReplace (R := ℚ) v r t k l : ℚ) : ℝ)) =
        cubeRootMidpointReplace (fun k l => (v k l : ℝ)) r t := by
      funext k l
      by_cases h : k = r
      · subst k
        simp [cubeRootMidpointReplace]
      · simp [cubeRootMidpointReplace, h]
    rcases cubeRootVertexHull_subset_midpointChildren (fun k l => (v k l : ℝ)) i j ha with h | h
    · obtain ⟨w,hw,hwa⟩ := ih (2*n+1) (cubeRootMidpointReplace v i j) ((hCast i j).symm ▸ h)
      exact ⟨w, by simpa only [cubeRootSimplexSubdivision, e, List.mem_append] using
        (Or.inl hw : w ∈ cubeRootSimplexSubdivision edge depth (2*n+1) (cubeRootMidpointReplace v i j) ∨
          w ∈ cubeRootSimplexSubdivision edge depth (2*n+2) (cubeRootMidpointReplace v j i)), hwa⟩
    · obtain ⟨w,hw,hwa⟩ := ih (2*n+2) (cubeRootMidpointReplace v j i) ((hCast j i).symm ▸ h)
      exact ⟨w, by simpa only [cubeRootSimplexSubdivision, e, List.mem_append] using
        (Or.inr hw : w ∈ cubeRootSimplexSubdivision edge depth (2*n+1) (cubeRootMidpointReplace v i j) ∨
          w ∈ cubeRootSimplexSubdivision edge depth (2*n+2) (cubeRootMidpointReplace v j i)), hwa⟩

end LeanGoldbach
