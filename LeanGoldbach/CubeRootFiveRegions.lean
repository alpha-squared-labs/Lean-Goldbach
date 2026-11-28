/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkedCoverage
import LeanGoldbach.CubeRootDirectDensity

/-! Exact ordered five-atom regions and the projected marks used in (DLV-E58). -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

/-- Each region is a four-dimensional simplex in the hyperplane of coordinate sum one.
The rows follow the order of `sectors(5, 31/100, 69/200)` in the rational certificate. -/
def cubeRootFiveVertex : Fin 6 → Fin 5 → Fin 5 → ℚ :=
  ![![![7 / 200, 7 / 50, 11 / 40, 11 / 40, 11 / 40],
     ![7 / 200, 83 / 400, 83 / 400, 11 / 40, 11 / 40],
     ![7 / 200, 23 / 100, 23 / 100, 23 / 100, 11 / 40],
     ![7 / 200, 193 / 800, 193 / 800, 193 / 800, 193 / 800],
     ![2 / 25, 23 / 100, 23 / 100, 23 / 100, 23 / 100]],
    ![![7 / 200, 21 / 200, 11 / 40, 11 / 40, 31 / 100],
     ![7 / 200, 19 / 100, 19 / 100, 11 / 40, 31 / 100],
     ![7 / 200, 131 / 600, 131 / 600, 131 / 600, 31 / 100],
     ![11 / 120, 131 / 600, 131 / 600, 131 / 600, 19 / 75],
     ![3 / 25, 19 / 100, 19 / 100, 19 / 100, 31 / 100]],
    ![![7 / 100, 7 / 100, 6 / 25, 31 / 100, 31 / 100],
     ![7 / 100, 31 / 200, 31 / 200, 31 / 100, 31 / 100],
     ![19 / 150, 19 / 150, 19 / 150, 31 / 100, 31 / 100],
     ![31 / 200, 31 / 200, 31 / 200, 9 / 40, 31 / 100],
     ![31 / 200, 31 / 200, 31 / 200, 107 / 400, 107 / 400]],
    ![![7 / 200, 7 / 100, 11 / 40, 31 / 100, 31 / 100],
     ![7 / 200, 69 / 400, 69 / 400, 31 / 100, 31 / 100],
     ![31 / 300, 31 / 150, 31 / 150, 29 / 120, 29 / 120],
     ![11 / 80, 69 / 400, 69 / 400, 83 / 400, 31 / 100],
     ![11 / 80, 69 / 400, 69 / 400, 207 / 800, 207 / 800]],
    ![![7 / 200, 7 / 200, 31 / 100, 31 / 100, 31 / 100],
     ![23 / 200, 39 / 200, 23 / 100, 23 / 100, 23 / 100],
     ![31 / 200, 31 / 200, 19 / 100, 19 / 100, 31 / 100],
     ![31 / 200, 31 / 200, 19 / 100, 1 / 4, 1 / 4],
     ![31 / 200, 31 / 200, 23 / 100, 23 / 100, 23 / 100]],
    ![![19 / 150, 131 / 600, 131 / 600, 131 / 600, 131 / 600],
     ![69 / 400, 69 / 400, 69 / 400, 69 / 400, 31 / 100],
     ![69 / 400, 69 / 400, 69 / 400, 193 / 800, 193 / 800],
     ![69 / 400, 69 / 400, 131 / 600, 131 / 600, 131 / 600],
     ![1 / 5, 1 / 5, 1 / 5, 1 / 5, 1 / 5]]]

