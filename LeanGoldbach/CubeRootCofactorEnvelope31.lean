/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCofactorBucket31
import LeanGoldbach.CubeRootDensityBudget
import LeanGoldbach.CubeRootCofactorStrip

/-! The two excluded atom intervals and the eight-cell cofactor buckets in (DLV-E58). -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach
/-- Remove an interval of grid indices from a finite union of bands, keeping the nonempty remainders. -/
private def removeBand (bands : Finset (ℕ × ℕ)) (l r : ℕ) : Finset (ℕ × ℕ) :=
  if l < r then bands.biUnion fun b =>
    ({(b.1, min b.2 l), (max b.1 r, b.2)} : Finset (ℕ × ℕ)).filter (fun e => e.1 < e.2)
  else bands
/-- Removing a band preserves the common lower bound for band indices. -/
private theorem removeBand_lower {bands : Finset (ℕ × ℕ)} {m : ℕ} (h : ∀ b ∈ bands, m ≤ b.1)
    (l r : ℕ) : ∀ b ∈ removeBand bands l r, m ≤ b.1 := by
  intro e he
  unfold removeBand at he
  split_ifs at he
  · obtain ⟨b, hb, he⟩ := mem_biUnion.mp he
    rcases mem_insert.mp (mem_filter.mp he).1 with he | he
    · exact he ▸ h b hb
    · obtain rfl := mem_singleton.mp he
      exact (h b hb).trans (le_max_left _ _)
  · exact h _ he
/-- A point in the original grid bands outside the removed interval remains in the clipped bands. -/
private theorem mem_removeBand {step a : ℝ} (hs : 0 < step) {bands : Finset (ℕ × ℕ)} {l r : ℕ}
    (h : a ∈ cubeRootCofactorGridBands step bands) (hExc : a ∉ Set.Ico (step*l) (step*r)) :
    a ∈ cubeRootCofactorGridBands step (removeBand bands l r) := by
  unfold removeBand
  split_ifs with hlr
  · obtain ⟨b, hb, ha⟩ : ∃ b ∈ bands, a ∈ Set.Ico (step*b.1) (step*b.2) := by
      simpa only [cubeRootCofactorGridBands, Set.mem_iUnion, exists_prop] using h
    change step*b.1 ≤ a ∧ a < step*b.2 at ha
    simp only [cubeRootCofactorGridBands, Set.mem_iUnion]
    by_cases hal : a < step*l
    · have hEnd : a < step*(min b.2 l : ℕ) := by rw [Nat.cast_min, mul_min_of_nonneg _ _ hs.le]; exact lt_min ha.2 hal
      have hWidth := lt_of_le_of_lt ha.1 hEnd
      have hw : b.1 < min b.2 l := by exact_mod_cast (lt_of_mul_lt_mul_left hWidth hs.le)
      exact ⟨(b.1, min b.2 l), mem_biUnion.mpr ⟨b, hb, mem_filter.mpr ⟨mem_insert_self _ _, hw⟩⟩, ha.1, hEnd⟩
    · have har : step*r ≤ a := le_of_not_gt (fun hr => hExc ⟨le_of_not_gt hal, hr⟩)
      have hStart : step*(max b.1 r : ℕ) ≤ a := by rw [Nat.cast_max, mul_max_of_nonneg _ _ hs.le]; exact max_le ha.1 har
      have hWidth := lt_of_le_of_lt hStart ha.2
      have hw : max b.1 r < b.2 := by exact_mod_cast (lt_of_mul_lt_mul_left hWidth hs.le)
      exact ⟨(max b.1 r, b.2), mem_biUnion.mpr ⟨b, hb, mem_filter.mpr ⟨by simp, hw⟩⟩, hStart, ha.2⟩
  · exact h

/-- Clip further grid bands for the extra exclusions coming from marked subsets.
Each pair is the inward-rounded interval of fine cells excluded by one constraint. -/
def cubeRootCofactorClipBands (bands : Finset (ℕ × ℕ)) : List (ℕ × ℕ) → Finset (ℕ × ℕ)
  | [] => bands
  | (l,r) :: cuts => cubeRootCofactorClipBands (removeBand bands l r) cuts
/-- Successive interval removals retain every original point avoiding all cuts. -/
theorem mem_cubeRootCofactorClipBands {step a : ℝ} (hs : 0 < step) (cuts : List (ℕ × ℕ))
    {bands : Finset (ℕ × ℕ)} (h : a ∈ cubeRootCofactorGridBands step bands)
    (hCuts : ∀ e ∈ cuts, a ∉ Set.Ico (step*e.1) (step*e.2)) :
    a ∈ cubeRootCofactorGridBands step (cubeRootCofactorClipBands bands cuts) := by
  induction cuts generalizing bands with
  | nil => exact h
  | cons e cuts ih =>
    exact ih (mem_removeBand hs h (hCuts e List.mem_cons_self)) (fun d hd => hCuts d (List.mem_cons_of_mem e hd))
