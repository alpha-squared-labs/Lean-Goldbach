/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSmallRegions
import LeanGoldbach.CubeRootLabelledMultipliers

/-! The closed six-atom regions of the 31/200 comparison. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Decodes a six-bit mask as a subset of the six atom labels. -/
private def sixBlock (mask : Fin 64) : Finset (Fin 6) :=
  univ.filter fun i => mask.val.testBit i.val
/-- Encodes a subset of the six atom labels as the integer with the corresponding bits set. -/
private def sixBlockCode (S : Finset (Fin 6)) : ℕ :=
  ((List.range 6).map fun j => if (if h : j < 6 then decide (⟨j, h⟩ ∈ S) else false) then 2 ^ j else 0).sum
/-- Every subset of the six labels has a mask below 64 whose decoding recovers the subset. -/
private theorem sixBlockCode_correct (S : Finset (Fin 6)) :
    ∃ h : sixBlockCode S < 64, sixBlock ⟨sixBlockCode S, h⟩ = S := by
  revert S
  decide +kernel
/-- Reads a bit table as the family of nonempty six-atom subsets flagged short. -/
private def sixPattern (bits : ℕ) : Finset (Finset (Fin 6)) :=
  (cubeRootNonemptyBlocks 6).filter (fun S => bits.testBit (sixBlockCode S))
/-- Decoding the short bits of an ungrouped six-atom row gives its table pattern. -/
private theorem sixPattern_eq_row (r : CubeRoot31MarkRow) (hr : r.groupSizes = []) :
    sixPattern r.shortBits = r.pattern 6 := by
  simp only [sixPattern, sixBlockCode, CubeRoot31MarkRow.pattern, CubeRoot31MarkRow.shortBlock,
    CubeRoot31MarkRow.blockCode, hr, List.isEmpty_nil, ite_true]
  rfl
/-- The elementary linear inequalities for ordered coordinates, total mass and short or long subset sums. -/
private inductive SixBound
  | lower
  | upper
  | order (i : Fin 5)
  | sumUpper
  | sumLower
  | short (m : Fin 64)
  | long (m : Fin 64)
  deriving DecidableEq
/-- The coordinate endpoint, ordering and unit-mass constraints imposed before any subset split. -/
private def sixBaseBounds : List SixBound :=
  [.lower, .upper] ++ (List.finRange 5).map SixBound.order ++ [.sumUpper, .sumLower]
/-- The integer coefficient vector of a six-atom inequality. -/
private def SixBound.coeff : SixBound → Fin 6 → ℤ
  | .lower, i => if i = 0 then -1 else 0
  | .upper, i => if i = 5 then 1 else 0
  | .order j, i => (if i = j.castSucc then 1 else 0) - (if i = j.succ then 1 else 0)
  | .sumUpper, _ => 1
  | .sumLower, _ => -1
  | .short m, i => if i ∈ sixBlock m then 1 else 0
  | .long m, i => if i ∈ sixBlock m then -1 else 0
/-- The numerator of the right-hand side of a six-atom inequality with denominator 200. -/
private def SixBound.rhs : SixBound → ℤ
  | .lower => -7
  | .upper => 62
  | .order _ => 0
  | .sumUpper => 200
  | .sumLower => -200
  | .short _ => 62
  | .long _ => -69
/-- Pairs an integer coefficient vector with the six real coordinates. -/
private def sixLinearValue (a : Fin 6 → ℤ) (θ : Fin 6 → ℝ) : ℝ :=
  ∑ i, (a i : ℝ) * θ i
/-- The point satisfies the selected six-atom linear inequality. -/
private def SixBound.Holds (r : SixBound) (θ : Fin 6 → ℝ) : Prop :=
  sixLinearValue r.coeff θ ≤ (r.rhs : ℝ) / 200
/-- Records the width and two thresholds governing the six-atom subset split. -/
private theorem sixWindow_parameters (p : CubeRootParameters .saving31Over200) :
    p.width = 7 / 200 ∧ p.lower = 31 / 100 ∧ p.upper = 69 / 200 := by
  norm_num [CubeRootParameters.width, CubeRootParameters.lower, CubeRootParameters.upper, CubeRootCase.endpoint]