/-- The dual basis gives the barycentric coordinates of a normalized tuple. -/
private def cubeRootFiveDual : Fin 6 → Fin 5 → Fin 5 → ℚ :=
  ![![![0, -200 / 27, 200 / 27, 0, 0],
     ![0, 0, -400 / 27, 400 / 27, 0],
     ![0, 0, 0, -200 / 9, 200 / 9],
     ![-184 / 9, 248 / 27, 248 / 27, 248 / 27, -184 / 9],
     ![193 / 9, -7 / 9, -7 / 9, -7 / 9, -7 / 9]],
    ![![0, -100 / 17, 100 / 17, 0, 0],
     ![0, 0, -200 / 17, 200 / 17, 0],
     ![-207 / 17, 93 / 17, 93 / 17, -207 / 17, 93 / 17],
     ![93 / 17, 93 / 17, 93 / 17, 93 / 17, -207 / 17],
     ![131 / 17, -69 / 17, -69 / 17, -69 / 17, 131 / 17]],
    ![![0, -100 / 17, 100 / 17, 0, 0],
     ![-200 / 17, 200 / 17, 0, 0, 0],
     ![93 / 17, -207 / 17, -207 / 17, 93 / 17, 93 / 17],
     ![0, 0, 0, -200 / 17, 200 / 17],
     ![124 / 17, 124 / 17, 124 / 17, 124 / 17, -276 / 17]],
    ![![0, -200 / 41, 200 / 41, 0, 0],
     ![-276 / 41, 124 / 41, -276 / 41, 124 / 41, 124 / 41],
     ![-207 / 41, 393 / 41, 393 / 41, -207 / 41, -207 / 41],
     ![0, 0, 0, -400 / 41, 400 / 41],
     ![524 / 41, -276 / 41, -276 / 41, 524 / 41, -276 / 41]],
    ![![-23 / 8, -23 / 8, 31 / 24, 31 / 24, 31 / 24],
     ![-25 / 2, 25 / 2, 0, 0, 0],
     ![0, 0, 0, -25 / 3, 25 / 3],
     ![0, 0, -50 / 3, 50 / 3, 0],
     ![131 / 8, -69 / 8, 131 / 8, -69 / 8, -69 / 8]],
    ![![-120 / 11, 120 / 11, 0, 0, 0],
     ![0, 0, 0, -80 / 11, 80 / 11],
     ![0, 0, -160 / 11, 160 / 11, 0],
     ![0, -240 / 11, 240 / 11, 0, 0],
     ![131 / 11, 131 / 11, -69 / 11, -69 / 11, -69 / 11]]]
/-- Short subsets prescribed by one of the six five-coordinate patterns. -/
def cubeRootFiveShort (r : Fin 6) : Finset (Finset (Fin 5)) :=
  (univ : Finset (Fin 5)).image singleton ∪
    ![{{0, 1}, {0, 2}, {0, 3}, {0, 4}}, {{0, 1}, {0, 2}, {0, 3}}, {{0, 1}, {0, 2}, {1, 2}},
      {{0, 1}, {0, 2}}, {{0, 1}}, ∅] r

/-- The first region has zero multiplier. Each other row records the actual
minimizer returned by `region_estimate` on that region. -/
def cubeRootFiveMark : Fin 6 → Finset (Fin 5) :=
  ![∅, {1, 2, 3}, {1, 2, 4}, {1, 2, 4}, {0, 2, 3}, {0, 1, 2}]
/-- Convex hull of the five rational vertices stored for a five-coordinate pattern. -/
def cubeRootFiveRegionHull (r : Fin 6) : Set (Fin 5 → ℝ) :=
  convexHull ℝ (Set.range fun v i => (cubeRootFiveVertex r v i : ℝ))
/-- Select the five-coordinate row from its short-pair incidences. -/
private def cubeRootFiveRow (short : Finset (Finset (Fin 5))) : Fin 6 :=
  if {0, 4} ∈ short then 0 else if {0, 3} ∈ short then 1 else if {1, 2} ∈ short then 2
  else if {0, 2} ∈ short then 3 else if {0, 1} ∈ short then 4 else 5