/-- Successive cuts preserve the common lower endpoint bound on all remaining bands. -/
private theorem clipBands_lower (cuts : List (ℕ × ℕ)) {bands : Finset (ℕ × ℕ)} {m : ℕ}
    (h : ∀ b ∈ bands, m ≤ b.1) : ∀ b ∈ cubeRootCofactorClipBands bands cuts, m ≤ b.1 := by
  induction cuts generalizing bands with
  | nil => exact h
  | cons e cuts ih => exact ih (removeBand_lower h e.1 e.2)

/-- The 64-subdivision marked refinement and the 128-subdivision basic grid
both use the same continuous recurrence. -/
theorem cubeRootCofactorDensity_le_clippedGrid {step : ℝ} (hs : 0 < step) (cuts : List (ℕ × ℕ))
    (bands : Finset (ℕ × ℕ)) (hb : ∀ b ∈ bands, 1 ≤ b.1) {I : Set ℝ} (hI : MeasurableSet I)
    (hCover : I ⊆ cubeRootCofactorGridBands step bands)
    (hCuts : ∀ a ∈ I, ∀ e ∈ cuts, a ∉ Set.Ico (step*e.1) (step*e.2))
    {divisions unit : ℕ} (hd : 0 < divisions) (hu : 0 < unit) (n i : ℕ) {v : ℝ} (hv : v ∈ cubeRootExponentCell step i) :
    cubeRootCofactorDensity I n v ≤
      (cubeRootCofactorGridValue (cubeRootCofactorClipBands bands cuts) (divisions*unit) i : ℝ) /
        (step * (divisions*unit : ℕ)) := by
  let G := cubeRootCofactorGridBands step (cubeRootCofactorClipBands bands cuts)
  have hG : MeasurableSet G := MeasurableSet.iUnion fun b => MeasurableSet.iUnion fun _ => measurableSet_Ico
  have hBd := clipBands_lower cuts hb
  have hGlo : G ⊆ Set.Ici step := by
    intro a ha
    change a ∈ cubeRootCofactorGridBands _ _ at ha
    simp only [cubeRootCofactorGridBands, Set.mem_iUnion] at ha
    obtain ⟨b, hb', ha⟩ := ha
    have hb₁ : (1:ℝ) ≤ b.1 := by exact_mod_cast hBd b hb'
    exact (le_mul_of_one_le_right hs.le hb₁).trans ha.1
  refine (cubeRootCofactorDensity_mono hI hG hs hGlo (fun a ha =>
    mem_cubeRootCofactorClipBands hs cuts (hCover ha) (hCuts a ha)) n v).trans ?_
  exact cubeRootCofactorDensity_le_computedGrid hs _ hBd hd hu n i hv

/-- The paper groups eight consecutive cells of width 7/25600. Removing each
forbidden interval leaves its two partially intersected grid cells. -/
def cubeRoot31CofactorBands (j : ℕ) : Finset (ℕ × ℕ) :=
  removeBand (removeBand {(128, 8*j+8)} 1134 1261) (8*j+8-1261) (8*j-1134)
/-- Identify bucket 157 with the bands used by the first prefix certificate. -/
theorem cubeRoot31CofactorBands_first : cubeRoot31CofactorBands 157 = cubeRootFirstCofactorBands31 := by
  decide +kernel

/-- An unmarked exponent satisfying both continuous exclusions is in one of the
bands used by the prefix sum. The right endpoint of the bucket is open. -/
theorem cubeRoot31CofactorBands_cover {j : ℕ} (hj : 157 ≤ j) {a : ℝ}
    (hw : 7/200 ≤ a) (hTop : a < 7/25600 * (8*j+8 : ℕ))
    (hAtom : a ∉ Set.Icc (31/100) (69/200))
    (hOther : a ∉ Set.Icc ((7/25600:ℝ) * (8*j+8 : ℕ) - 69/200) ((7/25600:ℝ) * (8*j : ℕ) - 31/100)) :
    a ∈ cubeRootCofactorGridBands (7/25600) (cubeRoot31CofactorBands j) := by
  have hStart : a ∈ cubeRootCofactorGridBands (7/25600) {(128, 8*j+8)} := by
    simp only [cubeRootCofactorGridBands, Set.mem_iUnion, mem_singleton, exists_prop, exists_eq_left]
    exact ⟨by norm_num; linarith only [hw], hTop⟩
  apply mem_removeBand (by norm_num) (mem_removeBand (by norm_num) hStart ?_)
  · intro ha
    apply hOther
    change (7/25600:ℝ) * ((8*j+8-1261 : ℕ) : ℝ) ≤ a ∧ a < (7/25600:ℝ) * ((8*j-1134 : ℕ) : ℝ) at ha
    rw [Nat.cast_sub (by omega : 1261 ≤ 8*j+8), Nat.cast_sub (by omega : 1134 ≤ 8*j)] at ha
    constructor <;> push_cast at * <;> linarith only [ha.1, ha.2]
  · intro ha
    exact hAtom ⟨by linarith only [ha.1], by linarith only [ha.2]⟩

