/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCellSimplex

/-! Affine cut certificates for a finite simplex cover of a table cell. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- Rational coefficients of a linear form on the simplex of atom coordinates. -/
abbrev CubeRootCellForm (d : ℕ) := Fin (d+1) → ℚ

/-- Evaluate a rational form at real atom coordinates. -/
def CubeRootCellForm.evaluate {d : ℕ} (f : CubeRootCellForm d) (θ : Fin (d+1) → ℝ) : ℝ :=
  ∑ i, (f i : ℝ) * θ i

open CubeRootCellForm (evaluate)
/-- Sparse rational linear combination of numbered inequality rows. -/
private abbrev LinearCombination := List (ℕ × ℚ)
/-- Reads a linear inequality from its row index, using zero for an absent row. -/
private def formAt {d : ℕ} (rows : List (CubeRootCellForm d)) (j : ℕ) : CubeRootCellForm d :=
  (rows[j]?).getD (fun _ => 0)
/-- Coefficient of the combined form in one coordinate column. -/
private def column {d : ℕ} (rows : List (CubeRootCellForm d)) (weights : LinearCombination) (i : Fin (d+1)) : ℚ :=
  (weights.map fun pair => pair.2 * formAt rows pair.1 i).sum
/-- Checks nonnegative combination weights and the coordinatewise comparison to the target form. -/
private def checkCombination {d : ℕ} (rows : List (CubeRootCellForm d)) (weights : LinearCombination)
    (target : CubeRootCellForm d) : Bool :=
  weights.all (fun pair => decide (0 ≤ pair.2)) &&
    (List.finRange (d+1)).all (fun i => decide (target i ≤ column rows weights i))