/-- Every point in a feasible six-atom region satisfies the base inequalities. -/
private theorem sixBaseBounds_hold (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 6))} {θ : Fin 6 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) :
    ∀ r ∈ sixBaseBounds, r.Holds θ := by
  obtain ⟨hW, hA, _⟩ := sixWindow_parameters p
  intro r hr
  cases r with
  | lower =>
    have hlo := (hθ.1 0).1
    rw [hW] at hlo
    simpa [SixBound.Holds, SixBound.coeff, SixBound.rhs, sixLinearValue, ite_mul, Finset.sum_ite_eq'] using
      (show -(θ 0) ≤ (-7 : ℝ) / 200 by linarith only [hlo])
  | upper =>
    have hhi := (hθ.1 5).2
    rw [hA] at hhi
    simpa [SixBound.Holds, SixBound.coeff, SixBound.rhs, sixLinearValue, ite_mul, Finset.sum_ite_eq'] using
      (show θ 5 ≤ (62 : ℝ) / 200 by linarith only [hhi])
  | order i =>
    have hi : i.castSucc ≤ i.succ := Nat.le_succ i.val
    simpa [SixBound.Holds, SixBound.coeff, SixBound.rhs, sixLinearValue, sub_mul, ite_mul,
      Finset.sum_sub_distrib, Finset.sum_ite_eq'] using sub_nonpos.mpr (hθ.2.1 hi)
  | sumUpper => norm_num [SixBound.Holds, SixBound.coeff, SixBound.rhs, sixLinearValue, hθ.2.2.1]
  | sumLower => norm_num [SixBound.Holds, SixBound.coeff, SixBound.rhs, sixLinearValue, Finset.sum_neg_distrib,
      hθ.2.2.1]
  | short m => simp [sixBaseBounds] at hr
  | long m => simp [sixBaseBounds] at hr
/-- The masked short inequality holds exactly when the subset sum is at most the lower threshold. -/
private theorem sixShortBound_iff (p : CubeRootParameters .saving31Over200)
    (m : Fin 64) (θ : Fin 6 → ℝ) :
    (SixBound.short m).Holds θ ↔ roughBlockScale θ (sixBlock m) ≤ p.lower := by
  rw [(sixWindow_parameters p).2.1]
  simp only [SixBound.Holds, SixBound.coeff, SixBound.rhs, sixLinearValue, Int.cast_ite, Int.cast_one,
    Int.cast_zero, ite_mul, one_mul, zero_mul, roughBlockScale, ← Finset.sum_filter]
  norm_num
/-- The masked long inequality holds exactly when the subset sum is at least the upper threshold. -/
private theorem sixLongBound_iff (p : CubeRootParameters .saving31Over200)
    (m : Fin 64) (θ : Fin 6 → ℝ) :
    (SixBound.long m).Holds θ ↔ p.upper ≤ roughBlockScale θ (sixBlock m) := by
  rw [(sixWindow_parameters p).2.2]
  simp only [SixBound.Holds, SixBound.coeff, SixBound.rhs, sixLinearValue, Int.cast_ite, Int.cast_neg,
    Int.cast_one, Int.cast_zero, ite_mul, neg_mul, one_mul, zero_mul, roughBlockScale, ← Finset.sum_filter,
    Finset.sum_neg_distrib]
  norm_num
/-- The coefficient of a coordinate in a nonnegative integer combination of six-atom inequalities. -/
private def sixCombinationCoeff (terms : List (SixBound × ℕ)) (i : Fin 6) : ℤ :=
  (terms.map fun (r, w) => (w : ℤ) * r.coeff i).sum
/-- The combined right-hand numerator in a weighted list of six-atom inequalities. -/
private def sixCombinationRhs (terms : List (SixBound × ℕ)) : ℤ :=
  (terms.map fun (r, w) => (w : ℤ) * r.rhs).sum
/-- A point satisfying all listed inequalities also satisfies their nonnegative linear combination. -/
private theorem sixCombination_bound (θ : Fin 6 → ℝ) (terms : List (SixBound × ℕ))
    (h : ∀ rw ∈ terms, rw.1.Holds θ) :
    sixLinearValue (sixCombinationCoeff terms) θ ≤ (sixCombinationRhs terms : ℝ) / 200 := by
  induction terms with
  | nil => simp [sixCombinationCoeff, sixCombinationRhs, sixLinearValue]
  | cons rw ts ih =>
    obtain ⟨r, w⟩ := rw
    have hHead := h (r, w) (List.mem_cons_self)
    have hTail := ih (fun item hi => h item (List.mem_cons_of_mem _ hi))
    simp only [sixCombinationCoeff, sixCombinationRhs, List.map_cons, List.sum_cons, Int.cast_add,
      Int.cast_mul, Int.cast_natCast, sixLinearValue, add_mul, mul_assoc, Finset.sum_add_distrib,
      ← Finset.mul_sum, add_div]
    exact add_le_add (by simpa only [SixBound.Holds, sixLinearValue, mul_div_assoc] using
      mul_le_mul_of_nonneg_left hHead (Nat.cast_nonneg w)) hTail
/-- Checks for a nonnegative combination of the available inequalities with zero coefficients and strictly negative right-hand side. -/
private def sixCheckImpossible (bounds : List SixBound) (terms : List (SixBound × ℕ)) : Bool :=
  terms.all (fun rw => bounds.contains rw.1) &&
  (List.finRange 6).all (fun i => sixCombinationCoeff terms i == 0) &&
  decide (sixCombinationRhs terms < 0)
/-- A successful impossibility check rules out every point satisfying the branch inequalities. -/
private theorem sixCheckImpossible_false (θ : Fin 6 → ℝ) (bounds : List SixBound) (terms : List (SixBound × ℕ))
    (hBounds : ∀ r ∈ bounds, r.Holds θ) (hCheck : sixCheckImpossible bounds terms = true) : False := by
  simp only [sixCheckImpossible, Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem, beq_iff_eq,
    decide_eq_true_eq] at hCheck
  obtain ⟨⟨hTerms, hCols⟩, hRhs⟩ := hCheck
  have hBound := sixCombination_bound θ terms (fun rw hrw => hBounds _ (hTerms rw hrw))
  have hCoeff (i : Fin 6) : sixCombinationCoeff terms i = 0 := hCols i (List.mem_finRange i)
  simp only [sixLinearValue, hCoeff, Int.cast_zero, zero_mul, Finset.sum_const_zero] at hBound
  have hRhs' : (sixCombinationRhs terms : ℝ) < 0 := by exact_mod_cast hRhs
  exact (not_le_of_gt (div_neg_of_neg_of_pos hRhs' (by norm_num))) hBound
/-- Every singleton belongs to the short pattern of a feasible six-atom region. -/
private theorem sixSingleton_short (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 6))} {θ : Fin 6 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    {S : Finset (Fin 6)} (hCard : S.card = 1) : S ∈ short := by
  obtain ⟨i, rfl⟩ := Finset.card_eq_one.mp hCard
  by_contra hLong
  have hSide := hθ.2.2.2 {i} (mem_cubeRootNonemptyBlocks.mpr (Finset.singleton_nonempty i))
  simp only [ite_eq_right hLong, roughBlockScale, Finset.sum_singleton, (sixWindow_parameters p).2.2] at hSide
  have hTop := (hθ.1 i).2
  rw [(sixWindow_parameters p).2.1] at hTop
  linarith only [hSide, hTop]
/-- A subset with at least four labels cannot be short in a feasible six-atom region. -/
private theorem sixLarge_not_short (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 6))} {θ : Fin 6 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    {S : Finset (Fin 6)} (hCard : 4 ≤ S.card) : S ∉ short := by
  intro hShort
  let T : Finset (Fin 6) := univ \ S
  have hNonempty : S.Nonempty := Finset.card_pos.mp (by omega)
  have hSide := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hNonempty)
  rw [ite_eq_left hShort, (sixWindow_parameters p).2.1] at hSide
  have hT : T.card ≤ 2 := by
    dsimp only [T]
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin]
    omega
  have hTReal : (T.card : ℝ) ≤ 2 := by exact_mod_cast hT
  have hSum : roughBlockScale θ T + roughBlockScale θ S = 1 :=
    (Finset.sum_sdiff (Finset.subset_univ S)).trans hθ.2.2.1
  have hTBound : roughBlockScale θ T ≤ 2 * (31 / 100) := by
    calc
      _ ≤ ∑ _ ∈ T, p.lower := Finset.sum_le_sum (fun i _ => (hθ.1 i).2)
      _ = (T.card : ℝ) * (31 / 100) := by
        rw [(sixWindow_parameters p).2.1, Finset.sum_const, nsmul_eq_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_right hTReal (by norm_num)
  linarith only [hSide, hSum, hTBound]
/-- Checks the pair and triple decisions of a leaf and the forced bits at all other subset sizes. -/
private def sixCheckLeafSigns (bounds : List SixBound) (bits : ℕ) : Bool :=
  (List.finRange 64).all fun m =>
    if (sixBlock m).card = 2 ∨ (sixBlock m).card = 3 then
      bounds.contains (if bits.testBit m.val then .short m else .long m)
    else bits.testBit m.val == ((sixBlock m).card == 1)
/-- At a feasible leaf the checked signs recover the actual short-subset pattern. -/
private theorem sixCheckLeafSigns_sound (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 6))} (hValid : short ∈ cubeRootBlockPatterns 6)
    {θ : Fin 6 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) (bounds : List SixBound) (bits : ℕ)
    (hBounds : ∀ r ∈ bounds, r.Holds θ) (hCheck : sixCheckLeafSigns bounds bits = true) :
    short = sixPattern bits := by
  ext S
  by_cases hS : S.Nonempty
  · obtain ⟨hCode, hBlock⟩ := sixBlockCode_correct S
    let m : Fin 64 := ⟨sixBlockCode S, hCode⟩
    have hDecode : sixBlock m = S := hBlock
    have hSeen := List.all_eq_true.mp hCheck m (List.mem_finRange m)
    rw [hDecode] at hSeen
    have hSide := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
    simp only [sixPattern, mem_filter, mem_cubeRootNonemptyBlocks, hS, true_and]
    change S ∈ short ↔ bits.testBit m.val = true
    by_cases hSize : S.card = 2 ∨ S.card = 3
    · rw [ite_eq_left hSize, List.contains_iff_mem] at hSeen
      have hCut := hBounds _ hSeen
      by_cases hBit : bits.testBit m.val = true
      · simp only [hBit, ite_true] at hCut
        have hSmall := (sixShortBound_iff p m θ).mp hCut
        rw [hDecode, (sixWindow_parameters p).2.1] at hSmall
        simp only [hBit, iff_true]
        by_contra hLong
        rw [ite_eq_right hLong, (sixWindow_parameters p).2.2] at hSide
        linarith only [hSmall, hSide]
      · simp only [ite_eq_right hBit] at hCut
        have hLarge := (sixLongBound_iff p m θ).mp hCut
        rw [hDecode, (sixWindow_parameters p).2.2] at hLarge
        have hLong : S ∉ short := by
          intro hShort
          rw [ite_eq_left hShort, (sixWindow_parameters p).2.1] at hSide
          linarith only [hLarge, hSide]
        exact iff_of_false hLong hBit
    · rw [ite_eq_right hSize, beq_iff_eq] at hSeen
      rw [hSeen, beq_iff_eq]
      by_cases hOne : S.card = 1
      · exact iff_of_true (sixSingleton_short p hθ hOne) hOne
      · have hPos := Finset.card_pos.mpr hS
        exact iff_of_false (sixLarge_not_short p hθ (by omega)) hOne
  · have hNo : S ∉ short := fun h => hS (mem_cubeRootNonemptyBlocks.mp (mem_powerset.mp hValid h))
    simp only [sixPattern, mem_filter, mem_cubeRootNonemptyBlocks, hNo, hS, false_and]
/-- The seven six-atom bit tables whose logarithmic multipliers vanish. -/
private def sixZeroPatterns : List ℕ :=
  [64425496574, 12885102590, 4295430142, 4295172094, 12885099518, 4295038974, 12885099326]
/-- Accepts a six-atom bit table occurring in the signed row table or in the zero-multiplier list. -/
private def sixAccepted (bits : ℕ) : Bool :=
  (cubeRoot31MarkRows 6).any (fun r => r.shortBits == bits) || sixZeroPatterns.contains bits
/-- A six-atom classification certificate with subset splits, identified bit tables and infeasibility witnesses. -/
private inductive SixCertificate
  | impossible (terms : List (SixBound × ℕ))
  | leaf (bits : ℕ)
  | split (mask : Fin 64) (short long : SixCertificate)
/-- Verifies the inequalities, accepted patterns and recursive short or long branches of a six-atom certificate. -/
private def SixCertificate.check : SixCertificate → List SixBound → Bool
  | .impossible terms, bounds => sixCheckImpossible bounds terms
  | .leaf bits, bounds => sixCheckLeafSigns bounds bits && sixAccepted bits
  | .split m left right, bounds =>
    decide (sixBlock m).Nonempty && left.check (.short m :: bounds) && right.check (.long m :: bounds)