/-- Every surviving unmarked atom above the limiting roughness cutoff belongs
to the rounded bands for the bucket containing its cofactor. -/
theorem cubeRoot31_survivingCofactor_mem_bands (p : CubeRootParameters .saving31Over200)
    {k j : ℕ} (hj : 157 ≤ j) {absolute normalized : Fin k → ℝ}
    (hSurvive : cubeRootDeletionProduct p absolute ≠ 0)
    (hClose : ∀ S : Finset (Fin k), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap/8)
    (hNonneg : ∀ a, 0 ≤ normalized a) {i : Fin k} {cofactor : Finset (Fin k)} (hi : i ∈ cofactor)
    (hw : 7/200 ≤ normalized i)
    (hv : roughBlockScale normalized cofactor ∈
      Set.Ico ((7/25600:ℝ) * (8*j : ℕ)) ((7/25600:ℝ) * (8*j+8 : ℕ))) :
    normalized i ∈ cubeRootCofactorGridBands (7/25600) (cubeRoot31CofactorBands j) := by
  obtain ⟨hAtom, hRest⟩ := cubeRootSurvivingCofactorAtom_exclusions p hSurvive hClose hi (Set.Ico_subset_Icc_self hv)
  have hSingle : normalized i ≤ roughBlockScale normalized cofactor := single_le_sum (fun l _ => hNonneg l) hi
  have hLow : p.lower = 31/100 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  have hUp : p.upper = 69/200 := by norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
  apply cubeRoot31CofactorBands_cover hj hw (hSingle.trans_lt hv.2)
  · simpa only [hLow, hUp] using hAtom
  · simpa only [hLow, hUp] using hRest

/-- The 301 eight-cell buckets cover the entire normalized long-cofactor range. -/
theorem cubeRoot31CofactorBucket_exists {v : ℝ} (hv : v ∈ Set.Icc (69/200) 1) :
    ∃ j ∈ Icc 157 457, ∃ i ∈ Ico (8*j) (8*j+8), v ∈ cubeRootExponentCell (7/25600) i := by
  let s := (7/25600:ℝ)
  let i := ⌊v/s⌋₊
  have hs : 0 < s := by norm_num [s]
  have h₀ : 0 ≤ v/s := div_nonneg (by linarith only [hv.1]) hs.le
  have hLeft : s*(i:ℝ) ≤ v := by rw [mul_comm]; exact (le_div_iff₀ hs).mp (Nat.floor_le h₀)
  have hRight : v < s*((i:ℝ)+1) := by rw [mul_comm]; exact (div_lt_iff₀ hs).mp (Nat.lt_floor_add_one _)
  have hiLo : 1256 ≤ i := by
    by_contra! h
    have hi : (i:ℝ) ≤ 1255 := by exact_mod_cast (show i ≤ 1255 by omega)
    dsimp only [s] at hRight
    linarith only [hv.1, hi, hRight]
  have hiHi : i < 3664 := by
    by_contra! h
    have hi : (3664:ℝ) ≤ i := by exact_mod_cast h
    dsimp only [s] at hLeft
    linarith only [hv.2, hi, hLeft]
  refine ⟨i/8, mem_Icc.mpr ⟨by omega, by omega⟩, i, mem_Ico.mpr ⟨by omega, by omega⟩, hLeft, ?_⟩
  exact_mod_cast hRight

/-- The rounded numerator for the worst of the eight fine cells in a bucket. -/
def cubeRoot31CofactorBucketUnits (j : ℕ) : ℕ :=
  (range 8).sup fun e => cubeRootCofactorGridValue (cubeRoot31CofactorBands j) (128*10^10) (8*j+e)
/-- Every cofactor band admitted by the bucket construction starts at index 128 or above under its index hypotheses. -/
private theorem bands_lower (j : ℕ) : ∀ b ∈ cubeRoot31CofactorBands j, 128 ≤ b.1 := by
  apply removeBand_lower
  apply removeBand_lower
  intro b hb
  obtain rfl := mem_singleton.mp hb
  exact Nat.le_refl 128