/-- The checked nonnegative combination implies the target inequality at the given point. -/
private theorem combination_holds {d : ℕ} (rows : List (CubeRootCellForm d)) (weights : LinearCombination)
    (target : CubeRootCellForm d) (hCheck : checkCombination rows weights target = true)
    {θ : Fin (d+1) → ℝ} (hθ : ∀ i, 0 ≤ θ i) (hRows : ∀ f ∈ rows, evaluate f θ ≤ 0) :
    evaluate target θ ≤ 0 := by
  simp only [checkCombination, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hCheck
  have hAt (j : ℕ) : evaluate (formAt rows j) θ ≤ 0 := by
    cases h : rows[j]? with
    | none => simp [formAt, h, evaluate]
    | some f => simpa only [formAt, h, Option.getD_some] using hRows f (List.mem_of_getElem? h)
  have hSum (terms : LinearCombination) (hW : ∀ v ∈ terms, 0 ≤ v.2) :
      evaluate (column rows terms) θ ≤ 0 := by
    induction terms with
    | nil => simp [column, evaluate]
    | cons a terms ih =>
      have hHead : 0 ≤ (a.2 : ℝ) := by exact_mod_cast hW a List.mem_cons_self
      have hTail := ih fun v hv => hW v (List.mem_cons_of_mem _ hv)
      have hCol : evaluate (column rows (a::terms)) θ =
          (a.2 : ℝ) * evaluate (formAt rows a.1) θ + evaluate (column rows terms) θ := by
        simp only [evaluate, column, List.map_cons, List.sum_cons, Rat.cast_mul, Rat.cast_add,
          add_mul, mul_assoc, sum_add_distrib, ← mul_sum]
      rw [hCol]
      exact add_nonpos (mul_nonpos_of_nonneg_of_nonpos hHead (hAt a.1)) hTail
  have hPoint (i : Fin (d+1)) : (target i : ℝ) ≤ (column rows weights i : ℝ) := by
    exact_mod_cast hCheck.2 i (List.mem_finRange i)
  refine le_trans ?_ (hSum weights hCheck.1)
  exact sum_le_sum (fun i _ => mul_le_mul_of_nonneg_right (hPoint i) (hθ i))

/-- Rational vertices, a proposed barycentric matrix and midpoint subdivision data for quadrature.
The geometry and validity checks test the inverse identities and nondegeneracy. -/
structure CubeRootPolytopeSimplex (d : ℕ) where
  vertices : Fin (d+1) → Fin (d+1) → ℚ
  barycentric : Fin (d+1) → Fin (d+1) → ℚ
  depth : ℕ
  edges : List (Fin (d+1) × Fin (d+1))

namespace CubeRootPolytopeSimplex

variable {d : ℕ}
/-- Normalized positive vertices with barycentric coefficients inverting their coordinate matrix. -/
def geometry (s : CubeRootPolytopeSimplex d) : Prop :=
  (∀ j, ∑ i, s.vertices j i = 1) ∧ (∀ j i, 0 < s.vertices j i) ∧
    ∀ j i, ∑ v, s.barycentric v j * s.vertices v i = if i = j then 1 else 0
/-- Decides the positivity, unit sums and barycentric identities of the rational simplex vertices. -/
instance (s : CubeRootPolytopeSimplex d) : Decidable s.geometry := by
  unfold geometry
  infer_instance
/-- The simplices obtained by following the prescribed binary midpoint subdivisions. -/
private def pieces (s : CubeRootPolytopeSimplex d) : List (Fin (d+1) → Fin (d+1) → ℚ) :=
  cubeRootSimplexSubdivision (fun n => s.edges[n]?.getD (0,0)) s.depth 0 s.vertices
/-- Checks the vertex geometry and nonvanishing projected determinant of each subdivided piece. -/
def valid (s : CubeRootPolytopeSimplex d) : Bool :=
  decide s.geometry && s.pieces.all (fun v => decide (CubeRootCellSimplex.projectedDet v ≠ 0))
/-- A valid polytope simplex has the required normalized geometry. -/
theorem valid_geometry {s : CubeRootPolytopeSimplex d} (h : s.valid = true) : s.geometry :=
  of_decide_eq_true (Bool.and_eq_true_iff.mp h).1
/-- Real convex hull of all the rational vertices of this simplex. -/
def hull (s : CubeRootPolytopeSimplex d) : Set (Fin (d+1) → ℝ) :=
  convexHull ℝ (Set.range fun j i => (s.vertices j i : ℝ))
/-- Nonnegative barycentric coefficients place the point in the vertex hull. -/
private theorem mem_hull_of_nonneg (s : CubeRootPolytopeSimplex d) (h : s.geometry)
    {θ : Fin (d+1) → ℝ} (hWeight : ∀ j, 0 ≤ evaluate (s.barycentric j) θ) (hθ : ∑ i, θ i = 1) :
    θ ∈ s.hull := by
  let V (j i : Fin (d+1)) : ℝ := s.vertices j i
  let w (j : Fin (d+1)) := evaluate (s.barycentric j) θ
  have hMass (j) : ∑ i, V j i = 1 := by dsimp [V]; exact_mod_cast h.1 j
  have hInv (j i : Fin (d+1)) : ∑ v, (s.barycentric v j : ℝ) * V v i = if i = j then 1 else 0 := by
    have e := congrArg (fun z : ℚ => (z : ℝ)) (h.2.2 j i)
    simpa [V, apply_ite] using e
  have hEval (i) : ∑ v, w v * V v i = θ i := by
    simp only [w, evaluate, sum_mul]
    rw [sum_comm]
    simp_rw [mul_right_comm _ (θ _) (V _ _), ← sum_mul, hInv]
    simp
  have hTotal : ∑ v, w v = 1 := calc
    _ = ∑ v, ∑ i, w v * V v i := by simp only [← mul_sum, hMass, mul_one]
    _ = ∑ i, θ i := by rw [sum_comm]; simp only [hEval]
    _ = _ := hθ
  apply (mem_convexHull_range_iff_weights V θ).mpr
  exact ⟨w, hWeight, hTotal, funext fun i => by simpa [Finset.sum_apply, Pi.smul_apply] using hEval i⟩
/-- Every point in the hull has positive coordinates of sum one. -/
theorem hull_positive (s : CubeRootPolytopeSimplex d) (h : s.geometry)
    {θ : Fin (d+1) → ℝ} (hθ : θ ∈ s.hull) : (∑ i, θ i) = 1 ∧ ∀ i, 0 < θ i := by
  let V (j i : Fin (d+1)) : ℝ := s.vertices j i
  obtain ⟨w, hw, hSum, rfl⟩ := (mem_convexHull_range_iff_weights V θ).mp hθ
  constructor
  · have hV (j) : ∑ i, V j i = 1 := by dsimp only [V]; exact_mod_cast h.1 j
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    rw [sum_comm]
    simpa only [← mul_sum, hV, mul_one] using hSum
  · intro i
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    have hPos (j) : 0 < V j i := by dsimp only [V]; exact_mod_cast h.2.1 j i
    obtain ⟨j, hj⟩ : ∃ j, 0 < w j := by
      by_contra! nh
      have hn := sum_nonpos (s := (univ : Finset (Fin (d+1)))) (fun j _ => nh j)
      linarith only [hn, hSum]
    exact sum_pos' (fun j _ => mul_nonneg (hw j) (hPos j).le) ⟨j, mem_univ _, mul_pos hj (hPos j)⟩
/-- Identifies the subdivision determinant with the projected vertex determinant. -/
private theorem projectedDet_eq (v : Fin (d+1) → Fin (d+1) → ℚ) :
    CubeRootCellSimplex.projectedDet v = cubeRootProjectedVertexDet v := by
  let M := cubeRootVertexMatrix (fun j (i : Fin d) => v j i.castSucc)
  change BirdDet.birdDet d (.ofFn fun i : Fin (d*d) => M i.divNat i.modNat) = M.det
  rw [← BirdDet.det_eq_birdDet _ Array.size_ofFn, Matrix.ofArray_ofFn]
/-- Sum of the harmonic vertex upper bounds over all subdivided simplices. -/
def upper (s : CubeRootPolytopeSimplex d) : ℚ :=
  (s.pieces.map (fun v => |CubeRootCellSimplex.projectedDet v| *
    (∑ j, ∏ i, (v j i)⁻¹) / ((d+1).factorial : ℚ))).sum
/-- The computed rational budget bounds the harmonic integral over the projected convex hull. -/
theorem integral_le (s : CubeRootPolytopeSimplex d) (h : s.valid = true) :
    (∫ a in cubeRootSimplexProjection '' s.hull, cubeRootSimplexHarmonic 1 a) ≤ (s.upper : ℝ) := by
  obtain ⟨hSum, hPos, _⟩ := valid_geometry h
  have hDet (v : Fin (d+1) → Fin (d+1) → ℚ) (hv : v ∈ s.pieces) : cubeRootProjectedVertexDet v ≠ 0 := by
    rw [← projectedDet_eq]
    exact of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true_iff.mp h).2 v hv)
  have hQuad := cubeRootHarmonicIntegral_le_subdivision (fun n => s.edges[n]?.getD (0,0))
    s.depth 0 s.vertices hSum hPos hDet
  have hVertex : (fun v : Fin (d+1) → Fin (d+1) → ℚ => |CubeRootCellSimplex.projectedDet v| *
      (∑ j, ∏ i, (v j i)⁻¹) / ((d+1).factorial : ℚ)) = cubeRootHarmonicVertexUpper := by
    funext v
    rw [cubeRootHarmonicVertexUpper, projectedDet_eq]
  simpa only [hull, upper, pieces, hVertex] using hQuad