/-- The stored vertices satisfy normalization, coordinate order, and the short or long bound on every nonempty subset. -/
private theorem cubeRootFiveVertex_checks :
    (∀ r v, ∑ i, cubeRootFiveVertex r v i = 1) ∧
    (∀ r j i, ∑ v, cubeRootFiveDual r v j * cubeRootFiveVertex r v i = if i = j then 1 else 0) ∧
    (∀ r v, Monotone (cubeRootFiveVertex r v)) ∧
    (∀ r v i, cubeRootFiveVertex r v i ∈ Set.Icc (7/200) (31/100)) ∧
    (∀ r v (S : Finset (Fin 5)), S.Nonempty →
      if S ∈ cubeRootFiveShort r then ∑ i ∈ S, cubeRootFiveVertex r v i ≤ 31/100
      else 69/200 ≤ ∑ i ∈ S, cubeRootFiveVertex r v i) := by
  decide +kernel

/-- Compute a partition multiplier by enumerating subsets of the admitted blocks. -/
theorem cubeRootPatternMultiplier_eq_subpatterns {k : ℕ} (short : Finset (Finset (Fin k))) :
    cubeRootPatternMultiplier short =
      ∑ parts ∈ short.powerset.filter (fun ps => ps.sup id = univ ∧ ∅ ∉ ps ∧ ps.SupIndep id),
        (-1 : ℤ) ^ (parts.card - 1) * ((parts.card - 1).factorial : ℤ) := by
  classical
  let term (ps : Finset (Finset (Fin k))) :=
    (-1 : ℤ) ^ (ps.card - 1) * ((ps.card - 1).factorial : ℤ)
  let all := (univ : Finset (Finpartition (univ : Finset (Fin k)))).filter (fun P => P.parts ⊆ short)
  have hProd (P : Finpartition (univ : Finset (Fin k))) :
      (∏ S ∈ P.parts, (if S ∈ short then 1 else 0 : ℤ)) = if P.parts ⊆ short then 1 else 0 := by
    by_cases h : P.parts ⊆ short
    · rw [ite_eq_left h]
      exact prod_eq_one fun S hS => ite_eq_left (h hS)
    · obtain ⟨S, hS, hs⟩ := not_subset.mp h
      rw [ite_eq_right h]
      exact prod_eq_zero hS (ite_eq_right hs)
  unfold cubeRootPatternMultiplier
  simp_rw [hProd, mul_ite, mul_one, mul_zero, ← sum_filter]
  change (∑ P ∈ all, term P.parts) = _
  apply sum_bij (fun P _ => P.parts)
  · intro P hP
    exact mem_filter.mpr ⟨mem_powerset.mpr (mem_filter.mp hP).2, P.sup_parts, P.bot_notMem, P.supIndep⟩
  · intro P _ Q _ h
    cases P
    cases Q
    congr
  · intro ps h
    obtain ⟨hs, hSup, hEmpty, hIndep⟩ := mem_filter.mp h
    exact ⟨⟨ps, hIndep, hSup, hEmpty⟩, mem_filter.mpr ⟨mem_univ _, mem_powerset.mp hs⟩, rfl⟩
  · intro P _
    rfl