attribute [local irreducible] cubeRoot31CofactorBands
/-- Bound the actual cofactor density on a certified bucket by the corresponding rational allowance. -/
theorem cubeRoot31CofactorBucket_le (j n i : ℕ) (hlo : 8*j ≤ i) (hhi : i < 8*j+8) {v : ℝ}
    (hv : v ∈ cubeRootExponentCell (7/25600) i) :
    cubeRootCofactorDensity (cubeRootCofactorGridBands (7/25600) (cubeRoot31CofactorBands j)) n v ≤
      (cubeRoot31CofactorBucketUnits j : ℝ) / 350000000 := by
  have hBands (b : ℕ × ℕ) (hb : b ∈ cubeRoot31CofactorBands j) : 1 ≤ b.1 := Nat.le_trans (by decide : 1≤128) (bands_lower j b hb)
  have h := cubeRootCofactorDensity_le_computedGrid (by norm_num : (0:ℝ)<7/25600) _ hBands
    (by decide : 0<128) (by decide : 0<10^10) n i hv
  have hCap := Finset.le_sup (f := fun e => cubeRootCofactorGridValue (cubeRoot31CofactorBands j)
    (128*10^10) (8*j+e)) (Finset.mem_range.mpr (by omega : i-8*j < 8))
  rw [show 8*j+(i-8*j)=i by omega] at hCap
  norm_num only [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, show (7/25600:ℝ)*(128*10^10) = 350000000 by norm_num] at h
  exact h.trans (div_le_div_of_nonneg_right (by exact_mod_cast hCap) (by norm_num))

/-- At normalized roughness w₀ below 7/200, the two forbidden intervals give
the same table entry with an explicit error uniform in the number of factors. -/
theorem cubeRoot31CofactorDensity_le_bucket_add_strip {j i n : ℕ} (hj : 157 ≤ j)
    (hlo : 8*j ≤ i) (hhi : i < 8*j+8) {v w₀ : ℝ} (hv : v ∈ cubeRootExponentCell (7/25600) i)
    (hw₀ : 7/400 ≤ w₀) (hw : w₀ ≤ 7/200) {I : Set ℝ} (hI : MeasurableSet I)
    (hLower : I ⊆ Set.Ici w₀)
    (hAtoms : ∀ a ∈ I, a < (7/25600:ℝ)*(8*j+8 : ℕ) ∧ a ∉ Set.Icc (31/100) (69/200) ∧
      a ∉ Set.Icc ((7/25600:ℝ)*(8*j+8 : ℕ)-69/200) ((7/25600:ℝ)*(8*j : ℕ)-31/100)) :
    cubeRootCofactorDensity I n v ≤ (cubeRoot31CofactorBucketUnits j : ℝ)/350000000 +
      (400/7)^2*(7/200-w₀) := by
  let G := cubeRootCofactorGridBands (7/25600) (cubeRoot31CofactorBands j)
  have hG : MeasurableSet G := MeasurableSet.iUnion fun b => MeasurableSet.iUnion fun _ => measurableSet_Ico
  have hLowG : G ⊆ Set.Ici (7/200) := by
    intro a ha
    change a ∈ cubeRootCofactorGridBands _ _ at ha
    simp only [cubeRootCofactorGridBands, Set.mem_iUnion] at ha
    obtain ⟨b, hb', ha⟩ := ha
    have hMin : (128:ℝ) ≤ b.1 := by exact_mod_cast (bands_lower j b hb' : 128 ≤ b.1)
    exact (by norm_num : (7/200:ℝ) ≤ 7/25600*128).trans
      ((mul_le_mul_of_nonneg_left hMin (by norm_num : (0:ℝ)≤7/25600)).trans ha.1)
  have hSub : I ∩ Set.Ici (7/200) ⊆ G := fun a ha =>
    cubeRoot31CofactorBands_cover hj ha.2 (hAtoms a ha.1).1 (hAtoms a ha.1).2.1 (hAtoms a ha.1).2.2
  have hvLow : 7/200 ≤ v := by
    have hi : (128:ℝ) ≤ i := by exact_mod_cast (show 128 ≤ i by omega)
    exact (by norm_num : (7/200:ℝ) ≤ 7/25600*128).trans
      ((mul_le_mul_of_nonneg_left hi (by norm_num : (0:ℝ)≤7/25600)).trans hv.1)
  have hCut := cubeRootCofactorDensity_le_cutoff_add_strip hI (by norm_num : (0:ℝ)<7/400) hw₀ hLower hw n hvLow
  have hMono := cubeRootCofactorDensity_mono (hI.inter measurableSet_Ici) hG (by norm_num : (0:ℝ)<7/200) hLowG hSub n v
  rw [show ((7/400:ℝ)⁻¹) = 400/7 by norm_num] at hCut
  exact hCut.trans (add_le_add (hMono.trans (cubeRoot31CofactorBucket_le j n i hlo hhi hv)) le_rfl)

end LeanGoldbach