end CubeRootPolytopeSimplex

/-- A leaf selects a simplex and certifies its barycentric inequalities
from the original cell constraints and the affine cuts on its path. -/
inductive CubeRootPolytopeCutTree (d : ℕ)
  | simplex (index : ℕ) (witnesses : Fin (d+1) → List (ℕ × ℚ))
  | split (cut : CubeRootCellForm d) (left right : CubeRootPolytopeCutTree d)

namespace CubeRootPolytopeCutTree

variable {d : ℕ}
/-- Checks the recursive cell cuts and the certified containing simplex at each leaf. -/
def check (S : List (CubeRootPolytopeSimplex d)) :
    CubeRootPolytopeCutTree d → List (CubeRootCellForm d) → Bool
  | .simplex index ws, rows =>
    match S[index]? with
    | none => false
    | some s => (List.finRange (d+1)).all (fun i => checkCombination rows (ws i) (fun j => -s.barycentric i j))
  | .split f l r, rows => check S l (rows ++ [f]) && check S r (rows ++ [fun i => -f i])
/-- A point satisfying the initial inequalities lies in a listed simplex whenever the cut tree passes. -/
theorem check_cover (S : List (CubeRootPolytopeSimplex d))
    (hS : ∀ s ∈ S, s.valid = true) (t : CubeRootPolytopeCutTree d) (rows : List (CubeRootCellForm d))
    (hCheck : t.check S rows = true) {θ : Fin (d+1) → ℝ} (hθ : ∀ i, 0 ≤ θ i)
    (hSum : ∑ i, θ i = 1) (hRows : ∀ f ∈ rows, evaluate f θ ≤ 0) :
    ∃ s ∈ S, θ ∈ s.hull := by
  have hNeg (f : CubeRootCellForm d) : evaluate (fun i => -f i) θ = -evaluate f θ := by
    simp only [evaluate, Rat.cast_neg, neg_mul, sum_neg_distrib]
  induction t generalizing rows with
  | simplex i ws =>
    cases he : S[i]? with
    | none => simp [check, he] at hCheck
    | some s =>
      have hs := List.mem_of_getElem? he
      refine ⟨s, hs, s.mem_hull_of_nonneg (s.valid_geometry (hS s hs)) (fun v => ?_) hSum⟩
      have h := List.all_eq_true.mp (show (List.finRange (d+1)).all
          (fun i => checkCombination rows (ws i) (fun j => -s.barycentric i j)) = true by
        simpa only [check, he] using hCheck) v (List.mem_finRange v)
      simpa only [hNeg, neg_nonpos] using combination_holds rows (ws v) _ h hθ hRows
  | split f l r ihl ihr =>
    have h := Bool.and_eq_true_iff.mp hCheck
    by_cases hf : evaluate f θ ≤ 0
    · apply ihl (rows ++ [f]) h.1
      intro g hg
      rcases List.mem_append.mp hg with hg | hg
      · exact hRows g hg
      · obtain rfl := List.mem_singleton.mp hg
        exact hf
    · apply ihr (rows ++ [fun i => -f i]) h.2
      intro g hg
      rcases List.mem_append.mp hg with hg | hg
      · exact hRows g hg
      · obtain rfl := List.mem_singleton.mp hg
        exact (hNeg f).symm ▸ neg_nonpos.mpr (le_of_not_ge hf)