/-- The barycentric coordinates computed for a point satisfying the selected row inequalities are nonnegative. -/
private theorem cubeRootFiveBarycentric_nonneg (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 5))} {θ : Fin 5 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    (v : Fin 5) : 0 ≤ ∑ j, (cubeRootFiveDual (cubeRootFiveRow short) v j : ℝ) * θ j := by
  have hPair (i j : Fin 5) (hij : i ≠ j) :
      if {i, j} ∈ short then θ i + θ j ≤ 31 / 100 else 69 / 200 ≤ θ i + θ j := by
    have h := hθ.2.2.2 {i,j} (mem_cubeRootNonemptyBlocks.mpr (insert_nonempty _ _))
    split_ifs at * <;> norm_num [roughBlockScale, hij, CubeRootParameters.lower, CubeRootParameters.upper,
      CubeRootCase.endpoint] at h ⊢ <;> linarith
  have h04 := hPair 0 4 (by decide)
  have h03 := hPair 0 3 (by decide)
  have h12 := hPair 1 2 (by decide)
  have h02 := hPair 0 2 (by decide)
  have h01 := hPair 0 1 (by decide)
  have hMin : 7 / 200 ≤ θ 0 := by
    convert (hθ.1 0).1 using 1
    norm_num [CubeRootParameters.width,
      CubeRootParameters.upper, CubeRootParameters.lower, CubeRootCase.endpoint]
  have hMax : θ 4 ≤ 31 / 100 := by
    convert (hθ.1 4).2 using 1
    norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  have hSum := hθ.2.2.1
  simp [Fin.sum_univ_succ] at hSum
  have hA := hθ.2.1 (show (0 : Fin 5) ≤ 1 by decide)
  have hB := hθ.2.1 (show (1 : Fin 5) ≤ 2 by decide)
  have hC := hθ.2.1 (show (2 : Fin 5) ≤ 3 by decide)
  have hD := hθ.2.1 (show (3 : Fin 5) ≤ 4 by decide)
  unfold cubeRootFiveRow
  split_ifs with h₁ h₂ h₃ h₄ h₅ <;>
    simp_all only [ite_true, ite_false] <;>
    fin_cases v <;> norm_num [cubeRootFiveDual, Fin.sum_univ_succ, Matrix.cons_val_succ] <;> linarith
/-- A point of the closed five-atom region belongs to the hull selected from its short subsets. -/
private theorem cubeRootFive_mem_hull (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 5))} {θ : Fin 5 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) :
    θ ∈ cubeRootFiveRegionHull (cubeRootFiveRow short) := by
  let r := cubeRootFiveRow short
  let V (v i : Fin 5) : ℝ := cubeRootFiveVertex r v i
  let w (v : Fin 5) := ∑ j, (cubeRootFiveDual r v j : ℝ) * θ j
  have hInverse (i j : Fin 5) : ∑ v, (cubeRootFiveDual r v j : ℝ) * V v i = if i = j then 1 else 0 := by
    dsimp only [V]
    have hh := congrArg (fun q : ℚ => (q : ℝ)) (cubeRootFiveVertex_checks.2.1 r j i)
    simpa [Rat.cast_sum, apply_ite] using hh
  have hMass (v : Fin 5) : ∑ i, V v i = 1 := by
    dsimp only [V]
    exact_mod_cast cubeRootFiveVertex_checks.1 r v
  have hEval (i : Fin 5) : ∑ v, w v * V v i = θ i := by
    simp only [w, sum_mul]
    rw [sum_comm]
    simp_rw [mul_right_comm _ (θ _) (V _ _), ← sum_mul, hInverse]
    simp
  have hWeights : ∑ v, w v = 1 := by
    calc
      ∑ v, w v = ∑ v, ∑ i, w v * V v i := by simp only [← mul_sum, hMass, mul_one]
      _ = ∑ i, θ i := by rw [sum_comm]; simp only [hEval]
      _ = 1 := hθ.2.2.1
  have hExpansion : (∑ v, w v • V v) = θ := by
    ext i
    simpa [Finset.sum_apply, Pi.smul_apply] using hEval i
  rw [← hExpansion]
  exact (convex_convexHull ℝ _).sum_mem
    (fun v _ => cubeRootFiveBarycentric_nonneg p hθ v) hWeights
    (fun v _ => subset_convexHull ℝ _ ⟨v, rfl⟩)