/-- Every feasible pattern under the initial inequalities of a checked certificate occurs among its accepted bit tables. -/
private theorem SixCertificate.sound (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 6))} (hValid : short ∈ cubeRootBlockPatterns 6)
    {θ : Fin 6 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    (certificate : SixCertificate) (bounds : List SixBound)
    (hBounds : ∀ r ∈ bounds, r.Holds θ) (hCheck : certificate.check bounds = true) :
    ∃ bits, sixAccepted bits = true ∧ short = sixPattern bits := by
  induction certificate generalizing bounds with
  | impossible terms => exact (sixCheckImpossible_false θ bounds terms hBounds hCheck).elim
  | leaf bits =>
    simp only [check, Bool.and_eq_true] at hCheck
    obtain ⟨hSigns, hAccept⟩ := hCheck
    exact ⟨bits, hAccept, sixCheckLeafSigns_sound p hValid hθ bounds bits hBounds hSigns⟩
  | split m left right ihLeft ihRight =>
    simp only [check, Bool.and_eq_true, decide_eq_true_eq] at hCheck
    obtain ⟨⟨hS, hLeft⟩, hRight⟩ := hCheck
    have hSide := hθ.2.2.2 (sixBlock m) (mem_cubeRootNonemptyBlocks.mpr hS)
    by_cases h : sixBlock m ∈ short
    · rw [ite_eq_left h] at hSide
      refine ihLeft _ (fun r hr => ?_) hLeft
      rcases List.mem_cons.mp hr with rfl | hMem
      · exact (sixShortBound_iff p m θ).mpr hSide
      · exact hBounds _ hMem
    · rw [ite_eq_right h] at hSide
      refine ihRight _ (fun r hr => ?_) hRight
      rcases List.mem_cons.mp hr with rfl | hMem
      · exact (sixLongBound_iff p m θ).mpr hSide
      · exact hBounds _ hMem
/-- Each of the seven listed zero patterns has logarithmic multiplier zero. -/
private theorem sixZeroPatterns_multiplier (bits : ℕ) (h : bits ∈ sixZeroPatterns) :
    cubeRootPatternMultiplier (sixPattern bits) = 0 := by
  obtain ⟨i, hi⟩ := List.mem_iff_get.mp h
  subst bits
  clear h
  change partitionLogCoefficient (fun S => if S ∈ sixPattern (sixZeroPatterns.get i) then (1 : ℤ) else 0)
    (univ : Finset (Fin 6)) = 0
  rw [← partitionLogEval_eq _ 6 univ univ_nonempty (by simp)]
  revert i
  decide +kernel

-- The decision tree is generated by scripts/cube_root_six_region_certificate.py.
/-- Decision tree separating the feasible short-subset patterns of the six-atom region from the infeasible branches. -/
private def sixDecisionTree : SixCertificate :=
  .split 7
    (.split 11
      (.split 19
        (.split 35
          (.split 13
            (.impossible [(.lower, 3), (.order 0, 1), (.sumLower, 1), (.short 19, 1), (.short 35, 1), (.short 13, 1)])
            (.split 21
              (.impossible [(.lower, 3), (.order 0, 1), (.sumLower, 1), (.short 11, 1), (.short 35, 1), (.short 21, 1)])
              (.split 37
                (.impossible [(.lower, 3), (.order 0, 1), (.sumLower, 1), (.short 11, 1), (.short 19, 1), (.short 37, 1)])
                (.split 25
                  (.impossible [(.lower, 3), (.order 2, 2), (.order 3, 1), (.sumLower, 2), (.short 35, 2), (.short 25, 3)])
                  (.split 41
                    (.impossible [(.lower, 3), (.order 2, 1), (.order 4, 1), (.sumLower, 2), (.short 7, 1), (.short 19, 1), (.short 41, 3)])
                    (.split 49
                      (.impossible [(.lower, 3), (.order 3, 2), (.order 4, 1), (.sumLower, 2), (.short 7, 2), (.short 49, 3)])
                      (.split 14
                        (.impossible [(.lower, 3), (.order 0, 2), (.sumLower, 1), (.short 19, 1), (.short 35, 1), (.short 14, 1)])
                        (.split 22
                          (.impossible [(.lower, 3), (.order 0, 2), (.sumLower, 1), (.short 11, 1), (.short 35, 1), (.short 22, 1)])
                          (.split 38
                            (.impossible [(.lower, 3), (.order 0, 2), (.sumLower, 1), (.short 11, 1), (.short 19, 1), (.short 38, 1)])
                            (.split 26
                              (.impossible [(.upper, 3), (.order 0, 3), (.order 2, 4), (.order 3, 2), (.sumLower, 4), (.short 35, 1), (.short 26, 6)])
                              (.split 42
                                (.impossible [(.order 0, 1), (.order 2, 1), (.order 4, 1), (.sumLower, 1), (.short 42, 2)])
                                (.split 50
                                  (.impossible [(.order 0, 1), (.order 2, 1), (.order 3, 2), (.order 4, 1), (.sumLower, 1), (.short 50, 2)])
                                  (.split 28
                                    (.impossible [(.sumLower, 1), (.short 35, 1), (.short 28, 1)])
                                    (.split 44
                                      (.impossible [(.sumLower, 1), (.short 19, 1), (.short 44, 1)])
                                      (.split 52
                                        (.impossible [(.sumLower, 1), (.short 11, 1), (.short 52, 1)])
                                        (.split 56
                                          (.impossible [(.sumLower, 1), (.short 7, 1), (.short 56, 1)])
                                          (.split 3
                                            (.split 5
                                              (.split 9
                                                (.split 17
                                                  (.split 33
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.split 34
                                                            (.split 12
                                                              (.impossible [(.lower, 1), (.sumLower, 1), (.short 19, 1), (.short 33, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.lower, 1), (.sumLower, 1), (.short 35, 1), (.short 9, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.sumLower, 1), (.short 11, 1), (.short 17, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.order 2, 2), (.order 3, 1), (.sumLower, 2), (.short 35, 2), (.short 24, 3)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 1), (.sumLower, 2), (.short 7, 1), (.short 19, 1), (.short 40, 3)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 2), (.order 4, 1), (.sumLower, 2), (.short 7, 2), (.short 48, 3)])
                                                                        (.leaf 64425496574)))))))
                                                            (.impossible [(.lower, 1), (.short 35, 1), (.long 34, 1)]))
                                                          (.impossible [(.lower, 1), (.short 19, 1), (.long 18, 1)]))
                                                        (.impossible [(.lower, 1), (.short 11, 1), (.long 10, 1)]))
                                                      (.impossible [(.lower, 1), (.short 7, 1), (.long 6, 1)]))
                                                    (.impossible [(.lower, 1), (.order 0, 1), (.short 35, 1), (.long 33, 1)]))
                                                  (.impossible [(.lower, 1), (.order 0, 1), (.short 19, 1), (.long 17, 1)]))
                                                (.impossible [(.lower, 1), (.order 0, 1), (.short 11, 1), (.long 9, 1)]))
                                              (.impossible [(.order 0, 3), (.order 2, 3), (.order 3, 2), (.order 4, 1), (.sumUpper, 1), (.short 7, 2), (.long 5, 6)]))
                                            (.impossible [(.sumLower, 1), (.short 7, 1), (.short 11, 1), (.short 19, 1), (.short 35, 1), (.long 3, 3)]))))))))))))))))))
          (.split 13
            (.impossible [(.lower, 1), (.upper, 1), (.sumLower, 1), (.short 19, 1), (.short 13, 1)])
            (.split 21
              (.impossible [(.lower, 1), (.upper, 1), (.sumLower, 1), (.short 11, 1), (.short 21, 1)])
              (.split 37
                (.impossible [(.lower, 3), (.order 0, 1), (.sumLower, 1), (.short 11, 1), (.short 19, 1), (.short 37, 1)])
                (.split 25
                  (.impossible [(.lower, 1), (.upper, 1), (.sumLower, 1), (.short 7, 1), (.short 25, 1)])
                  (.split 41
                    (.impossible [(.lower, 3), (.order 2, 1), (.order 4, 1), (.sumLower, 2), (.short 7, 1), (.short 19, 1), (.short 41, 3)])
                    (.split 49
                      (.impossible [(.lower, 3), (.order 3, 1), (.sumLower, 2), (.short 7, 2), (.short 11, 1), (.long 35, 1), (.short 49, 3)])
                      (.split 14
                        (.impossible [(.lower, 1), (.upper, 1), (.order 0, 1), (.sumLower, 1), (.short 19, 1), (.short 14, 1)])
                        (.split 22
                          (.impossible [(.lower, 1), (.upper, 1), (.order 0, 1), (.sumLower, 1), (.short 11, 1), (.short 22, 1)])
                          (.split 38
                            (.impossible [(.lower, 3), (.order 0, 2), (.sumLower, 1), (.short 11, 1), (.short 19, 1), (.short 38, 1)])
                            (.split 26
                              (.impossible [(.upper, 3), (.order 0, 2), (.order 2, 2), (.order 3, 1), (.sumLower, 3), (.short 7, 1), (.short 26, 4)])
                              (.split 42
                                (.impossible [(.order 0, 1), (.order 2, 1), (.order 4, 1), (.sumLower, 1), (.short 42, 2)])
                                (.split 50
                                  (.impossible [(.order 0, 1), (.order 3, 1), (.sumLower, 1), (.short 7, 1), (.long 35, 1), (.short 50, 2)])
                                  (.split 28
                                    (.impossible [(.upper, 3), (.sumLower, 3), (.short 7, 1), (.short 11, 1), (.short 19, 1), (.short 28, 2)])
                                    (.split 44
                                      (.impossible [(.sumLower, 1), (.short 19, 1), (.short 44, 1)])
                                      (.split 52
                                        (.impossible [(.sumLower, 1), (.short 11, 1), (.short 52, 1)])
                                        (.split 56
                                          (.impossible [(.sumLower, 1), (.short 7, 1), (.short 56, 1)])
                                          (.split 3
                                            (.split 5
                                              (.split 9
                                                (.split 17
                                                  (.split 33
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.split 34
                                                            (.split 12
                                                              (.impossible [(.lower, 1), (.sumLower, 1), (.short 19, 1), (.short 33, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.lower, 1), (.sumLower, 1), (.short 11, 1), (.short 33, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.sumLower, 1), (.short 11, 1), (.short 17, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.order 2, 2), (.order 3, 1), (.sumLower, 4), (.short 7, 2), (.short 33, 2), (.short 34, 2), (.short 24, 5)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 1), (.sumLower, 2), (.short 7, 1), (.short 19, 1), (.short 40, 3)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 1), (.sumLower, 2), (.short 7, 2), (.short 11, 1), (.long 35, 1), (.short 48, 3)])
                                                                        (.leaf 30065758206)))))))
                                                            (.impossible [(.lower, 5), (.sumLower, 1), (.short 7, 1), (.short 11, 1), (.short 19, 1), (.short 33, 3), (.long 34, 2)]))
                                                          (.impossible [(.lower, 1), (.short 19, 1), (.long 18, 1)]))
                                                        (.impossible [(.lower, 1), (.short 11, 1), (.long 10, 1)]))
                                                      (.impossible [(.lower, 1), (.short 7, 1), (.long 6, 1)]))
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.split 34
                                                            (.impossible [(.order 0, 1), (.long 33, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.impossible [(.upper, 1), (.sumLower, 1), (.short 19, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.upper, 1), (.sumLower, 1), (.short 11, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.short 11, 1), (.long 34, 1), (.long 12, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.upper, 1), (.sumLower, 1), (.short 7, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 2), (.sumLower, 3), (.short 7, 1), (.short 19, 3), (.long 33, 1), (.long 34, 1), (.short 40, 5)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 2), (.sumLower, 3), (.short 7, 3), (.short 11, 1), (.long 33, 1), (.long 34, 1), (.short 48, 5)])
                                                                        (.leaf 4295954430))))))))
                                                          (.impossible [(.lower, 1), (.short 19, 1), (.long 18, 1)]))
                                                        (.impossible [(.lower, 1), (.short 11, 1), (.long 10, 1)]))
                                                      (.impossible [(.lower, 1), (.short 7, 1), (.long 6, 1)])))
                                                  (.impossible [(.lower, 1), (.order 0, 1), (.short 19, 1), (.long 17, 1)]))
                                                (.impossible [(.lower, 1), (.order 0, 1), (.short 11, 1), (.long 9, 1)]))
                                              (.impossible [(.order 0, 3), (.order 2, 2), (.order 3, 1), (.sumUpper, 1), (.short 7, 3), (.long 35, 1), (.long 5, 6)]))
                                            (.impossible [(.short 7, 1), (.short 11, 1), (.short 19, 1), (.long 28, 1), (.long 3, 3)])))))))))))))))))))
        (.split 35
          (.impossible [(.order 4, 1), (.long 19, 1), (.short 35, 1)])
          (.split 13
            (.split 21
              (.impossible [(.lower, 1), (.upper, 1), (.sumLower, 1), (.short 11, 1), (.short 21, 1)])
              (.split 37
                (.impossible [(.lower, 3), (.order 0, 1), (.order 1, 1), (.order 4, 1), (.sumLower, 1), (.short 11, 1), (.short 37, 2)])
                (.split 25
                  (.impossible [(.lower, 1), (.upper, 1), (.sumLower, 1), (.short 7, 1), (.short 25, 1)])
                  (.split 41
                    (.impossible [(.lower, 3), (.order 1, 1), (.order 2, 2), (.order 4, 2), (.sumLower, 2), (.short 7, 1), (.short 41, 4)])
                    (.split 49
                      (.impossible [(.lower, 3), (.sumLower, 2), (.short 7, 1), (.short 11, 1), (.short 13, 1), (.short 49, 2)])
                      (.split 14
                        (.split 22
                          (.impossible [(.lower, 1), (.upper, 1), (.order 0, 1), (.sumLower, 1), (.short 11, 1), (.short 22, 1)])
                          (.split 38
                            (.impossible [(.lower, 1), (.upper, 1), (.order 0, 1), (.order 4, 1), (.sumLower, 1), (.short 11, 1), (.short 38, 1)])
                            (.split 26
                              (.impossible [(.upper, 3), (.order 0, 1), (.order 2, 1), (.sumLower, 3), (.short 7, 1), (.short 13, 1), (.short 26, 3)])
                              (.split 42
                                (.impossible [(.order 0, 1), (.order 2, 1), (.order 4, 1), (.sumLower, 1), (.short 42, 2)])
                                (.split 50
                                  (.impossible [(.sumLower, 1), (.short 13, 1), (.short 50, 1)])
                                  (.split 28
                                    (.impossible [(.upper, 3), (.order 0, 1), (.order 1, 2), (.sumLower, 3), (.short 7, 2), (.short 28, 3)])
                                    (.split 44
                                      (.impossible [(.order 0, 1), (.order 1, 2), (.order 2, 1), (.order 4, 1), (.sumLower, 1), (.short 44, 2)])
                                      (.split 52
                                        (.impossible [(.sumLower, 1), (.short 11, 1), (.short 52, 1)])
                                        (.split 56
                                          (.impossible [(.sumLower, 1), (.short 7, 1), (.short 56, 1)])
                                          (.split 3
                                            (.split 5
                                              (.split 9
                                                (.split 17
                                                  (.impossible [(.upper, 1), (.sumLower, 1), (.short 14, 1), (.short 17, 1)])
                                                  (.split 33
                                                    (.impossible [(.lower, 1), (.order 4, 1), (.sumLower, 1), (.short 14, 1), (.short 33, 2)])
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.impossible [(.upper, 1), (.sumLower, 1), (.short 13, 1), (.short 18, 1)])
                                                          (.split 34
                                                            (.impossible [(.lower, 1), (.order 0, 1), (.order 4, 1), (.sumLower, 1), (.short 13, 1), (.short 34, 2)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.upper, 1), (.sumLower, 1), (.short 11, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.upper, 1), (.order 4, 1), (.sumLower, 1), (.short 11, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.upper, 1), (.sumLower, 1), (.short 7, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 0, 1), (.order 1, 2), (.order 2, 3), (.order 4, 3), (.sumLower, 3), (.short 7, 2), (.short 40, 6)])
                                                                      (.split 48
                                                                        (.impossible [(.sumLower, 3), (.short 7, 1), (.short 11, 1), (.short 13, 1), (.short 14, 1), (.short 48, 3)])
                                                                        (.leaf 4295065598))))))
                                                              (.impossible [(.lower, 1), (.short 13, 1), (.long 12, 1)]))))
                                                        (.impossible [(.lower, 1), (.short 11, 1), (.long 10, 1)]))
                                                      (.impossible [(.order 1, 1), (.order 2, 2), (.short 14, 2), (.long 6, 3)]))))
                                                (.impossible [(.lower, 1), (.order 0, 1), (.short 11, 1), (.long 9, 1)]))
                                              (.impossible [(.order 0, 1), (.order 2, 1), (.short 7, 1), (.short 13, 1), (.long 5, 3)]))
                                            (.impossible [(.order 0, 1), (.order 1, 2), (.short 7, 2), (.long 3, 3)])))))))))))
                        (.split 22
                          (.impossible [(.lower, 1), (.upper, 1), (.sumLower, 1), (.short 11, 1), (.short 13, 1), (.long 14, 1), (.short 22, 1)])
                          (.split 38
                            (.impossible [(.lower, 3), (.order 4, 1), (.sumLower, 1), (.short 11, 2), (.short 13, 2), (.long 14, 3), (.short 38, 2)])
                            (.split 26
                              (.impossible [(.upper, 3), (.order 0, 1), (.order 2, 1), (.sumLower, 3), (.short 7, 1), (.short 13, 1), (.short 26, 3)])
                              (.split 42
                                (.impossible [(.order 0, 1), (.order 2, 1), (.order 4, 1), (.sumLower, 1), (.short 42, 2)])
                                (.split 50
                                  (.impossible [(.sumLower, 1), (.short 13, 1), (.short 50, 1)])
                                  (.split 28
                                    (.impossible [(.upper, 3), (.order 1, 1), (.sumLower, 3), (.short 7, 2), (.short 11, 1), (.long 14, 1), (.short 28, 3)])
                                    (.split 44
                                      (.impossible [(.order 1, 1), (.order 4, 1), (.sumLower, 1), (.short 7, 1), (.long 14, 1), (.short 44, 2)])
                                      (.split 52
                                        (.impossible [(.sumLower, 1), (.short 11, 1), (.short 52, 1)])
                                        (.split 56
                                          (.impossible [(.sumLower, 1), (.short 7, 1), (.short 56, 1)])
                                          (.split 3
                                            (.split 5
                                              (.split 9
                                                (.split 17
                                                  (.split 33
                                                    (.impossible [(.lower, 5), (.sumLower, 2), (.short 7, 1), (.short 11, 1), (.short 13, 1), (.short 17, 2), (.short 33, 2)])
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.impossible [(.upper, 1), (.sumLower, 1), (.short 13, 1), (.short 18, 1)])
                                                          (.split 34
                                                            (.impossible [(.lower, 1), (.sumLower, 1), (.short 13, 1), (.short 17, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.upper, 1), (.sumLower, 1), (.short 11, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.sumLower, 1), (.short 11, 1), (.short 17, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.upper, 1), (.sumLower, 1), (.short 7, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 1, 1), (.order 2, 2), (.sumLower, 3), (.short 7, 2), (.short 17, 3), (.long 33, 2), (.short 40, 5)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 1), (.sumLower, 3), (.short 7, 2), (.short 11, 1), (.short 13, 1), (.long 33, 1), (.short 48, 4)])
                                                                        (.leaf 4295180286))))))
                                                              (.impossible [(.lower, 1), (.short 13, 1), (.long 12, 1)]))))
                                                        (.impossible [(.lower, 1), (.short 11, 1), (.long 10, 1)]))
                                                      (.impossible [(.lower, 1), (.short 7, 1), (.long 6, 1)])))
                                                  (.split 33
                                                    (.impossible [(.order 4, 1), (.long 17, 1), (.short 33, 1)])
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.impossible [(.short 13, 1), (.long 14, 1), (.long 17, 1), (.short 18, 1)])
                                                          (.split 34
                                                            (.impossible [(.short 13, 1), (.long 14, 1), (.long 33, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.short 11, 1), (.long 14, 1), (.long 17, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.order 4, 1), (.sumLower, 1), (.short 11, 2), (.long 14, 1), (.short 36, 2)])
                                                                  (.split 24
                                                                    (.impossible [(.short 7, 1), (.long 14, 1), (.long 17, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 1, 1), (.order 2, 2), (.order 4, 3), (.sumLower, 3), (.short 7, 3), (.long 14, 1), (.short 40, 6)])
                                                                      (.split 48
                                                                        (.impossible [(.sumLower, 4), (.short 7, 2), (.short 11, 2), (.short 13, 2), (.long 17, 1), (.long 33, 1), (.short 48, 5)])
                                                                        (.leaf 4295049214))))))
                                                              (.impossible [(.lower, 1), (.short 13, 1), (.long 12, 1)]))))
                                                        (.impossible [(.lower, 1), (.short 11, 1), (.long 10, 1)]))
                                                      (.impossible [(.order 1, 1), (.order 2, 2), (.sumUpper, 2), (.short 7, 2), (.long 17, 2), (.long 33, 2), (.long 6, 5)]))))
                                                (.impossible [(.lower, 1), (.short 11, 1), (.short 13, 1), (.long 14, 1), (.long 9, 1)]))
                                              (.impossible [(.order 0, 1), (.order 2, 1), (.short 7, 1), (.short 13, 1), (.long 5, 3)]))
                                            (.impossible [(.order 1, 1), (.short 7, 2), (.short 11, 1), (.long 14, 1), (.long 3, 3)])))))))))))))))))
            (.split 21
              (.impossible [(.lower, 1), (.upper, 1), (.sumLower, 1), (.short 11, 1), (.short 21, 1)])
              (.split 37
                (.impossible [(.lower, 3), (.order 0, 1), (.order 4, 1), (.sumLower, 1), (.short 11, 2), (.long 13, 1), (.short 37, 2)])
                (.split 25
                  (.impossible [(.lower, 1), (.upper, 1), (.sumLower, 1), (.short 7, 1), (.short 25, 1)])
                  (.split 41
                    (.impossible [(.lower, 3), (.order 2, 1), (.order 4, 2), (.sumLower, 2), (.short 7, 2), (.long 13, 1), (.short 41, 4)])
                    (.split 49
                      (.impossible [(.lower, 3), (.order 3, 1), (.sumLower, 2), (.short 7, 2), (.short 11, 1), (.long 35, 1), (.short 49, 3)])
                      (.split 14
                        (.impossible [(.order 0, 1), (.long 13, 1), (.short 14, 1)])
                        (.split 22
                          (.impossible [(.short 11, 1), (.long 19, 1), (.long 14, 1), (.short 22, 1)])
                          (.split 38
                            (.impossible [(.lower, 3), (.order 0, 2), (.order 4, 1), (.sumLower, 1), (.short 11, 2), (.long 14, 1), (.short 38, 2)])
                            (.split 26
                              (.impossible [(.upper, 3), (.order 0, 2), (.order 2, 1), (.sumLower, 3), (.short 7, 2), (.long 19, 1), (.short 26, 4)])
                              (.split 42
                                (.impossible [(.order 0, 1), (.order 2, 1), (.order 4, 1), (.sumLower, 1), (.short 42, 2)])
                                (.split 50
                                  (.impossible [(.order 0, 1), (.order 3, 1), (.sumLower, 1), (.short 7, 1), (.long 35, 1), (.short 50, 2)])
                                  (.split 28
                                    (.impossible [(.upper, 3), (.order 1, 1), (.sumLower, 3), (.short 7, 2), (.short 11, 1), (.long 14, 1), (.short 28, 3)])
                                    (.split 44
                                      (.impossible [(.order 1, 1), (.order 4, 1), (.sumLower, 1), (.short 7, 1), (.long 14, 1), (.short 44, 2)])
                                      (.split 52
                                        (.impossible [(.sumLower, 1), (.short 11, 1), (.short 52, 1)])
                                        (.split 56
                                          (.impossible [(.sumLower, 1), (.short 7, 1), (.short 56, 1)])
                                          (.split 3
                                            (.split 5
                                              (.split 9
                                                (.split 17
                                                  (.split 33
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.split 34
                                                            (.split 12
                                                              (.impossible [(.sumLower, 1), (.short 33, 1), (.short 18, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.lower, 1), (.sumLower, 1), (.short 11, 1), (.short 33, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.sumLower, 1), (.short 11, 1), (.short 17, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.order 2, 1), (.sumLower, 4), (.short 7, 3), (.long 19, 1), (.short 33, 2), (.short 34, 2), (.short 24, 5)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 2), (.sumLower, 2), (.short 7, 2), (.long 12, 1), (.short 40, 4)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 1), (.sumLower, 2), (.short 7, 2), (.short 11, 1), (.long 35, 1), (.short 48, 3)])
                                                                        (.leaf 30065233918)))))))
                                                            (.split 12
                                                              (.impossible [(.sumLower, 1), (.short 33, 1), (.short 18, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.lower, 1), (.sumLower, 1), (.short 11, 1), (.short 33, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.short 11, 1), (.long 34, 1), (.long 12, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.lower, 1), (.sumLower, 1), (.short 7, 1), (.short 33, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 2), (.sumLower, 2), (.short 7, 2), (.long 12, 1), (.short 40, 4)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 1), (.sumLower, 2), (.short 7, 2), (.short 11, 1), (.long 35, 1), (.short 48, 3)])
                                                                        (.leaf 12885364734))))))))
                                                          (.split 34
                                                            (.impossible [(.order 4, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.lower, 1), (.sumLower, 1), (.short 11, 1), (.short 33, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.sumLower, 1), (.short 11, 1), (.short 17, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.lower, 1), (.sumLower, 1), (.short 7, 1), (.short 33, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 2), (.sumLower, 3), (.short 7, 3), (.long 13, 1), (.short 17, 1), (.short 40, 5)])
                                                                      (.split 48
                                                                        (.impossible [(.sumLower, 2), (.short 7, 1), (.short 11, 1), (.short 12, 1), (.short 48, 2)])
                                                                        (.leaf 12885106686))))))
                                                              (.split 20
                                                                (.impossible [(.lower, 1), (.short 11, 1), (.long 18, 1), (.long 12, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.short 11, 1), (.long 34, 1), (.long 12, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.lower, 1), (.short 7, 1), (.long 18, 1), (.long 12, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 2), (.sumLower, 2), (.short 7, 2), (.long 12, 1), (.short 40, 4)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 1), (.sumLower, 2), (.short 7, 2), (.short 11, 1), (.long 35, 1), (.short 48, 3)])
                                                                        (.leaf 12885102590)))))))))
                                                        (.impossible [(.lower, 1), (.short 11, 1), (.long 10, 1)]))
                                                      (.impossible [(.lower, 1), (.short 7, 1), (.long 6, 1)]))
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.split 34
                                                            (.impossible [(.order 0, 1), (.long 33, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.upper, 1), (.sumLower, 1), (.short 11, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.sumLower, 1), (.short 11, 1), (.short 17, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.upper, 1), (.sumLower, 1), (.short 7, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 1), (.sumLower, 3), (.short 7, 2), (.short 17, 1), (.short 18, 1), (.short 40, 4)])
                                                                      (.split 48
                                                                        (.impossible [(.sumLower, 2), (.short 7, 1), (.short 11, 1), (.short 12, 1), (.short 48, 2)])
                                                                        (.leaf 4295434238))))))
                                                              (.split 20
                                                                (.impossible [(.short 11, 1), (.long 19, 1), (.long 12, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.short 11, 1), (.long 34, 1), (.long 12, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.short 7, 1), (.long 19, 1), (.long 12, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 2), (.sumLower, 2), (.short 7, 2), (.long 12, 1), (.short 40, 4)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 2), (.sumLower, 3), (.short 7, 3), (.short 11, 1), (.long 33, 1), (.long 34, 1), (.short 48, 5)])
                                                                        (.leaf 4295430142))))))))
                                                          (.split 34
                                                            (.impossible [(.short 17, 1), (.long 33, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.short 11, 1), (.long 13, 1), (.long 18, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.lower, 1), (.sumLower, 1), (.short 11, 1), (.short 17, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.short 7, 1), (.long 13, 1), (.long 18, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.sumLower, 3), (.short 7, 3), (.long 13, 1), (.short 17, 3), (.long 33, 2), (.short 40, 5)])
                                                                      (.split 48
                                                                        (.impossible [(.sumLower, 1), (.short 7, 1), (.short 11, 1), (.long 33, 1), (.long 18, 1), (.short 48, 2)])
                                                                        (.leaf 4295172094))))))
                                                              (.impossible [(.sumUpper, 1), (.long 33, 1), (.long 18, 1), (.long 12, 1)]))))
                                                        (.impossible [(.lower, 1), (.short 11, 1), (.long 10, 1)]))
                                                      (.impossible [(.lower, 1), (.short 7, 1), (.long 6, 1)])))
                                                  (.split 33
                                                    (.impossible [(.order 4, 1), (.long 17, 1), (.short 33, 1)])
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.impossible [(.order 0, 1), (.long 17, 1), (.short 18, 1)])
                                                          (.split 34
                                                            (.impossible [(.order 4, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.short 11, 1), (.long 13, 1), (.long 18, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.short 11, 1), (.long 13, 1), (.long 34, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.short 7, 1), (.long 14, 1), (.long 17, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 3), (.sumLower, 3), (.short 7, 4), (.long 13, 1), (.long 14, 1), (.short 40, 6)])
                                                                      (.split 48
                                                                        (.impossible [(.sumLower, 1), (.short 7, 1), (.short 11, 1), (.long 33, 1), (.long 18, 1), (.short 48, 2)])
                                                                        (.leaf 4295041022))))))
                                                              (.impossible [(.sumUpper, 1), (.long 33, 1), (.long 18, 1), (.long 12, 1)]))))
                                                        (.impossible [(.lower, 1), (.short 11, 1), (.long 10, 1)]))
                                                      (.impossible [(.order 2, 1), (.sumUpper, 2), (.short 7, 3), (.long 13, 1), (.long 17, 2), (.long 33, 2), (.long 6, 5)]))))
                                                (.impossible [(.lower, 1), (.order 0, 1), (.short 11, 1), (.long 9, 1)]))
                                              (.impossible [(.order 0, 3), (.order 2, 1), (.sumUpper, 1), (.short 7, 4), (.long 19, 1), (.long 35, 1), (.long 5, 6)]))
                                            (.impossible [(.order 1, 1), (.short 7, 2), (.short 11, 1), (.long 14, 1), (.long 3, 3)]))))))))))))))))))))
      (.split 19
        (.impossible [(.order 3, 1), (.long 11, 1), (.short 19, 1)])
        (.split 35
          (.impossible [(.order 4, 1), (.long 19, 1), (.short 35, 1)])
          (.split 13
            (.impossible [(.order 1, 1), (.long 11, 1), (.short 13, 1)])
            (.split 21
              (.impossible [(.lower, 1), (.upper, 1), (.order 1, 1), (.order 3, 1), (.sumLower, 1), (.short 21, 2)])
              (.split 37
                (.impossible [(.lower, 3), (.order 0, 1), (.order 1, 2), (.order 3, 1), (.order 4, 2), (.sumLower, 1), (.short 37, 3)])
                (.split 25
                  (.impossible [(.lower, 1), (.upper, 1), (.sumLower, 1), (.short 7, 1), (.short 25, 1)])
                  (.split 41
                    (.impossible [(.lower, 3), (.order 2, 1), (.order 4, 2), (.sumLower, 2), (.short 7, 2), (.long 13, 1), (.short 41, 4)])
                    (.split 49
                      (.impossible [(.lower, 3), (.order 3, 2), (.order 4, 1), (.sumLower, 2), (.short 7, 2), (.short 49, 3)])
                      (.split 14
                        (.impossible [(.order 0, 1), (.long 13, 1), (.short 14, 1)])
                        (.split 22
                          (.impossible [(.order 3, 1), (.long 14, 1), (.short 22, 1)])
                          (.split 38
                            (.impossible [(.order 0, 1), (.long 37, 1), (.short 38, 1)])
                            (.split 26
                              (.impossible [(.upper, 3), (.order 0, 2), (.sumLower, 3), (.short 7, 3), (.long 11, 1), (.long 19, 1), (.short 26, 4)])
                              (.split 42
                                (.impossible [(.order 0, 1), (.order 2, 1), (.order 4, 1), (.sumLower, 1), (.short 42, 2)])
                                (.split 50
                                  (.impossible [(.order 0, 1), (.order 3, 1), (.sumLower, 1), (.short 7, 1), (.long 35, 1), (.short 50, 2)])
                                  (.split 28
                                    (.impossible [(.upper, 3), (.order 0, 1), (.order 1, 2), (.sumLower, 3), (.short 7, 2), (.short 28, 3)])
                                    (.split 44
                                      (.impossible [(.order 1, 1), (.order 4, 1), (.sumLower, 1), (.short 7, 1), (.long 14, 1), (.short 44, 2)])
                                      (.split 52
                                        (.impossible [(.order 0, 1), (.order 1, 2), (.order 3, 2), (.order 4, 1), (.sumLower, 2), (.short 7, 1), (.short 52, 3)])
                                        (.split 56
                                          (.impossible [(.sumLower, 1), (.short 7, 1), (.short 56, 1)])
                                          (.split 3
                                            (.split 5
                                              (.split 9
                                                (.split 17
                                                  (.split 33
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.split 34
                                                            (.split 12
                                                              (.impossible [(.sumLower, 1), (.short 33, 1), (.short 18, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.sumLower, 1), (.short 9, 1), (.short 34, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.sumLower, 1), (.short 17, 1), (.short 10, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.sumLower, 4), (.short 7, 4), (.long 11, 1), (.long 19, 1), (.short 33, 2), (.short 34, 2), (.short 24, 5)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 2), (.sumLower, 2), (.short 7, 2), (.long 12, 1), (.short 40, 4)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 2), (.order 4, 1), (.sumLower, 2), (.short 7, 2), (.short 48, 3)])
                                                                        (.leaf 30065231870)))))))
                                                            (.split 12
                                                              (.impossible [(.sumLower, 1), (.short 33, 1), (.short 18, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.sumLower, 1), (.short 33, 1), (.short 10, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.short 10, 1), (.long 34, 1), (.long 12, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.lower, 1), (.sumLower, 1), (.short 7, 1), (.short 33, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 2), (.sumLower, 2), (.short 7, 2), (.long 12, 1), (.short 40, 4)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 1), (.sumLower, 2), (.short 7, 2), (.short 10, 1), (.long 34, 1), (.short 48, 3)])
                                                                        (.leaf 12885362686))))))))
                                                          (.split 34
                                                            (.impossible [(.order 4, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.sumLower, 1), (.short 33, 1), (.short 10, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.sumLower, 1), (.short 17, 1), (.short 10, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.lower, 1), (.sumLower, 1), (.short 7, 1), (.short 33, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 4, 2), (.sumLower, 3), (.short 7, 4), (.long 11, 1), (.long 13, 1), (.short 17, 1), (.short 40, 5)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 1), (.sumLower, 2), (.short 7, 2), (.short 12, 1), (.long 36, 1), (.short 48, 3)])
                                                                        (.leaf 12885104638))))))
                                                              (.split 20
                                                                (.impossible [(.short 10, 1), (.long 18, 1), (.long 12, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.short 10, 1), (.long 34, 1), (.long 12, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.lower, 1), (.short 7, 1), (.long 18, 1), (.long 12, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 2), (.sumLower, 2), (.short 7, 2), (.long 12, 1), (.short 40, 4)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 1), (.sumLower, 2), (.short 7, 2), (.short 10, 1), (.long 34, 1), (.short 48, 3)])
                                                                        (.leaf 12885100542)))))))))
                                                        (.split 18
                                                          (.impossible [(.order 3, 1), (.long 10, 1), (.short 18, 1)])
                                                          (.split 34
                                                            (.impossible [(.order 4, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.impossible [(.order 1, 1), (.long 10, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.order 1, 1), (.long 18, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.order 1, 1), (.long 34, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.lower, 1), (.short 7, 1), (.long 18, 1), (.long 12, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 2), (.sumLower, 2), (.short 7, 2), (.long 12, 1), (.short 40, 4)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 2), (.order 4, 1), (.sumLower, 2), (.short 7, 2), (.short 48, 3)])
                                                                        (.leaf 12885099518))))))))))
                                                      (.impossible [(.lower, 1), (.short 7, 1), (.long 6, 1)]))
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.split 34
                                                            (.impossible [(.order 0, 1), (.long 33, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.split 36
                                                                  (.impossible [(.sumLower, 1), (.short 17, 1), (.short 10, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.upper, 1), (.sumLower, 1), (.short 7, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.sumLower, 3), (.short 7, 2), (.short 17, 1), (.short 18, 1), (.short 20, 1), (.short 40, 3)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 3), (.sumLower, 3), (.short 7, 4), (.long 33, 1), (.long 34, 1), (.long 36, 1), (.short 48, 6)])
                                                                        (.leaf 4296480766)))))
                                                                (.split 36
                                                                  (.impossible [(.short 18, 1), (.long 34, 1), (.long 20, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.short 7, 1), (.long 11, 1), (.long 20, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 1), (.sumLower, 3), (.short 7, 2), (.short 17, 1), (.short 18, 1), (.short 40, 4)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 3), (.sumLower, 3), (.short 7, 4), (.long 33, 1), (.long 34, 1), (.long 36, 1), (.short 48, 6)])
                                                                        (.leaf 4295432190))))))
                                                              (.split 20
                                                                (.impossible [(.order 3, 1), (.long 12, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.short 10, 1), (.long 34, 1), (.long 12, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.short 7, 1), (.long 19, 1), (.long 12, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 2, 1), (.order 4, 2), (.sumLower, 2), (.short 7, 2), (.long 12, 1), (.short 40, 4)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 3), (.sumLower, 3), (.short 7, 4), (.long 33, 1), (.long 34, 1), (.long 36, 1), (.short 48, 6)])
                                                                        (.leaf 4295428094))))))))
                                                          (.split 34
                                                            (.impossible [(.short 17, 1), (.long 33, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.order 1, 1), (.long 18, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.short 17, 1), (.long 33, 1), (.long 20, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.short 7, 1), (.long 13, 1), (.long 18, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.sumLower, 3), (.short 7, 4), (.long 11, 1), (.long 13, 1), (.short 17, 3), (.long 33, 2), (.short 40, 5)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 3), (.sumLower, 3), (.short 7, 4), (.long 33, 1), (.long 34, 1), (.long 36, 1), (.short 48, 6)])
                                                                        (.leaf 4295170046))))))
                                                              (.impossible [(.sumUpper, 1), (.long 33, 1), (.long 18, 1), (.long 12, 1)]))))
                                                        (.impossible [(.order 1, 1), (.order 3, 1), (.sumUpper, 1), (.long 33, 1), (.long 10, 2)]))
                                                      (.impossible [(.lower, 1), (.short 7, 1), (.long 6, 1)])))
                                                  (.split 33
                                                    (.impossible [(.order 4, 1), (.long 17, 1), (.short 33, 1)])
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.impossible [(.order 0, 1), (.long 17, 1), (.short 18, 1)])
                                                          (.split 34
                                                            (.impossible [(.order 4, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.order 1, 1), (.long 18, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.order 1, 1), (.long 34, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.short 7, 1), (.long 14, 1), (.long 17, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 4, 3), (.sumLower, 3), (.short 7, 5), (.long 11, 1), (.long 13, 1), (.long 14, 1), (.short 40, 6)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 3), (.sumLower, 3), (.short 7, 4), (.long 33, 1), (.long 34, 1), (.long 36, 1), (.short 48, 6)])
                                                                        (.leaf 4295038974))))))
                                                              (.impossible [(.sumUpper, 1), (.long 33, 1), (.long 18, 1), (.long 12, 1)]))))
                                                        (.impossible [(.order 1, 1), (.sumUpper, 1), (.short 9, 1), (.long 17, 1), (.long 33, 1), (.long 10, 2)]))
                                                      (.impossible [(.sumUpper, 2), (.short 7, 4), (.long 11, 1), (.long 13, 1), (.long 17, 2), (.long 33, 2), (.long 6, 5)]))))
                                                (.impossible [(.order 0, 2), (.order 1, 1), (.order 3, 2), (.order 4, 1), (.sumUpper, 1), (.long 9, 3)]))
                                              (.impossible [(.order 0, 3), (.sumUpper, 1), (.short 7, 5), (.long 11, 1), (.long 19, 1), (.long 35, 1), (.long 5, 6)]))
                                            (.impossible [(.order 0, 1), (.order 1, 2), (.short 7, 2), (.long 3, 3)])))))))))))))))))))))
    (.split 11
      (.impossible [(.order 2, 1), (.long 7, 1), (.short 11, 1)])
      (.split 19
        (.impossible [(.order 3, 1), (.long 11, 1), (.short 19, 1)])
        (.split 35
          (.impossible [(.order 4, 1), (.long 19, 1), (.short 35, 1)])
          (.split 13
            (.impossible [(.order 1, 1), (.long 11, 1), (.short 13, 1)])
            (.split 21
              (.impossible [(.lower, 1), (.upper, 1), (.order 1, 1), (.order 3, 1), (.sumLower, 1), (.short 21, 2)])
              (.split 37
                (.impossible [(.lower, 3), (.order 1, 3), (.order 3, 2), (.order 4, 4), (.sumLower, 2), (.long 7, 1), (.short 37, 6)])
                (.split 25
                  (.impossible [(.lower, 1), (.upper, 1), (.order 1, 1), (.order 2, 2), (.order 3, 1), (.sumLower, 1), (.short 25, 2)])
                  (.split 41
                    (.impossible [(.lower, 3), (.order 1, 2), (.order 2, 4), (.order 3, 1), (.order 4, 3), (.sumLower, 2), (.short 41, 5)])
                    (.split 49
                      (.impossible [(.lower, 3), (.order 1, 2), (.order 2, 4), (.order 3, 6), (.order 4, 3), (.sumLower, 2), (.short 49, 5)])
                      (.split 14
                        (.impossible [(.order 0, 1), (.long 13, 1), (.short 14, 1)])
                        (.split 22
                          (.impossible [(.upper, 3), (.order 0, 4), (.order 1, 2), (.order 3, 3), (.sumLower, 3), (.long 7, 1), (.short 22, 6)])
                          (.split 38
                            (.impossible [(.order 0, 2), (.order 1, 1), (.order 3, 1), (.order 4, 2), (.sumLower, 1), (.long 7, 1), (.short 38, 3)])
                            (.split 26
                              (.impossible [(.upper, 3), (.order 0, 3), (.order 1, 1), (.order 2, 4), (.order 3, 2), (.sumLower, 3), (.short 26, 5)])
                              (.split 42
                                (.impossible [(.order 0, 1), (.order 2, 1), (.order 4, 1), (.sumLower, 1), (.short 42, 2)])
                                (.split 50
                                  (.impossible [(.order 0, 1), (.order 2, 1), (.order 3, 2), (.order 4, 1), (.sumLower, 1), (.short 50, 2)])
                                  (.split 28
                                    (.impossible [(.upper, 3), (.order 0, 3), (.order 1, 6), (.order 2, 4), (.order 3, 2), (.sumLower, 3), (.short 28, 5)])
                                    (.split 44
                                      (.impossible [(.order 0, 1), (.order 1, 2), (.order 2, 1), (.order 4, 1), (.sumLower, 1), (.short 44, 2)])
                                      (.split 52
                                        (.impossible [(.order 0, 1), (.order 1, 2), (.order 2, 1), (.order 3, 2), (.order 4, 1), (.sumLower, 1), (.short 52, 2)])
                                        (.split 56
                                          (.impossible [(.order 0, 1), (.order 1, 2), (.order 2, 3), (.order 3, 2), (.order 4, 1), (.sumLower, 1), (.short 56, 2)])
                                          (.split 3
                                            (.split 5
                                              (.split 9
                                                (.split 17
                                                  (.split 33
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.split 34
                                                            (.split 12
                                                              (.impossible [(.sumLower, 1), (.short 33, 1), (.short 18, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.sumLower, 1), (.short 9, 1), (.short 34, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.sumLower, 1), (.short 17, 1), (.short 10, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.sumLower, 1), (.short 33, 1), (.short 6, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.sumLower, 1), (.short 5, 1), (.short 18, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.sumLower, 1), (.short 9, 1), (.short 6, 1), (.short 48, 1)])
                                                                        (.leaf 30065231742)))))))
                                                            (.split 12
                                                              (.impossible [(.sumLower, 1), (.short 33, 1), (.short 18, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.sumLower, 1), (.short 33, 1), (.short 10, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.short 10, 1), (.long 34, 1), (.long 12, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.sumLower, 1), (.short 33, 1), (.short 6, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.short 6, 1), (.long 34, 1), (.long 12, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.short 6, 1), (.long 34, 1), (.long 20, 1), (.short 48, 1)])
                                                                        (.leaf 12885362558))))))))
                                                          (.split 34
                                                            (.impossible [(.order 4, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.sumLower, 1), (.short 33, 1), (.short 10, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.sumLower, 1), (.short 17, 1), (.short 10, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.sumLower, 1), (.short 33, 1), (.short 6, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.sumLower, 1), (.short 17, 1), (.short 6, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.short 6, 1), (.long 34, 1), (.long 20, 1), (.short 48, 1)])
                                                                        (.leaf 12885104510))))))
                                                              (.split 20
                                                                (.impossible [(.short 10, 1), (.long 18, 1), (.long 12, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.short 10, 1), (.long 34, 1), (.long 12, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.short 6, 1), (.long 18, 1), (.long 12, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.short 6, 1), (.long 34, 1), (.long 12, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.short 6, 1), (.long 34, 1), (.long 20, 1), (.short 48, 1)])
                                                                        (.leaf 12885100414)))))))))
                                                        (.split 18
                                                          (.impossible [(.order 3, 1), (.long 10, 1), (.short 18, 1)])
                                                          (.split 34
                                                            (.impossible [(.order 4, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.impossible [(.order 1, 1), (.long 10, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.order 1, 1), (.long 18, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.order 1, 1), (.long 34, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.short 6, 1), (.long 18, 1), (.long 12, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.short 6, 1), (.long 34, 1), (.long 12, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.short 6, 1), (.long 34, 1), (.long 20, 1), (.short 48, 1)])
                                                                        (.leaf 12885099390))))))))))
                                                      (.split 10
                                                        (.impossible [(.order 2, 1), (.long 6, 1), (.short 10, 1)])
                                                        (.split 18
                                                          (.impossible [(.order 3, 1), (.long 10, 1), (.short 18, 1)])
                                                          (.split 34
                                                            (.impossible [(.order 4, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.impossible [(.order 1, 1), (.long 10, 1), (.short 12, 1)])
                                                              (.split 20
                                                                (.impossible [(.order 1, 1), (.long 18, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.order 1, 1), (.long 34, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.order 2, 1), (.long 20, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 4, 1), (.long 24, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.order 3, 1), (.long 40, 1), (.short 48, 1)])
                                                                        (.leaf 12885099326)))))))))))
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.split 34
                                                            (.impossible [(.order 0, 1), (.long 33, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.split 36
                                                                  (.impossible [(.sumLower, 1), (.short 17, 1), (.short 10, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.split 40
                                                                      (.impossible [(.sumLower, 1), (.short 3, 1), (.short 20, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.sumLower, 1), (.short 3, 1), (.short 12, 1), (.short 48, 1)])
                                                                        (.leaf 4313257854)))
                                                                    (.split 40
                                                                      (.impossible [(.short 17, 1), (.long 33, 1), (.long 24, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.short 9, 1), (.long 33, 1), (.long 24, 1), (.short 48, 1)])
                                                                        (.leaf 4296480638)))))
                                                                (.split 36
                                                                  (.impossible [(.short 18, 1), (.long 34, 1), (.long 20, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.order 2, 1), (.long 20, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.short 17, 1), (.long 33, 1), (.long 24, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.short 17, 1), (.long 33, 1), (.short 12, 1), (.long 20, 1), (.long 24, 1), (.short 48, 1)])
                                                                        (.leaf 4295432062))))))
                                                              (.split 20
                                                                (.impossible [(.order 3, 1), (.long 12, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.short 10, 1), (.long 34, 1), (.long 12, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.order 2, 1), (.long 20, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.short 5, 1), (.long 33, 1), (.long 12, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.short 5, 1), (.long 33, 1), (.long 20, 1), (.short 48, 1)])
                                                                        (.leaf 4295427966))))))))
                                                          (.split 34
                                                            (.impossible [(.short 17, 1), (.long 33, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.order 1, 1), (.long 18, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.short 17, 1), (.long 33, 1), (.long 20, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.order 2, 1), (.long 20, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.short 17, 1), (.long 33, 1), (.long 24, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.short 17, 1), (.long 33, 1), (.short 12, 1), (.long 20, 1), (.long 24, 1), (.short 48, 1)])
                                                                        (.leaf 4295169918))))))
                                                              (.impossible [(.sumUpper, 1), (.long 33, 1), (.long 18, 1), (.long 12, 1)]))))
                                                        (.impossible [(.order 1, 1), (.order 3, 1), (.sumUpper, 1), (.long 33, 1), (.long 10, 2)]))
                                                      (.impossible [(.order 1, 1), (.order 2, 2), (.order 3, 1), (.sumUpper, 1), (.long 33, 1), (.long 6, 2)])))
                                                  (.split 33
                                                    (.impossible [(.order 4, 1), (.long 17, 1), (.short 33, 1)])
                                                    (.split 6
                                                      (.split 10
                                                        (.split 18
                                                          (.impossible [(.order 0, 1), (.long 17, 1), (.short 18, 1)])
                                                          (.split 34
                                                            (.impossible [(.order 4, 1), (.long 18, 1), (.short 34, 1)])
                                                            (.split 12
                                                              (.split 20
                                                                (.impossible [(.order 1, 1), (.long 18, 1), (.short 20, 1)])
                                                                (.split 36
                                                                  (.impossible [(.order 1, 1), (.long 34, 1), (.short 36, 1)])
                                                                  (.split 24
                                                                    (.impossible [(.order 2, 1), (.long 20, 1), (.short 24, 1)])
                                                                    (.split 40
                                                                      (.impossible [(.order 4, 1), (.long 24, 1), (.short 40, 1)])
                                                                      (.split 48
                                                                        (.impossible [(.short 5, 1), (.long 33, 1), (.long 20, 1), (.short 48, 1)])
                                                                        (.leaf 4295038846))))))
                                                              (.impossible [(.sumUpper, 1), (.long 33, 1), (.long 18, 1), (.long 12, 1)]))))
                                                        (.impossible [(.order 1, 1), (.sumUpper, 1), (.short 9, 1), (.long 17, 1), (.long 33, 1), (.long 10, 2)]))
                                                      (.impossible [(.order 2, 1), (.sumUpper, 1), (.short 3, 1), (.long 17, 1), (.long 33, 1), (.long 6, 2)]))))
                                                (.impossible [(.order 0, 2), (.order 1, 1), (.order 3, 2), (.order 4, 1), (.sumUpper, 1), (.long 9, 3)]))
                                              (.impossible [(.order 0, 2), (.order 2, 3), (.order 3, 2), (.order 4, 1), (.sumUpper, 1), (.short 3, 1), (.long 5, 4)]))
                                            (.impossible [(.order 0, 2), (.order 1, 4), (.order 2, 3), (.order 3, 2), (.order 4, 1), (.sumUpper, 1), (.long 3, 3)])))))))))))))))))))))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