end CubeRootPolytopeCutTree
/-- The total simplex budget bounds the harmonic integral over a covered projected set. -/
private theorem cover_integral_le {d : ℕ} (K : Set (Fin (d+1) → ℝ))
    (hK : IsCompact K) (hSum : ∀ θ ∈ K, ∑ i, θ i = 1) (hPos : ∀ θ ∈ K, ∀ i, 0 < θ i)
    (S : List (CubeRootPolytopeSimplex d)) (hS : ∀ s ∈ S, s.valid = true)
    (hCover : ∀ θ ∈ K, ∃ s ∈ S, θ ∈ s.hull) :
    (∫ a in cubeRootSimplexProjection '' K, cubeRootSimplexHarmonic 1 a) ≤ ((S.map (·.upper)).sum : ℚ) := by
  let f := cubeRootSimplexHarmonic (k := d) 1
  let E := cubeRootSimplexProjection '' K
  let H (s : CubeRootPolytopeSimplex d) := cubeRootSimplexProjection '' s.hull
  have hE : IsCompact E := hK.image (continuous_pi fun i : Fin d => continuous_apply i.castSucc)
  have hH (s : CubeRootPolytopeSimplex d) : IsCompact (H s) :=
    ((Set.finite_range _).isCompact_convexHull ℝ).image (continuous_pi fun i : Fin d => continuous_apply i.castSucc)
  have hEpos (a : Fin d → ℝ) (ha : a ∈ E) (i : Fin (d+1)) : 0 < cubeRootSimplexLift 1 a i := by
    obtain ⟨θ, hθ, rfl⟩ := ha
    rw [cubeRootSimplexLift_projection (hSum θ hθ)]
    exact hPos θ hθ i
  have hHpos (s : CubeRootPolytopeSimplex d) (hs : s ∈ S) (a : Fin d → ℝ) (ha : a ∈ H s) (i : Fin (d+1)) :
      0 < cubeRootSimplexLift 1 a i := by
    obtain ⟨θ, hθ, rfl⟩ := ha
    obtain ⟨hSum, hPos⟩ := s.hull_positive (s.valid_geometry (hS s hs)) hθ
    rw [cubeRootSimplexLift_projection hSum]
    exact hPos i
  have hInt (T : Set (Fin d → ℝ)) (hT : IsCompact T)
      (hP : ∀ a ∈ T, ∀ i : Fin (d+1), 0 < cubeRootSimplexLift 1 a i) : Integrable (T.indicator f) := by
    apply (integrable_indicator_iff hT.measurableSet).mpr
    have hCont : ContinuousOn f T := continuousOn_finsetProd _ (fun i _ =>
      ((continuous_apply i).comp (continuous_cubeRootSimplexLift 1)).continuousOn.inv₀
        (fun a ha => (hP a ha i).ne'))
    exact hCont.integrableOn_compact hT
  let g (a : Fin d → ℝ) (i : Fin S.length) := (H (S.get i)).indicator f a
  have hg i : Integrable (fun a => g a i) :=
    hInt (H (S.get i)) (hH (S.get i)) (hHpos (S.get i) (S.get_mem i))
  have hDom (a : Fin d → ℝ) : E.indicator f a ≤ ∑ i, g a i := by
    have hNN (i : Fin S.length) : 0 ≤ g a i :=
      Set.indicator_nonneg (fun a ha => prod_nonneg (fun j _ =>
        inv_nonneg.mpr (hHpos (S.get i) (S.get_mem i) a ha j).le)) a
    by_cases ha : a ∈ E
    · obtain ⟨θ, hθ, rfl⟩ := ha
      obtain ⟨s, hs, h⟩ := hCover θ hθ
      obtain ⟨i, rfl⟩ := List.mem_iff_get.mp hs
      rw [Set.indicator_of_mem (Set.mem_image_of_mem _ hθ)]
      have hi : g (cubeRootSimplexProjection θ) i = f (cubeRootSimplexProjection θ) :=
        Set.indicator_of_mem (Set.mem_image_of_mem _ h) f
      rw [← hi]
      exact single_le_sum (fun i _ => hNN i) (mem_univ i)
    · rw [Set.indicator_of_notMem ha]
      exact sum_nonneg (fun i _ => hNN i)
  calc
    _ = ∫ a, E.indicator f a := (integral_indicator hE.measurableSet).symm
    _ ≤ ∫ a, ∑ i, g a i := integral_mono (hInt E hE hEpos) (integrable_finsetSum _ (fun i _ => hg i)) hDom
    _ = ∑ i : Fin S.length, ∫ a in H (S.get i), f a := by
      rw [integral_finsetSum _ (fun i _ => hg i)]
      exact sum_congr rfl (fun i _ => integral_indicator (hH (S.get i)).measurableSet)
    _ ≤ ∑ i : Fin S.length, ((S.get i).upper : ℝ) :=
      sum_le_sum (fun i _ => (S.get i).integral_le (hS _ (S.get_mem i)))
    _ = _ := by
      rw [← List.sum_ofFn, Rat.cast_list_sum, List.map_map]
      congr 1
      change List.ofFn (fun i : Fin S.length => ((S.get i).upper : ℝ)) =
        S.map (fun s => (s.upper : ℝ))
      exact List.ofFn_getElem_eq_map S (fun s => (s.upper : ℝ))

/-- The original cell is cut into portions of finitely many quadrature simplices. -/
structure CubeRootPolytopeSimplexCertificate (d : ℕ) where
  row : CubeRoot31MarkRow
  constraints : List (CubeRootCellConstraint d)
  simplices : List (CubeRootPolytopeSimplex d)
  tree : CubeRootPolytopeCutTree d

namespace CubeRootPolytopeSimplexCertificate

variable {d : ℕ}
/-- Homogeneous linear constraints encoding the row cell on its sum-one hyperplane. -/
private def forms (C : CubeRootPolytopeSimplexCertificate d) : List (CubeRootCellForm d) :=
  C.constraints.map fun c i => (c.coefficient C.row i : ℚ) - (c.rhsUnits C.row : ℚ)/200
/-- Checks all simplex budgets, the covering tree and the row's direct-cost inequality. -/
def valid (C : CubeRootPolytopeSimplexCertificate d) : Bool :=
  C.simplices.all CubeRootPolytopeSimplex.valid && C.tree.check C.simplices C.forms &&
    decide (|(C.row.coefficient : ℚ)| * (C.simplices.map (·.upper)).sum ≤ (C.row.directUnits : ℚ)/10^12)
/-- The verified certificate bounds the multiplier-weighted harmonic integral by the row's direct units. -/
theorem harmonic_le_units (C : CubeRootPolytopeSimplexCertificate d) (h : C.valid = true)
    (p : CubeRootParameters .saving31Over200) :
    |(C.row.coefficient : ℝ)| * (∫ a in cubeRootSimplexProjection '' C.row.cell d p 0, cubeRootSimplexHarmonic 1 a) ≤
      (C.row.directUnits : ℝ) / 10^12 := by
  simp only [valid, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  have hBounds (θ : Fin (d+1) → ℝ) (hθ : θ ∈ C.row.cell d p 0) := C.row.cell_subset d p 0 hθ
  have hPos (θ : Fin (d+1) → ℝ) (hθ : θ ∈ C.row.cell d p 0) (i : Fin (d+1)) : 0 < θ i :=
    (by linarith only [p.width_bounds.1] : 0 < p.width).trans_le ((hBounds θ hθ).1 i).1
  have hCover (θ : Fin (d+1) → ℝ) (hθ : θ ∈ C.row.cell d p 0) : ∃ s ∈ C.simplices, θ ∈ s.hull := by
    apply C.tree.check_cover C.simplices h.1.1 C.forms h.1.2 (fun i => (hPos θ hθ i).le) (hBounds θ hθ).2.2.1
    rintro f hf
    obtain ⟨c, _, rfl⟩ := List.mem_map.mp hf
    simp only [evaluate, Rat.cast_sub, Rat.cast_intCast, Rat.cast_div, Rat.cast_ofNat,
      sub_mul, sum_sub_distrib, ← mul_sum, (hBounds θ hθ).2.2.1, mul_one]
    exact sub_nonpos.mpr (c.holds C.row p hθ)
  have hBound := cover_integral_le (C.row.cell d p 0) (C.row.cell_compact d p 0) (fun θ hθ => (hBounds θ hθ).2.2.1)
    hPos C.simplices h.1.1 hCover
  have hArithmetic := (Rat.cast_le (K := ℝ)).mpr h.2
  push_cast at hArithmetic
  exact (mul_le_mul_of_nonneg_left hBound (abs_nonneg _)).trans (by simpa only [Rat.cast_list_sum] using hArithmetic)

end CubeRootPolytopeSimplexCertificate
end LeanGoldbach