/-- Each closed short-subset region is convex. -/
theorem convex_cubeRootClosedRegion {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    (short : Finset (Finset (Fin k))) : Convex ℝ (cubeRootClosedRegion p short) := by
  intro θ hθ φ hφ a b ha hb hab
  have hSum (S : Finset (Fin k)) :
      roughBlockScale (a • θ + b • φ) S = a * roughBlockScale θ S + b * roughBlockScale φ S := by
    simp [roughBlockScale, sum_add_distrib, mul_sum]
  have hLo {l u v : ℝ} (hu : l ≤ u) (hv : l ≤ v) : l ≤ a*u + b*v := by
    simpa [← add_mul, hab] using add_le_add (mul_le_mul_of_nonneg_left hu ha) (mul_le_mul_of_nonneg_left hv hb)
  have hHi {l u v : ℝ} (hu : u ≤ l) (hv : v ≤ l) : a*u + b*v ≤ l := by
    simpa [← add_mul, hab] using add_le_add (mul_le_mul_of_nonneg_left hu ha) (mul_le_mul_of_nonneg_left hv hb)
  refine ⟨fun i => ⟨hLo (hθ.1 i).1 (hφ.1 i).1, hHi (hθ.1 i).2 (hφ.1 i).2⟩,
    fun i j hij => add_le_add (mul_le_mul_of_nonneg_left (hθ.2.1 hij) ha)
      (mul_le_mul_of_nonneg_left (hφ.2.1 hij) hb), ?_, ?_⟩
  · simpa only [roughBlockScale, hθ.2.2.1, hφ.2.2.1, mul_one, hab] using hSum univ
  · intro S hS
    rw [hSum]
    have h₁ := hθ.2.2.2 S hS
    have h₂ := hφ.2.2.2 S hS
    split_ifs at * with h
    · exact hHi h₁ h₂
    · exact hLo h₁ h₂
/-- The vertex hull for a five-atom row lies in the closed region with its prescribed short subsets. -/
private theorem cubeRootFiveHull_subset (p : CubeRootParameters .saving31Over200) (r : Fin 6) :
    cubeRootFiveRegionHull r ⊆ cubeRootClosedRegion p (cubeRootFiveShort r) := by
  apply convexHull_min _ (convex_cubeRootClosedRegion p _)
  rintro _ ⟨v, rfl⟩
  obtain ⟨hSum, _, hOrder, hCoords, hSides⟩ := cubeRootFiveVertex_checks
  have hWidth : p.width = 7/200 := by
    norm_num [CubeRootParameters.width, CubeRootParameters.upper, CubeRootParameters.lower, CubeRootCase.endpoint]
  have hLower : p.lower = 31/100 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  have hUpper : p.upper = 69/200 := by norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
  refine ⟨fun i => ?_, fun i j hij => ?_, ?_, ?_⟩
  · rw [hWidth, hLower]
    exact ⟨by simpa using (Rat.cast_le (K := ℝ)).mpr (hCoords r v i).1,
      by simpa using (Rat.cast_le (K := ℝ)).mpr (hCoords r v i).2⟩
  · exact Rat.cast_le.mpr (hOrder r v hij)
  · simpa using congrArg (fun q : ℚ => (q : ℝ)) (hSum r v)
  · intro S hS
    have h := hSides r v S (mem_cubeRootNonemptyBlocks.mp hS)
    simp only [roughBlockScale, hLower, hUpper]
    split_ifs at * <;> simpa using (Rat.cast_le (K := ℝ)).mpr h
/-- Each of the six five-atom short-subset families is an admissible block pattern. -/
theorem cubeRootFiveShort_valid (r : Fin 6) : cubeRootFiveShort r ∈ cubeRootBlockPatterns 5 := by
  apply mem_powerset.mpr
  have hEmpty : ∀ i : Fin 6, ∅ ∉ cubeRootFiveShort i := by decide +kernel
  exact fun S hS => mem_cubeRootNonemptyBlocks.mpr (nonempty_iff_ne_empty.mpr (fun he => hEmpty r (he ▸ hS)))

/-- Every nonempty ordered five-factor region has the short pattern and vertex hull of a listed row. -/
theorem cubeRootFiveRegions_exhaustive (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 5))} (hShort : short ∈ cubeRootBlockPatterns 5)
    (hActive : (cubeRootClosedRegion p short).Nonempty) :
    ∃ r : Fin 6, short = cubeRootFiveShort r ∧ cubeRootClosedRegion p short = cubeRootFiveRegionHull r := by
  let r := cubeRootFiveRow short
  obtain ⟨θ, hθ⟩ := hActive
  have h₁ := cubeRootFiveHull_subset p r (cubeRootFive_mem_hull p hθ)
  have hGap : p.lower < p.upper := by
    norm_num [CubeRootParameters.upper, CubeRootParameters.lower, CubeRootCase.endpoint]
  have hEmpty : ∀ r : Fin 6, ∅ ∉ cubeRootFiveShort r := by decide +kernel
  have heq : short = cubeRootFiveShort r := by
    ext S
    by_cases hS : S.Nonempty
    · have ha := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
      have hb := h₁.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
      split_ifs at ha hb <;> simp_all <;> linarith
    · rw [Finset.not_nonempty_iff_eq_empty.mp hS]
      exact iff_of_false (fun h => (mem_erase.mp ((mem_powerset.mp hShort) h)).1 rfl) (hEmpty r)
  exact ⟨r, heq, Set.Subset.antisymm (fun _ h => cubeRootFive_mem_hull p h) (heq ▸ cubeRootFiveHull_subset p r)⟩