/-- Verifies the complete decision tree starting from the six-atom base inequalities. -/ private theorem sixDecisionTree_check : sixDecisionTree.check sixBaseBounds = true := by
  decide +kernel

/-- The closed six-atom region of every nonzero multiplier is one of the
29 labeled rows. Infeasible branches use non-strict inequalities. -/
theorem cubeRoot31_sixRows_exhaustive (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 6))} (hValid : short ∈ cubeRootBlockPatterns 6)
    {θ : Fin 6 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) (hCoeff : cubeRootPatternMultiplier short ≠ 0)
    (η : ℝ) : ∃ r ∈ cubeRoot31MarkRows 6, short = r.pattern 6 ∧
      cubeRootPatternMultiplier short = r.coefficient ∧ θ ∈ r.cell 5 p η := by
  obtain ⟨bits, hAccept, hPattern⟩ := sixDecisionTree.sound p hValid hθ sixBaseBounds
    (sixBaseBounds_hold p hθ) sixDecisionTree_check
  simp only [sixAccepted, Bool.or_eq_true, List.any_eq_true, beq_iff_eq, List.contains_iff_mem] at hAccept
  rcases hAccept with ⟨r, hr, hBits⟩ | hZero
  · have hAll : (cubeRoot31MarkRows 6).all (fun r => r.groupSizes == []) = true := by decide +kernel
    have hGroup := beq_iff_eq.mp (List.all_eq_true.mp hAll r hr)
    have hRow : short = r.pattern 6 := by
      rw [hPattern, ← hBits, sixPattern_eq_row r hGroup]
    refine ⟨r, hr, hRow, ?_, ?_⟩
    · rw [hRow, CubeRoot31MarkRow.six_multiplier hr]
    · rw [CubeRoot31MarkRow.cell, ite_eq_left hGroup, ← hRow]
      exact hθ
  · rw [hPattern] at hCoeff
    exact (hCoeff (sixZeroPatterns_multiplier bits hZero)).elim

/-- Closed-region coverage by the table extends through six atoms. -/
theorem cubeRoot31_rows_exhaustive_le_six (p : CubeRootParameters .saving31Over200) {k : ℕ} (hk : k + 1 ≤ 6)
    {short : Finset (Finset (Fin (k + 1)))} (hValid : short ∈ cubeRootBlockPatterns (k + 1))
    {θ : Fin (k + 1) → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) (hCoeff : cubeRootPatternMultiplier short ≠ 0)
    (η : ℝ) : ∃ r ∈ cubeRoot31MarkRows (k + 1), short = r.pattern (k + 1) ∧
      cubeRootPatternMultiplier short = r.coefficient ∧ θ ∈ r.cell k p η := by
  by_cases h : k + 1 ≤ 5
  · exact cubeRoot31_smallRows_exhaustive p h hValid hθ hCoeff η
  · have hk' : k = 5 := by omega
    subst k
    exact cubeRoot31_sixRows_exhaustive p hValid hθ hCoeff η

end LeanGoldbach
