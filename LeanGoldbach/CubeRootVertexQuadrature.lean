/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSimplexMeasure
import LeanGoldbach.CubeRootQuarticUpper
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.Convex.SpecificFunctions.Basic

/-! Harmonic quadrature on a simplex of exponent tuples. -/

noncomputable section

open Finset MeasureTheory
open scoped ENNReal Matrix

namespace LeanGoldbach

/-- A point in a finite convex hull has normalized nonnegative barycentric weights. -/
theorem mem_convexHull_range_iff_weights {ι E : Type*} [Fintype ι] [AddCommGroup E] [Module ℝ E]
    (v : ι → E) (x : E) : x ∈ convexHull ℝ (Set.range v) ↔
      ∃ w : ι → ℝ, (∀ j, 0 ≤ w j) ∧ (∑ j, w j) = 1 ∧ (∑ j, w j • v j) = x := by
  classical
  rw [convexHull_range_eq_exists_affineCombination]
  constructor
  · rintro ⟨S, w, hw, hSum, hx⟩
    let W (i : ι) := if i ∈ S then w i else 0
    have hW : ∀ i ∈ S, W i = w i := fun i hi => ite_eq_left hi
    have hSum' : (∑ i, W i) = ∑ i ∈ S, w i := by
      rw [← Finset.sum_subset (Finset.subset_univ S) (fun i _ hi => ite_eq_right hi)]
      exact Finset.sum_congr rfl hW
    refine ⟨W, fun i => by by_cases hi : i ∈ S <;> simp [W, hi, hw], hSum'.trans hSum, ?_⟩
    rw [← Finset.sum_subset (Finset.subset_univ S) (fun i _ hi => by simp [W, hi])]
    rw [S.affineCombination_eq_linear_combination v w hSum] at hx
    refine (Finset.sum_congr rfl (fun i hi => ?_)).trans hx
    rw [hW i hi]
  · rintro ⟨w, hw, hSum, hx⟩
    refine ⟨Finset.univ, w, fun i _ => hw i, hSum, ?_⟩
    rwa [Finset.affineCombination_eq_linear_combination _ v w hSum]

/-- Columns are the free-coordinate displacements from the last vertex. -/
def cubeRootVertexMatrix {k : ℕ} {R : Type*} [Sub R] (v : Fin (k + 1) → Fin k → R) : Matrix (Fin k) (Fin k) R :=
  Matrix.of (fun i j => v j.castSucc i - v (Fin.last k) i)
/-- Expresses the affine vertex map as a barycentric sum over the lifted simplex coordinates. -/
private theorem cubeRootVertexMap_eq_sum {k : ℕ} (v : Fin (k + 1) → Fin k → ℝ) (a : Fin k → ℝ) :
    Matrix.toLin' (cubeRootVertexMatrix v) a + v (Fin.last k) = ∑ j, cubeRootSimplexLift 1 a j • v j := by
  funext i
  rw [Fin.sum_univ_castSucc]
  change (∑ j, (v j.castSucc i - v (Fin.last k) i) * a j) + v (Fin.last k) i =
      (∑ j : Fin k, cubeRootSimplexLift 1 a j.castSucc • v j.castSucc) i +
        cubeRootSimplexLift 1 a (Fin.last k) * v (Fin.last k) i
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, cubeRootSimplexLift, Fin.snoc_castSucc, Fin.snoc_last,
    sub_mul, Finset.sum_sub_distrib, ← Finset.mul_sum]
  rw [Finset.sum_congr rfl (fun j (_ : j ∈ Finset.univ) => mul_comm (v j.castSucc i) (a j))]
  ring