/-- Signed partition-log multiplicity of each of the six five-atom rows. -/
def cubeRootFiveCoefficient : Fin 6 → ℤ := ![0, 6, 6, 12, 18, 24]

/-- The exact signed multipliers, including the vanishing four-pair configuration. -/
theorem cubeRootFivePatternMultiplier (r : Fin 6) :
    cubeRootPatternMultiplier (cubeRootFiveShort r) = cubeRootFiveCoefficient r := by
  rw [cubeRootPatternMultiplier_eq_subpatterns]
  revert r
  decide +kernel
/-- The mark in each nonzero row is nonempty and proper, and its complement is long. -/
private theorem cubeRootFive_mark_checks : ∀ r : Fin 6, r ≠ 0 →
    (cubeRootFiveMark r).Nonempty ∧ cubeRootFiveMark r ≠ univ ∧
    (univ \ cubeRootFiveMark r) ∉ cubeRootFiveShort r := by decide +kernel

/-- The selected marks in each nonzero five-atom row leave a long cofactor on the closed simplex,
including faces on which coordinates coincide. -/
theorem cubeRootFive_mark_long (p : CubeRootParameters .saving31Over200) {r : Fin 6} (hr : r ≠ 0)
    {θ : Fin 5 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p (cubeRootFiveShort r)) :
    p.upper ≤ roughBlockScale θ (univ \ cubeRootFiveMark r) := by
  obtain ⟨_, hProper, hLong⟩ := cubeRootFive_mark_checks r hr
  have hRest : (univ \ cubeRootFiveMark r).Nonempty := by
    by_contra! h
    exact hProper ((sdiff_eq_empty_iff_subset.mp h).antisymm (subset_univ _)).symm
  simpa only [ite_eq_right hLong] using hθ.2.2.2 _ (mem_cubeRootNonemptyBlocks.mpr hRest)
/-- Identify the closed region for each five-atom pattern exactly with its rational vertex hull. -/
theorem cubeRootFiveRegion_eq_hull (p : CubeRootParameters .saving31Over200) (r : Fin 6) :
    cubeRootClosedRegion p (cubeRootFiveShort r) = cubeRootFiveRegionHull r := by
  have hRow : ∀ s, cubeRootFiveRow (cubeRootFiveShort s) = s := by decide +kernel
  exact Set.Subset.antisymm (fun _ h => hRow r ▸ cubeRootFive_mem_hull p h) (cubeRootFiveHull_subset p r)

/-- Choose a smooth plateau in the given open neighborhood of the marked projection. At sufficiently large scales,
the resulting marked coefficient bounds the direct five-atom coefficient above at central squarefree frequencies. -/
theorem eventually_cubeRootFiveMarkedRegion_covers (p : CubeRootParameters .saving31Over200)
    {r : Fin 6} (hr : r ≠ 0) (U : Set (Fin (cubeRootFiveMark r).card → ℝ)) (hU : IsOpen U)
    (hInside : cubeRootMarkProjection (cubeRootFiveMark r) '' cubeRootFiveRegionHull r ⊆ U) :
    ∃ plateau : (Fin (cubeRootFiveMark r).card → ℝ) → ℝ, ContDiff ℝ ∞ plateau ∧
      (∀ a, plateau a ∈ Set.Icc 0 1) ∧
      (∀ a, plateau a ≠ 0 → a ∈ U ∧ (∑ i, a i) < 1 - p.lower) ∧
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
        (n : ℝ) ≤ 2 * x.X → Squarefree n → ∀ part : RoughLogPart,
        cubeRootWindowCoefficient x p part (cubeRootOrderedRegionWindow p (cubeRootFiveShort r)) n ≤
          cubeRootMarkedCoefficient x p p.compensationRoughExponent
            (cubeRootProjectedMarkWeight (fun a => part.multiplier (cubeRootPatternMultiplier (cubeRootFiveShort r) : ℝ) *
              plateau a)) n := by
  obtain ⟨hI, hProper, _⟩ := cubeRootFive_mark_checks r hr
  exact eventually_cubeRootOrderedRegionCompensation_covers p (cubeRootFiveShort_valid r) _ hI hProper
    (fun _ hθ => cubeRootFive_mark_long p hr hθ) U hU
    (fun θ hθ => hInside ⟨θ, cubeRootFiveRegion_eq_hull p r ▸ hθ, rfl⟩)

/-- The actual continuous five-factor signal of either sign is bounded on the
central range by the harmonic integral over its certified four-dimensional simplex. -/
theorem cubeRootFive_actual_direct_le_hullIntegral (x : Scale) (p : CubeRootParameters .saving31Over200)
    (r : Fin 6) (part : RoughLogPart) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootContinuousTupleDensity x (k := 4) (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p part (cubeRootOrderedRegionWindow p (cubeRootFiveShort r)) (fun _ => 1)) u ≤
      (x.damping u * roughProductWindow x u) * (part.multiplier (cubeRootFiveCoefficient r : ℝ) *
        ∫ a in cubeRootSimplexProjection '' cubeRootFiveRegionHull r, cubeRootSimplexHarmonic 1 a) := by
  let short := cubeRootFiveShort r
  refine cubeRootWindowTupleDensity_le_of_simplexCover x p part (cubeRootOrderedRegionWindow p short)
    (contDiff_cubeRootOrderedRegionWindow p short _ _) (cubeRootOrderedRegionWindow_nonneg p short _ _)
    hu hScale ((cubeRootFiveRegion_eq_hull p r) ▸ isCompact_cubeRootClosedRegion p short)
    (fun θ hθ => (cubeRootFiveHull_subset p r hθ).2.2.1) ?_ (part.multiplier_nonneg _) ?_
  · intro θ hθ i
    exact lt_of_lt_of_le (by linarith only [p.width_bounds.1]) ((cubeRootFiveHull_subset p r hθ).1 i).1
  · intro θ hCoords hSum absolute hSurvive hClose hWin
    have hs : 0 < Real.log u / Real.log x.X :=
      div_pos (Real.log_pos hu) (Real.log_pos (by linarith only [x.two_le]))
    rw [cubeRootOrderedRegionWindow_same] at hWin ⊢
    obtain ⟨ρ, hRegion, hMult⟩ := cubeRootOrderedPatternWindow_region p (by decide : 5 ≤ groupedMaxAtoms)
      hs (show absolute = (Real.log u / Real.log x.X) • θ from rfl) hSurvive hClose
      (fun i => Set.Ioo_subset_Icc_self (hCoords i)) hSum hWin
    refine ⟨ρ, cubeRootFiveRegion_eq_hull p r ▸ hRegion, ?_⟩
    rw [hMult, cubeRootFivePatternMultiplier]
    exact mul_le_of_le_one_right (part.multiplier_nonneg _) (cubeRootOrderedPatternWindow_le_one p (cubeRootFiveShort_valid r) _)

end LeanGoldbach