/-- The affine vertex map takes the standard simplex onto the convex hull of its vertices. -/
private theorem vertexMap_image_simplex {k : ℕ} (v : Fin (k + 1) → Fin k → ℝ) :
    (fun a => Matrix.toLin' (cubeRootVertexMatrix v) a + v (Fin.last k)) '' cubeRootDeficitSimplex k 1 =
      convexHull ℝ (Set.range v) := by
  ext x
  rw [mem_convexHull_range_iff_weights]
  constructor
  · rintro ⟨a, ha, rfl⟩
    refine ⟨cubeRootSimplexLift 1 a, ?_, cubeRootSimplexLift_sum 1 a, (cubeRootVertexMap_eq_sum v a).symm⟩
    intro j
    refine Fin.lastCases ?_ (fun i => ?_) j
    · simpa only [cubeRootSimplexLift, Fin.snoc_last] using sub_nonneg.mpr ha.2
    · simpa only [cubeRootSimplexLift, Fin.snoc_castSucc] using ha.1 i
  · rintro ⟨w, hw, hSum, hx⟩
    let a := cubeRootSimplexProjection w
    have hLift : cubeRootSimplexLift 1 a = w := cubeRootSimplexLift_projection hSum
    have ha : a ∈ cubeRootDeficitSimplex k 1 := by
      refine ⟨fun j => hw _, ?_⟩
      rw [Fin.sum_univ_castSucc] at hSum
      change ∑ j : Fin k, w j.castSucc ≤ _
      linarith only [hSum, hw (Fin.last k)]
    refine ⟨a, ha, ?_⟩
    change Matrix.toLin' (cubeRootVertexMatrix v) a + v (Fin.last k) = x
    rw [cubeRootVertexMap_eq_sum, hLift, hx]
/-- Computes the common integral of each barycentric coordinate over the standard simplex. -/
private theorem integral_cubeRootSimplexLift_coordinate {k : ℕ} (j : Fin (k + 1)) :
    (∫ a in cubeRootDeficitSimplex k 1, cubeRootSimplexLift 1 a j) = 1 / ((k + 1).factorial : ℝ) := by
  let powers : Fin (k + 1) → ℕ := Pi.single j 1
  have hSum : (∑ i, powers i) = 1 := by
    unfold powers
    rw [Finset.sum_eq_single j (fun i _ hi => Pi.single_eq_of_ne hi _) (fun h => (h (Finset.mem_univ j)).elim),
      Pi.single_eq_same]
  have hFact : (∏ i, ((powers i).factorial : ℝ)) = 1 := by
    refine Finset.prod_eq_one (fun i _ => ?_)
    by_cases hi : i = j
    · subst i
      simp [powers]
    · rw [show powers i = 0 from Pi.single_eq_of_ne hi _]
      simp
  have hPoint (a : Fin k → ℝ) : cubeRootDeficitMonomial powers 1 a = cubeRootSimplexLift 1 a j := by
    have hProd : (∏ i, cubeRootSimplexLift 1 a i ^ powers i) = cubeRootSimplexLift 1 a j := by
      rw [Finset.prod_eq_single j (fun i _ hi => by rw [show powers i = 0 from Pi.single_eq_of_ne hi _, pow_zero])
        (fun h => (h (Finset.mem_univ j)).elim)]
      simp [powers]
    rw [← hProd, Fin.prod_univ_castSucc]
    simp only [cubeRootDeficitMonomial, cubeRootSimplexLift, Fin.snoc_castSucc, Fin.snoc_last]
  have h := cubeRootDeficitSimplex_integral_monomial powers (show (0 : ℝ) ≤ 1 by norm_num)
  simp_rw [hPoint] at h
  rw [hSum, hFact, one_pow, mul_one, Nat.add_comm 1 k] at h
  exact h

/-- The integral of a convex weight over a nondegenerate simplex is bounded by
its volume times the mean of the vertex values. -/
theorem cubeRootSimplex_integral_le_vertices {k : ℕ} (v : Fin (k + 1) → Fin k → ℝ)
    (hDet : (cubeRootVertexMatrix v).det ≠ 0) (f : (Fin k → ℝ) → ℝ)
    (hfMeas : Measurable f) (hfCont : ContinuousOn f (convexHull ℝ (Set.range v)))
    (hfConvex : ConvexOn ℝ (convexHull ℝ (Set.range v)) f) :
    (∫ a in convexHull ℝ (Set.range v), f a) ≤
      |(cubeRootVertexMatrix v).det| * (∑ j, f (v j)) / ((k + 1).factorial : ℝ) := by
  let K := convexHull ℝ (Set.range v)
  let D := cubeRootDeficitSimplex k 1
  let M := cubeRootVertexMatrix v
  let T (a : Fin k → ℝ) := Matrix.toLin' M a + v (Fin.last k)
  have hT : Continuous T := (Matrix.toLin' M).continuous_of_finiteDimensional.add continuous_const
  have hInj : Function.Injective T := fun _ _ h => M.mulVec_injective_of_det_ne_zero hDet (add_right_cancel h)
  have hD : IsCompact D := isCompact_cubeRootDeficitSimplex _ _
  have hImage : T '' D = K := vertexMap_image_simplex v
  have hK : IsCompact K := by rw [← hImage]; exact hD.image hT
  have hTD : Set.MapsTo T D K := fun a ha => hImage ▸ Set.mem_image_of_mem T ha
  have hPreimage : T ⁻¹' K = D := hImage ▸ Set.preimage_image_eq _ hInj
  have hMap : Measure.map T volume = ENNReal.ofReal |M.det|⁻¹ • (volume : Measure (Fin k → ℝ)) := by
    have hTranslate : Measurable (fun a : Fin k → ℝ => a + v (Fin.last k)) := (continuous_id.add continuous_const).measurable
    rw [show T = (fun a => a + v (Fin.last k)) ∘ Matrix.toLin' M from rfl,
      ← Measure.map_map hTranslate (Matrix.toLin' M).continuous_of_finiteDimensional.measurable,
      Real.map_matrix_volume_pi_eq_smul_volume_pi hDet, abs_inv, Measure.map_smul _ hTranslate.aemeasurable,
      map_add_right_eq_self]
  have hI : (∫ a in D, f (T a)) = |M.det|⁻¹ * ∫ a in K, f a := by
    have hi := integral_map (μ := (volume : Measure (Fin k → ℝ))) hT.measurable.aemeasurable
      ((hfMeas.indicator hK.measurableSet).aestronglyMeasurable (μ := volume.map T))
    rw [hMap, integral_smul_measure, ENNReal.toReal_ofReal (inv_nonneg.mpr (abs_nonneg _)),
      smul_eq_mul, integral_indicator hK.measurableSet] at hi
    have hInd (a : Fin k → ℝ) : K.indicator f (T a) = D.indicator (fun x => f (T x)) a := by
      rw [← hPreimage]
      rfl
    simp_rw [hInd] at hi
    rw [integral_indicator hD.measurableSet] at hi
    exact hi.symm
  have hTerm (j : Fin (k + 1)) : IntegrableOn (fun a => cubeRootSimplexLift 1 a j * f (v j)) D :=
    (((continuous_apply j).comp (continuous_cubeRootSimplexLift 1)).mul_const _).continuousOn.integrableOn_compact hD
  have hUpper : (∫ a in D, f (T a)) ≤ ∫ a in D, ∑ j, cubeRootSimplexLift 1 a j * f (v j) := by
    refine setIntegral_mono_on ((hfCont.comp hT.continuousOn hTD).integrableOn_compact hD)
      (integrable_finsetSum _ (fun j _ => hTerm j)) hD.measurableSet ?_
    intro a ha
    rw [show T a = ∑ j, cubeRootSimplexLift 1 a j • v j from cubeRootVertexMap_eq_sum v a]
    refine hfConvex.map_sum_le (fun j _ => ?_) (cubeRootSimplexLift_sum 1 a) (fun j _ => subset_convexHull ℝ _ ⟨j, rfl⟩)
    refine Fin.lastCases ?_ (fun i => ?_) j
    · simpa only [cubeRootSimplexLift, Fin.snoc_last] using sub_nonneg.mpr ha.2
    · simpa only [cubeRootSimplexLift, Fin.snoc_castSucc] using ha.1 i
  have hMoment : (∫ a in D, ∑ j, cubeRootSimplexLift 1 a j * f (v j)) =
      (1 / ((k + 1).factorial : ℝ)) * ∑ j, f (v j) := by
    rw [integral_finsetSum _ (fun j _ => hTerm j), Finset.mul_sum]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    rw [integral_mul_const]
    exact congrArg (fun r => r * f (v j)) (integral_cubeRootSimplexLift_coordinate j)
  rw [hMoment] at hUpper
  have hAbs : 0 < |M.det| := abs_pos.mpr hDet
  change (∫ a in K, f a) ≤ |M.det| * _ / _
  calc
    _ = |M.det| * ∫ a in D, f (T a) := by rw [hI, ← mul_assoc, mul_inv_cancel₀ hAbs.ne', one_mul]
    _ ≤ |M.det| * ((1 / ((k + 1).factorial : ℝ)) * ∑ j, f (v j)) := mul_le_mul_of_nonneg_left hUpper hAbs.le
    _ = _ := by ring

/-- The simplex lift preserves affine combinations with coefficients summing to one. -/
private theorem cubeRootSimplexLift_combo {k : ℕ} (s : ℝ) (x y : Fin k → ℝ) {a b : ℝ} (hab : a + b = 1) :
    cubeRootSimplexLift s (a • x + b • y) = a • cubeRootSimplexLift s x + b • cubeRootSimplexLift s y := by
  funext i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · simp only [cubeRootSimplexLift, Fin.snoc_last, Finset.sum_add_distrib, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, ← Finset.mul_sum]
    nlinarith only [congrArg (fun z : ℝ => z * s) hab]
  · simp only [cubeRootSimplexLift, Fin.snoc_castSucc, Pi.add_apply, Pi.smul_apply]

/-- The product of reciprocal positive coordinates is convex on each fixed-sum slice. -/
theorem convexOn_cubeRootSimplexHarmonic {k : ℕ} {s : ℝ} {K : Set (Fin k → ℝ)} (hK : Convex ℝ K)
    (hPos : ∀ x ∈ K, ∀ j, 0 < cubeRootSimplexLift s x j) : ConvexOn ℝ K (cubeRootSimplexHarmonic s) := by
  let f (x : Fin k → ℝ) := ∑ j, -Real.log (cubeRootSimplexLift s x j)
  have hExp (x : Fin k → ℝ) (hx : x ∈ K) : Real.exp (f x) = cubeRootSimplexHarmonic s x := by
    simp only [f, Real.exp_sum, Real.exp_neg, Real.exp_log (hPos x hx _), cubeRootSimplexHarmonic]
  refine ⟨hK, ?_⟩
  intro x hx y hy a b ha hb hab
  have hz : a • x + b • y ∈ K := hK hx hy ha hb hab
  have hLog (j : Fin (k + 1)) : -Real.log (cubeRootSimplexLift s (a • x + b • y) j) ≤
      a * (-Real.log (cubeRootSimplexLift s x j)) + b * (-Real.log (cubeRootSimplexLift s y j)) := by
    have h := strictConcaveOn_log_Ioi.concaveOn.2 (hPos x hx j) (hPos y hy j) ha hb hab
    simp only [cubeRootSimplexLift_combo s x y hab, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    simp only [smul_eq_mul] at h
    linarith only [h]
  have hF : f (a • x + b • y) ≤ a * f x + b * f y := calc
    _ ≤ ∑ j, (a * (-Real.log (cubeRootSimplexLift s x j)) + b * (-Real.log (cubeRootSimplexLift s y j))) :=
      Finset.sum_le_sum (fun j _ => hLog j)
    _ = _ := by simp only [f, Finset.sum_add_distrib, Finset.mul_sum]
  rw [← hExp _ hz, ← hExp _ hx, ← hExp _ hy]
  exact (Real.exp_le_exp.mpr hF).trans (convexOn_exp.2 (Set.mem_univ _) (Set.mem_univ _) ha hb hab)
/-- Projecting the convex hull of the vertices gives the convex hull of their projections. -/
theorem cubeRootSimplexProjection_convexHull {ι : Type*} [Fintype ι] {k : ℕ} (v : ι → Fin (k + 1) → ℝ) :
    cubeRootSimplexProjection '' convexHull ℝ (Set.range v) =
      convexHull ℝ (Set.range (cubeRootSimplexProjection ∘ v)) := by
  have hMap (w : ι → ℝ) : cubeRootSimplexProjection (∑ j, w j • v j) = ∑ j, w j • cubeRootSimplexProjection (v j) := by
    funext i
    simp only [cubeRootSimplexProjection, Finset.sum_apply, Pi.smul_apply]
  ext a
  rw [mem_convexHull_range_iff_weights]
  constructor
  · rintro ⟨θ, hθ, rfl⟩
    obtain ⟨w, hw, hSum, rfl⟩ := (mem_convexHull_range_iff_weights v θ).mp hθ
    exact ⟨w, hw, hSum, (hMap w).symm⟩
  · rintro ⟨w, hw, hSum, ha⟩
    exact ⟨∑ j, w j • v j, (mem_convexHull_range_iff_weights v _).mpr ⟨w, hw, hSum, rfl⟩,
      (hMap w).trans ha⟩
/-- The convex hull of positive unit-sum vertices consists of positive unit-sum tuples. -/
private theorem cubeRootVertexHull_coords {ι : Type*} [Fintype ι] {k : ℕ} (v : ι → Fin (k + 1) → ℝ)
    (hSum : ∀ j, ∑ i, v j i = 1) (hPos : ∀ j i, 0 < v j i) {θ : Fin (k + 1) → ℝ}
    (hθ : θ ∈ convexHull ℝ (Set.range v)) : (∑ i, θ i) = 1 ∧ ∀ i, 0 < θ i := by
  obtain ⟨w, hw, hWeight, rfl⟩ := (mem_convexHull_range_iff_weights v θ).mp hθ
  constructor
  · simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    rw [Finset.sum_comm]
    simpa only [← Finset.mul_sum, hSum, mul_one] using hWeight
  · intro i
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    obtain ⟨j, hj⟩ : ∃ j, 0 < w j := by
      by_contra! h
      have h' := Finset.sum_nonpos (s := (Finset.univ : Finset ι)) (fun j _ => h j)
      linarith only [h', hWeight]
    exact Finset.sum_pos' (fun j _ => mul_nonneg (hw j) (hPos j i).le) ⟨j, Finset.mem_univ _, mul_pos hj (hPos j i)⟩
/-- Lifting any point of the projected hull of positive unit-sum vertices gives strictly positive coordinates. -/
private theorem cubeRootProjectedHull_pos {k : ℕ} (v : Fin (k + 1) → Fin (k + 1) → ℝ)
    (hSum : ∀ j, ∑ i, v j i = 1) (hPos : ∀ j i, 0 < v j i) :
    ∀ a ∈ cubeRootSimplexProjection '' convexHull ℝ (Set.range v), ∀ i, 0 < cubeRootSimplexLift 1 a i := by
  rintro _ ⟨θ, hθ, rfl⟩ i
  have h := cubeRootVertexHull_coords v hSum hPos hθ
  rw [cubeRootSimplexLift_projection h.1]
  exact h.2 i
/-- The reciprocal-coordinate product is continuous on sets where its lifted coordinates are positive. -/
private theorem continuousOn_cubeRootSimplexHarmonic {k : ℕ} (s : ℝ) {K : Set (Fin k → ℝ)}
    (hPos : ∀ a ∈ K, ∀ j, 0 < cubeRootSimplexLift s a j) : ContinuousOn (cubeRootSimplexHarmonic s) K := by
  unfold cubeRootSimplexHarmonic
  refine continuousOn_finsetProd _ (fun j _ => ?_)
  exact ((continuous_apply j).comp (continuous_cubeRootSimplexLift s)).continuousOn.inv₀ (fun a ha => (hPos a ha j).ne')
/-- The simplex harmonic density is measurable. -/
private theorem measurable_cubeRootSimplexHarmonic {k : ℕ} (s : ℝ) : Measurable (cubeRootSimplexHarmonic (k := k) s) :=
  Finset.measurable_fun_prod _ (fun j _ => ((measurable_pi_apply j).comp (continuous_cubeRootSimplexLift s).measurable).inv)
/-- The convex hull of a finite simplex vertex family is compact. -/
private theorem isCompact_cubeRootVertexHull {k : ℕ} (v : Fin (k + 1) → Fin k → ℝ) :
    IsCompact (convexHull ℝ (Set.range v)) := by
  rw [← vertexMap_image_simplex v]
  have hT : Continuous (fun a => Matrix.toLin' (cubeRootVertexMatrix v) a + v (Fin.last k)) :=
    (Matrix.toLin' (cubeRootVertexMatrix v)).continuous_of_finiteDimensional.add continuous_const
  exact (isCompact_cubeRootDeficitSimplex _ _).image hT

/-- On a positive exponent simplex, the harmonic density is bounded by the
absolute projected determinant times the vertex sum divided by the factorial. -/
theorem cubeRootHarmonicIntegral_le_vertices {k : ℕ} (v : Fin (k + 1) → Fin (k + 1) → ℝ)
    (hSum : ∀ j, ∑ i, v j i = 1) (hPos : ∀ j i, 0 < v j i)
    (hDet : (cubeRootVertexMatrix (cubeRootSimplexProjection ∘ v)).det ≠ 0) :
    (∫ a in cubeRootSimplexProjection '' convexHull ℝ (Set.range v), cubeRootSimplexHarmonic 1 a) ≤
      |(cubeRootVertexMatrix (cubeRootSimplexProjection ∘ v)).det| * (∑ j, ∏ i, (v j i)⁻¹) / ((k + 1).factorial : ℝ) := by
  have hPos' := cubeRootProjectedHull_pos v hSum hPos
  rw [cubeRootSimplexProjection_convexHull] at hPos' ⊢
  have hBound := cubeRootSimplex_integral_le_vertices (cubeRootSimplexProjection ∘ v) hDet (cubeRootSimplexHarmonic 1)
    (measurable_cubeRootSimplexHarmonic 1) (continuousOn_cubeRootSimplexHarmonic 1 hPos')
    (convexOn_cubeRootSimplexHarmonic (convex_convexHull ℝ _) hPos')
  have hVertex (j : Fin (k + 1)) : cubeRootSimplexHarmonic 1 ((cubeRootSimplexProjection ∘ v) j) = ∏ i, (v j i)⁻¹ := by
    simp only [cubeRootSimplexHarmonic, Function.comp_apply, cubeRootSimplexLift_projection (hSum j)]
  simpa only [hVertex] using hBound

/-- Replace the first endpoint of an edge by its midpoint. -/
def cubeRootMidpointReplace {k : ℕ} {R : Type*} [Add R] [Div R] [OfNat R 2]
    (v : Fin (k + 1) → Fin (k + 1) → R) (i j : Fin (k + 1)) : Fin (k + 1) → Fin (k + 1) → R :=
  Function.update v i (fun a => (v i a + v j a) / 2)
/-- Replacing a vertex by an edge midpoint preserves positivity and unit coordinate sum. -/
private theorem cubeRootMidpointReplace_valid {k : ℕ} {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]
    (v : Fin (k + 1) → Fin (k + 1) → R) (i j : Fin (k + 1))
    (hSum : ∀ a, ∑ b, v a b = 1) (hPos : ∀ a b, 0 < v a b) :
    (∀ a, ∑ b, cubeRootMidpointReplace v i j a b = 1) ∧ (∀ a b, 0 < cubeRootMidpointReplace v i j a b) := by
  constructor
  · intro a
    by_cases h : a = i
    · subst a
      simp only [cubeRootMidpointReplace, Function.update_self, add_div, Finset.sum_add_distrib, ← Finset.sum_div, hSum]
      norm_num
    · simpa only [cubeRootMidpointReplace, Function.update_of_ne h] using hSum a
  · intro a b
    by_cases h : a = i
    · subst a
      simpa only [cubeRootMidpointReplace, Function.update_self] using div_pos (add_pos (hPos i b) (hPos j b)) (by norm_num : (0 : R) < 2)
    · simpa only [cubeRootMidpointReplace, Function.update_of_ne h] using hPos a b

/-- The two midpoint children cover the parent simplex. -/
theorem cubeRootVertexHull_subset_midpointChildren {k : ℕ} (v : Fin (k + 1) → Fin (k + 1) → ℝ)
    (i j : Fin (k + 1)) : convexHull ℝ (Set.range v) ⊆
      convexHull ℝ (Set.range (cubeRootMidpointReplace v i j)) ∪ convexHull ℝ (Set.range (cubeRootMidpointReplace v j i)) := by
  intro x hx
  by_cases hij : i = j
  · subst j
    left
    have hEq : cubeRootMidpointReplace v i i = v := by
      funext a b
      by_cases ha : a = i
      · subst a
        simp only [cubeRootMidpointReplace, Function.update_self]
        ring
      · simp [cubeRootMidpointReplace, Function.update_of_ne ha]
    rwa [hEq]
  obtain ⟨w, hw, hSum, hEq⟩ := (mem_convexHull_range_iff_weights v x).mp hx
  have hChild (a b : Fin (k + 1)) (hab : a ≠ b) (h : w a ≤ w b) :
      x ∈ convexHull ℝ (Set.range (cubeRootMidpointReplace v a b)) := by
    let A : Fin (k + 1) → ℝ := Pi.single a (w a)
    let B : Fin (k + 1) → ℝ := Pi.single b (w a)
    let W (r : Fin (k + 1)) := w r + A r - B r
    have hWa : W a = 2 * w a := by
      simp only [W, A, B, Pi.single_eq_same, Pi.single_eq_of_ne hab, sub_zero]
      ring
    have hWb : W b = w b - w a := by simp [W, A, B, Pi.single_eq_of_ne (Ne.symm hab)]
    have hW (r : Fin (k + 1)) (ha : r ≠ a) (hb : r ≠ b) : W r = w r := by
      simp [W, A, B, Pi.single_eq_of_ne ha, Pi.single_eq_of_ne hb]
    have hWSum : (∑ r, W r) = 1 := by
      simp only [W, A, B, Finset.sum_sub_distrib, Finset.sum_add_distrib, Fintype.sum_pi_single', hSum, add_sub_cancel_right]
    apply (mem_convexHull_range_iff_weights _ _).mpr
    refine ⟨W, ?_, hWSum, ?_⟩
    · intro r
      by_cases ha : r = a
      · rw [ha, hWa]
        exact mul_nonneg (by norm_num) (hw a)
      by_cases hb : r = b
      · rw [hb, hWb]
        exact sub_nonneg.mpr h
      · rw [hW r ha hb]
        exact hw r
    let A' : Fin (k + 1) → Fin (k + 1) → ℝ := Pi.single a (w a • v b)
    let B' : Fin (k + 1) → Fin (k + 1) → ℝ := Pi.single b (w a • v b)
    have hTerms (r : Fin (k + 1)) : W r • cubeRootMidpointReplace v a b r = w r • v r + A' r - B' r := by
      dsimp only [A', B']
      by_cases ha : r = a
      · subst r
        rw [hWa, Pi.single_eq_same, Pi.single_eq_of_ne hab, sub_zero]
        funext i
        simp only [cubeRootMidpointReplace, Function.update_self, Pi.smul_apply, smul_eq_mul, Pi.add_apply]
        ring
      by_cases hb : r = b
      · subst r
        rw [hWb, Pi.single_eq_same, Pi.single_eq_of_ne (Ne.symm hab), add_zero, cubeRootMidpointReplace,
          Function.update_of_ne (Ne.symm hab), sub_smul]
      · simp [hW r ha hb, cubeRootMidpointReplace, Function.update_of_ne ha,
          Pi.single_eq_of_ne ha, Pi.single_eq_of_ne hb]
    simp only [hTerms, A', B', Finset.sum_sub_distrib, Finset.sum_add_distrib, Fintype.sum_pi_single', add_sub_cancel_right, hEq]
  rcases le_total (w i) (w j) with h | h
  · exact Or.inl (hChild i j hij h)
  · exact Or.inr (hChild j i (Ne.symm hij) h)
/-- Bounds the harmonic integral over a parent hull by the sum over the two hulls obtained by midpoint subdivision. -/
private theorem cubeRootHarmonicIntegral_le_midpointChildren {k : ℕ} (v : Fin (k + 1) → Fin (k + 1) → ℝ)
    (hSum : ∀ j, ∑ i, v j i = 1) (hPos : ∀ j i, 0 < v j i) (i j : Fin (k + 1)) :
    (∫ a in cubeRootSimplexProjection '' convexHull ℝ (Set.range v), cubeRootSimplexHarmonic 1 a) ≤
      (∫ a in cubeRootSimplexProjection '' convexHull ℝ (Set.range (cubeRootMidpointReplace v i j)), cubeRootSimplexHarmonic 1 a) +
      (∫ a in cubeRootSimplexProjection '' convexHull ℝ (Set.range (cubeRootMidpointReplace v j i)), cubeRootSimplexHarmonic 1 a) := by
  let K (v : Fin (k + 1) → Fin (k + 1) → ℝ) := cubeRootSimplexProjection '' convexHull ℝ (Set.range v)
  let f := cubeRootSimplexHarmonic (k := k) 1
  let L := cubeRootMidpointReplace v i j
  let R := cubeRootMidpointReplace v j i
  have hValidL := cubeRootMidpointReplace_valid v i j hSum hPos
  have hValidR := cubeRootMidpointReplace_valid v j i hSum hPos
  have hCover : K v ⊆ K L ∪ K R := by
    rintro _ ⟨a, ha, rfl⟩
    rcases cubeRootVertexHull_subset_midpointChildren v i j ha with h | h
    · exact Or.inl (Set.mem_image_of_mem _ h)
    · exact Or.inr (Set.mem_image_of_mem _ h)
  have hK (w : Fin (k + 1) → Fin (k + 1) → ℝ) : IsCompact (K w) := by
    unfold K
    rw [cubeRootSimplexProjection_convexHull]
    exact isCompact_cubeRootVertexHull _
  have hIntegrable (w : Fin (k + 1) → Fin (k + 1) → ℝ)
      (hSum : ∀ j, ∑ i, w j i = 1) (hPos : ∀ j i, 0 < w j i) : Integrable ((K w).indicator f) :=
    (integrable_indicator_iff (hK w).measurableSet).mpr
      ((continuousOn_cubeRootSimplexHarmonic 1 (cubeRootProjectedHull_pos w hSum hPos)).integrableOn_compact (hK w))
  have hNonneg (w : Fin (k + 1) → Fin (k + 1) → ℝ)
      (hSum : ∀ j, ∑ i, w j i = 1) (hPos : ∀ j i, 0 < w j i) (a : Fin k → ℝ) : 0 ≤ (K w).indicator f a := by
    by_cases ha : a ∈ K w
    · rw [Set.indicator_of_mem ha]
      exact Finset.prod_nonneg (fun j _ => inv_nonneg.mpr (cubeRootProjectedHull_pos w hSum hPos a ha j).le)
    · rw [Set.indicator_of_notMem ha]
  change (∫ a in K v, f a) ≤ (∫ a in K L, f a) + ∫ a in K R, f a
  rw [← integral_indicator (hK v).measurableSet, ← integral_indicator (hK L).measurableSet,
    ← integral_indicator (hK R).measurableSet, ← integral_add (hIntegrable L hValidL.1 hValidL.2) (hIntegrable R hValidR.1 hValidR.2)]
  refine integral_mono (hIntegrable v hSum hPos) ((hIntegrable L hValidL.1 hValidL.2).add (hIntegrable R hValidR.1 hValidR.2)) ?_
  intro a
  change (K v).indicator f a ≤ (K L).indicator f a + (K R).indicator f a
  by_cases ha : a ∈ K v
  · rw [Set.indicator_of_mem ha]
    rcases hCover ha with h | h
    · rw [Set.indicator_of_mem h]
      exact le_add_of_nonneg_right (hNonneg R hValidR.1 hValidR.2 a)
    · rw [Set.indicator_of_mem h]
      exact le_add_of_nonneg_left (hNonneg L hValidL.1 hValidL.2 a)
  · rw [Set.indicator_of_notMem ha]
    exact add_nonneg (hNonneg L hValidL.1 hValidL.2 a) (hNonneg R hValidR.1 hValidR.2 a)

/-- All simplices at a specified depth in a repeated midpoint subdivision.
The two children of position `p` use positions `2*p+1` and `2*p+2`. -/
def cubeRootSimplexSubdivision {k : ℕ} (edge : ℕ → Fin (k + 1) × Fin (k + 1)) :
    ℕ → ℕ → (Fin (k + 1) → Fin (k + 1) → ℚ) → List (Fin (k + 1) → Fin (k + 1) → ℚ)
  | 0, _, v => [v]
  | depth + 1, p, v =>
      let (i, j) := edge p
      cubeRootSimplexSubdivision edge depth (2 * p + 1) (cubeRootMidpointReplace v i j) ++
        cubeRootSimplexSubdivision edge depth (2 * p + 2) (cubeRootMidpointReplace v j i)

/-- The determinant of the vertex displacements in the free coordinates. -/
def cubeRootProjectedVertexDet {k : ℕ} {R : Type*} [CommRing R] (v : Fin (k + 1) → Fin (k + 1) → R) : R :=
  (cubeRootVertexMatrix (fun (j : Fin (k + 1)) (i : Fin k) => v j i.castSucc)).det

/-- The rational value of the vertex average times the volume of one simplex. -/
def cubeRootHarmonicVertexUpper {k : ℕ} (v : Fin (k + 1) → Fin (k + 1) → ℚ) : ℚ :=
  |cubeRootProjectedVertexDet v| * (∑ j, ∏ i, (v j i)⁻¹) / ((k + 1).factorial : ℚ)
/-- Casting rational vertex coordinates to the reals commutes with the projected vertex determinant. -/
private theorem cubeRootProjectedVertexDet_cast {k : ℕ} (v : Fin (k + 1) → Fin (k + 1) → ℚ) :
    (cubeRootProjectedVertexDet (R := ℚ) v : ℝ) = cubeRootProjectedVertexDet (fun j i => (v j i : ℝ)) := by
  unfold cubeRootProjectedVertexDet
  have hM : ((Rat.castHom ℝ).mapMatrix (cubeRootVertexMatrix (fun (j : Fin (k + 1)) (i : Fin k) => v j i.castSucc))) =
      cubeRootVertexMatrix (fun (j : Fin (k + 1)) (i : Fin k) => (v j i.castSucc : ℝ)) := by
    ext i j
    simp [RingHom.mapMatrix, Matrix.map_apply, cubeRootVertexMatrix]
  exact ((Rat.castHom ℝ).map_det _).trans (congrArg Matrix.det hM)
/-- Replacing a vertex by a midpoint commutes with casting rational coordinates to the reals. -/
private theorem cubeRootMidpointReplace_cast {k : ℕ} (v : Fin (k + 1) → Fin (k + 1) → ℚ) (i j : Fin (k + 1)) :
    (fun a b => (cubeRootMidpointReplace (R := ℚ) v i j a b : ℝ)) = cubeRootMidpointReplace (fun a b => (v a b : ℝ)) i j := by
  funext a b
  by_cases h : a = i
  · subst a
    simp [cubeRootMidpointReplace]
  · simp [cubeRootMidpointReplace, Function.update_of_ne h]

/-- Summing the rational vertex averages over a subdivision bounds the original harmonic integral. -/
theorem cubeRootHarmonicIntegral_le_subdivision {k : ℕ}
    (edge : ℕ → Fin (k + 1) × Fin (k + 1)) (depth position : ℕ)
    (v : Fin (k + 1) → Fin (k + 1) → ℚ) (hSum : ∀ j, ∑ i, v j i = 1) (hPos : ∀ j i, 0 < v j i)
    (hDet : ∀ w ∈ cubeRootSimplexSubdivision edge depth position v, cubeRootProjectedVertexDet w ≠ 0) :
    (∫ a in cubeRootSimplexProjection '' convexHull ℝ (Set.range (fun j i => (v j i : ℝ))), cubeRootSimplexHarmonic 1 a) ≤
      (((cubeRootSimplexSubdivision edge depth position v).map cubeRootHarmonicVertexUpper).sum : ℚ) := by
  have hCast (w : Fin (k + 1) → Fin (k + 1) → ℚ)
      (hSum : ∀ j, ∑ i, w j i = 1) (hPos : ∀ j i, 0 < w j i) :
      (∀ j, ∑ i, (w j i : ℝ) = 1) ∧ (∀ j i, 0 < (w j i : ℝ)) :=
    ⟨fun j => by exact_mod_cast hSum j, fun j i => by exact_mod_cast hPos j i⟩
  induction depth generalizing position v with
  | zero =>
    obtain ⟨hSumR, hPosR⟩ := hCast v hSum hPos
    have hDet' : cubeRootProjectedVertexDet (fun j i => (v j i : ℝ)) ≠ 0 := by
      rw [← cubeRootProjectedVertexDet_cast]
      exact_mod_cast hDet v (by simp [cubeRootSimplexSubdivision])
    have h := cubeRootHarmonicIntegral_le_vertices (fun j i => (v j i : ℝ)) hSumR hPosR hDet'
    change _ ≤ |cubeRootProjectedVertexDet (fun j i => (v j i : ℝ))| * _ / _ at h
    simpa only [cubeRootSimplexSubdivision, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero,
      cubeRootHarmonicVertexUpper, Rat.cast_div, Rat.cast_mul, Rat.cast_abs, cubeRootProjectedVertexDet_cast,
      Rat.cast_sum, Rat.cast_prod, Rat.cast_inv, Rat.cast_natCast] using h
  | succ depth ih =>
    obtain ⟨hSumR, hPosR⟩ := hCast v hSum hPos
    let i := (edge position).1
    let j := (edge position).2
    let L := cubeRootMidpointReplace v i j
    let R := cubeRootMidpointReplace v j i
    have hValidL := cubeRootMidpointReplace_valid v i j hSum hPos
    have hValidR := cubeRootMidpointReplace_valid v j i hSum hPos
    have hL := ih (2 * position + 1) L hValidL.1 hValidL.2 (fun w hw => hDet w (by exact List.mem_append_left _ hw))
    have hR := ih (2 * position + 2) R hValidR.1 hValidR.2 (fun w hw => hDet w (by exact List.mem_append_right _ hw))
    have h := cubeRootHarmonicIntegral_le_midpointChildren (fun j i => (v j i : ℝ)) hSumR hPosR i j
    rw [← cubeRootMidpointReplace_cast v i j, ← cubeRootMidpointReplace_cast v j i] at h
    refine h.trans ((add_le_add hL hR).trans_eq ?_)
    change _ = ((((cubeRootSimplexSubdivision edge depth (2 * position + 1) L ++
      cubeRootSimplexSubdivision edge depth (2 * position + 2) R).map
      cubeRootHarmonicVertexUpper).sum : ℚ) : ℝ)
    simp only [List.map_append, List.sum_append, Rat.cast_add]

/-- The same positive simplex bounds the harmonic integral on any contained cell. -/
theorem cubeRootHarmonicIntegral_le_of_hull_subset {k : ℕ} {K : Set (Fin (k+1) → ℝ)}
    (v : Fin (k+1) → Fin (k+1) → ℝ) (hSum : ∀ j, ∑ i, v j i = 1) (hPos : ∀ j i, 0 < v j i)
    (hK : K ⊆ convexHull ℝ (Set.range v)) :
    (∫ a in cubeRootSimplexProjection '' K, cubeRootSimplexHarmonic 1 a) ≤
      ∫ a in cubeRootSimplexProjection '' convexHull ℝ (Set.range v), cubeRootSimplexHarmonic 1 a := by
  have hCompact : IsCompact (cubeRootSimplexProjection '' convexHull ℝ (Set.range v)) := by
    rw [cubeRootSimplexProjection_convexHull]
    exact isCompact_cubeRootVertexHull _
  have hp := cubeRootProjectedHull_pos v hSum hPos
  exact setIntegral_mono_set ((continuousOn_cubeRootSimplexHarmonic 1 hp).integrableOn_compact hCompact)
    ((ae_restrict_iff' hCompact.measurableSet).mpr (Filter.Eventually.of_forall fun a ha =>
      prod_nonneg fun i _ => inv_nonneg.mpr (hp a ha i).le))
    (Filter.Eventually.of_forall fun _ ha => Set.image_mono hK ha)

end LeanGoldbach
