/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGroupComposition
import LeanGoldbach.CubeRootGroupLogRecurrence
import LeanGoldbach.CubeRootLargeRegions

/-! Verification of closed-region trees whose coordinates are group means. -/

noncomputable section

open Finset LeanGoldbach.CubeRootMeanInequalities

namespace LeanGoldbach.CubeRootGroupedRegionCertificate
/-- Total size of the subset encoded by a group-count key. -/
private def keyCard {g : ℕ} (sizes : Fin (g + 1) → ℕ) (key : ℕ) : ℕ :=
  ∑ i, cubeRootGroupCountDigit sizes key i
/-- Tests whether a group-count key represents a nonempty subset. -/
private def isKey {g : ℕ} (sizes : Fin (g + 1) → ℕ) (key : ℕ) : Bool :=
  decide (0 < keyCard sizes key)
/-- Checks that the active leaf constraints certify every block sign not determined by its cardinality. -/
private def checkLeafSigns {g : ℕ} (arity : ℕ) (sizes : Fin (g + 1) → ℕ) (active bits : ℕ) : Bool :=
  (List.range (cubeRootGroupKeyLimit sizes)).all fun key =>
    let n := keyCard sizes key
    if 2 ≤ n ∧ n ≤ min (arity - 3) 8 then
      active.testBit (if bits.testBit key then shortRow g key else longRow g key)
    else bits.testBit key == decide (n = 1)
/-- Validates the grouped tree, including the nine-label key and its leaf outcomes. -/
def check (arity : ℕ) (sizes : List ℕ) (nineKey : ℕ) (accept : ℕ → Bool)
    (tree : ClosedRegionDecisionTree) : Bool :=
  match sizes with
  | [] => false
  | head :: tail =>
    let sizes := (head :: tail).get
    let g := tail.length
    let f := ofGroupSizes sizes
    (keyCard sizes nineKey == 9) &&
      tree.check f.inequalities (shortRow g) (longRow g) (isKey sizes)
        (fun active bits => checkLeafSigns arity sizes active bits && accept bits)
        (ClosedRegionDecisionTree.addBound (base g) (longRow g nineKey))
/-- The short and long endpoints at the 31/200 saving are 31/100 and 69/200. -/
private theorem endpoints (p : CubeRootParameters .saving31Over200) :
    p.lower = (31 : ℝ) / 100 ∧ p.upper = (69 : ℝ) / 200 := by
  norm_num [CubeRootParameters.lower, CubeRootParameters.upper, CubeRootCase.endpoint]
/-- A singleton block is classified short on the admissible grouped region. -/
private theorem singleton_short (p : CubeRootParameters .saving31Over200)
    {k : ℕ} {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    {S : Finset (Fin k)} (hS : S.card = 1) : S ∈ short := by
  obtain ⟨a, rfl⟩ := card_eq_one.mp hS
  by_contra h
  have hSide := hθ.2.2.2 {a} (mem_cubeRootNonemptyBlocks.mpr (singleton_nonempty a))
  rw [ite_eq_right h] at hSide
  simp only [roughBlockScale, sum_singleton] at hSide
  linarith only [hSide, (hθ.1 a).2, (endpoints p).1, (endpoints p).2]
/-- A block of nine labels cannot be classified short. -/
private theorem nine_not_short (p : CubeRootParameters .saving31Over200)
    {k : ℕ} {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    {S : Finset (Fin k)} (hS : 9 ≤ S.card) : S ∉ short := by
  intro h
  have hSide := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr (card_pos.mp (by omega)))
  rw [ite_eq_left h] at hSide
  have hLong := cubeRoot31_block_lower_of_card p hθ 1 S (by omega)
  rw [Nat.cast_one, one_mul] at hLong
  linarith only [hSide, hLong, (endpoints p).1, (endpoints p).2]
/-- A block containing all but at most the indicated number of labels cannot be short. -/
private theorem nearlyFull_not_short (p : CubeRootParameters .saving31Over200)
    {k : ℕ} {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    {S : Finset (Fin k)} (hS : S.Nonempty) (hCard : k - 3 < S.card) : S ∉ short := by
  let T := univ \ S
  have hT : T.card ≤ 2 := by
    change (univ \ S).card ≤ 2
    rw [card_sdiff_of_subset (subset_univ S), card_univ, Fintype.card_fin]
    omega
  have hBound : roughBlockScale θ T ≤ (T.card : ℝ) * p.lower := by
    simpa only [roughBlockScale, sum_const, nsmul_eq_mul] using
      sum_le_sum (s := T) (fun a _ => (hθ.1 a).2)
  have hMax : (T.card : ℝ) * p.lower ≤ 2 * p.lower :=
    mul_le_mul_of_nonneg_right (by exact_mod_cast hT) (by rw [(endpoints p).1]; norm_num)
  have hSum : roughBlockScale θ T + roughBlockScale θ S = 1 :=
    (Finset.sum_sdiff (subset_univ S)).trans hθ.2.2.1
  intro h
  have hSide := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
  rw [ite_eq_left h] at hSide
  linarith only [hSide, hSum, hBound, hMax, (endpoints p).1]
/-- The checked leaf flags agree with short-block membership for every labelled selection. -/
private theorem leafSigns_sound {k g : ℕ} (p : CubeRootParameters .saving31Over200)
    (sizes : Fin (g + 1) → ℕ) (index : Fin k → Fin (g + 1))
    (hCapacity : ∀ i, cubeRootGroupCounts index univ i = sizes i)
    {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    (μ : Fin (g + 1) → ℝ)
    (hBlock : ∀ S : Finset (Fin k), S.Nonempty → ∀ key,
      cubeRootGroupCountDigit sizes key = cubeRootGroupCounts index S →
        (ofGroupSizes sizes).inequalities.Holds 200 μ (if S ∈ short then shortRow g key else longRow g key))
    (active bits : ℕ)
    (hActive : ∀ r, active.testBit r = true → (ofGroupSizes sizes).inequalities.Holds 200 μ r)
    (hCheck : checkLeafSigns k sizes active bits = true) (S : Finset (Fin k)) (hS : S.Nonempty) :
    S ∈ short ↔ bits.testBit (cubeRootGroupCountCode sizes (cubeRootGroupCounts index S)) = true := by
  let key := cubeRootGroupCountCode sizes (cubeRootGroupCounts index S)
  have hlo (i) := (cubeRootGroupCounts_le index (subset_univ S) i).trans_eq (hCapacity i)
  have hKey := cubeRootGroupCountCode_lt sizes (cubeRootGroupCounts index S) hlo
  have hDigits : cubeRootGroupCountDigit sizes key = cubeRootGroupCounts index S :=
    funext (cubeRootGroupCountDigit_code sizes _ hlo)
  have hCard : keyCard sizes key = S.card := by
    rw [keyCard, hDigits, sum_cubeRootGroupCounts]
  have hSeen := List.all_eq_true.mp hCheck key (List.mem_range.mpr hKey)
  change S ∈ short ↔ bits.testBit key = true
  by_cases hRelevant : 2 ≤ S.card ∧ S.card ≤ min (k - 3) 8
  · have hActual := hBlock S hS key hDigits
    simp only [hCard, ite_eq_left hRelevant] at hSeen
    by_cases hShort : S ∈ short <;> by_cases hBit : bits.testBit key = true
    · exact iff_of_true hShort hBit
    · rw [ite_eq_left hShort] at hActual
      rw [ite_eq_right hBit] at hSeen
      have hSmall := ((ofGroupSizes sizes).shortRow_iff μ key).mp hActual
      have hLarge := ((ofGroupSizes sizes).longRow_iff μ key).mp (hActive _ hSeen)
      linarith only [hSmall, hLarge]
    · rw [ite_eq_right hShort] at hActual
      rw [ite_eq_left hBit] at hSeen
      have hSmall := ((ofGroupSizes sizes).shortRow_iff μ key).mp (hActive _ hSeen)
      have hLarge := ((ofGroupSizes sizes).longRow_iff μ key).mp hActual
      linarith only [hSmall, hLarge]
    · exact iff_of_false hShort hBit
  · simp only [hCard, ite_eq_right hRelevant, beq_iff_eq] at hSeen
    rw [hSeen, decide_eq_true_eq]
    by_cases hOne : S.card = 1
    · exact iff_of_true (singleton_short p hθ hOne) hOne
    · have hPos := card_pos.mpr hS
      have hLong : 9 ≤ S.card ∨ k - 3 < S.card := by omega
      exact iff_of_false (hLong.elim (nine_not_short p hθ) (nearlyFull_not_short p hθ hS)) hOne

/-- A checked grouped tree covers every closed tuple with the given consecutive
capacities and describes each of its nonempty blocks by the stored bits. -/
theorem exists_pattern_of_check {k : ℕ} (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin (k + 1)))} {θ : Fin (k + 1) → ℝ} {threshold : ℝ}
    (hθ : θ ∈ cubeRootClosedRegion p short)
    (hGap : ∀ a b, cubeRootCoordinateGroup threshold θ a < cubeRootCoordinateGroup threshold θ b →
      p.width + θ a ≤ θ b)
    (hMean : cubeRootGroupMean (cubeRootCoordinateGroup threshold θ) θ ∈ cubeRootClosedRegion p short)
    (nineKey : ℕ) (accept : ℕ → Bool) (tree : ClosedRegionDecisionTree)
    (hCheck : check (k + 1) (cubeRootGapComposition threshold θ).blocks nineKey accept tree = true) :
    ∃ bits, accept bits = true ∧ ∀ S : Finset (Fin (k + 1)), S.Nonempty →
      (S ∈ short ↔ bits.testBit (cubeRootGroupCountCode (cubeRootGapComposition threshold θ).blocksFun
        (cubeRootGroupCounts (cubeRootGapComposition threshold θ).index S)) = true) := by
  let c := cubeRootGapComposition threshold θ
  change check (k + 1) c.blocks nineKey accept tree = true at hCheck
  cases hs : c.blocks with
  | nil => simp [hs, check] at hCheck
  | cons head tail =>
    let g := tail.length
    let sizes : Fin (g + 1) → ℕ := (head :: tail).get
    let f := ofGroupSizes sizes
    have hDim : c.length = g + 1 := (congrArg List.length hs)
    let group := cubeRootCoordinateGroup threshold θ
    let index (a : Fin (k + 1)) := Fin.cast hDim (c.index a)
    let rep (i : Fin (g + 1)) := cubeRootCompositionRepresentative c (Fin.cast hDim.symm i)
    let μ (i : Fin (g + 1)) := cubeRootGroupMean group θ (rep i)
    have hRep (a : Fin (k + 1)) : group (rep (index a)) = group a := by
      apply (cubeRootGapComposition_index_eq threshold θ _ _).mp
      change c.index (rep (index a)) = c.index a
      simp [rep, index]
    have hSize (i : Fin (g + 1)) : sizes i = c.blocksFun (Fin.cast hDim.symm i) := by
      exact (List.getElem_of_eq hs (Fin.cast hDim.symm i).isLt).symm
    have hFiber (S : Finset (Fin (k + 1))) (i : Fin (g + 1)) : cubeRootGroupCounts index S i =
        cubeRootGroupCounts c.index S (Fin.cast hDim.symm i) := by
      unfold cubeRootGroupCounts
      congr 1
    have hCap (i) : cubeRootGroupCounts index univ i = sizes i := by
      rw [hFiber, cubeRootGroupCounts_composition_univ, hSize]
    have hBase (r) (hr : (base g).testBit r = true) : f.inequalities.Holds 200 μ r := by
      refine f.base_holds_for_groupMean p group index rep hRep θ hMean (fun i => (hCap i).symm) ?_ hr
      intro i a b ha hb
      have hlt : c.index (rep i.castSucc) < c.index (rep i.succ) := by
        simp [rep]
      have hGap' := hGap a b (by
        change group a < group b
        rw [ha, hb]
        exact (cubeRootGapComposition_index_lt threshold θ _ _).mp hlt)
      simpa only [f, ofGroupSizes, Nat.cast_ofNat, show p.width = 7 / 200 by
        norm_num [CubeRootParameters.width, CubeRootParameters.lower, CubeRootParameters.upper, CubeRootCase.endpoint]]
        using hGap'
    have hBlock (S : Finset (Fin (k + 1))) (hS : S.Nonempty) (key)
        (hCount : cubeRootGroupCountDigit sizes key = cubeRootGroupCounts index S) :
        f.inequalities.Holds 200 μ (if S ∈ short then shortRow g key else longRow g key) :=
      f.blockRow_holds_for_groupMean p group index rep hRep θ hMean hS key (congrFun hCount)
    have hSelect (key : ℕ) : ∃ S : Finset (Fin (k + 1)),
        cubeRootGroupCounts index S = cubeRootGroupCountDigit sizes key ∧ S.card = keyCard sizes key := by
      obtain ⟨S, _, hCount⟩ := exists_cubeRootGroupCounts_eq index univ (cubeRootGroupCountDigit sizes key)
        (fun i => (cubeRootGroupCountDigit_le sizes key i).trans_eq (hCap i).symm)
      exact ⟨S, hCount, by rw [keyCard, ← hCount, sum_cubeRootGroupCounts]⟩
    have hSplit (key : ℕ) (hKey : isKey sizes key = true) :
        f.inequalities.Holds 200 μ (shortRow g key) ∨ f.inequalities.Holds 200 μ (longRow g key) := by
      obtain ⟨S, hCount, hCard⟩ := hSelect key
      have hS : S.Nonempty := card_pos.mp (hCard ▸ decide_eq_true_eq.mp hKey)
      have h := hBlock S hS key hCount.symm
      split_ifs at h
      · exact Or.inl h
      · exact Or.inr h
    simp only [hs, check, Bool.and_eq_true, beq_iff_eq] at hCheck
    have hNine : f.inequalities.Holds 200 μ (longRow g nineKey) := by
      obtain ⟨S, hCount, hCard⟩ := hSelect nineKey
      have hSize : S.card = 9 := hCard.trans hCheck.1
      have hLong := nine_not_short p hθ (show 9 ≤ S.card from hSize.ge)
      simpa only [ite_eq_right hLong] using hBlock S (card_pos.mp (by omega)) nineKey hCount.symm
    have hActive (r) (hr : (ClosedRegionDecisionTree.addBound (base g) (longRow g nineKey)).testBit r = true) :
        f.inequalities.Holds 200 μ r := by
      rcases (ClosedRegionDecisionTree.testBit_addBound _ _ _).mp hr with h | rfl
      · exact hBase r h
      · exact hNine
    refine ClosedRegionDecisionTree.sound f.inequalities (by norm_num : (0 : ℝ) < 200) μ
      (shortRow g) (longRow g) (isKey sizes) (fun active bits => checkLeafSigns (k + 1) sizes active bits && accept bits)
      hSplit ?_ tree _ hActive hCheck.2
    intro active bits hActive hLeaf
    simp only [Bool.and_eq_true] at hLeaf
    obtain ⟨hSigns, hAccept⟩ := hLeaf
    refine ⟨bits, hAccept, fun S hS => ?_⟩
    have hCode : cubeRootGroupCountCode sizes (cubeRootGroupCounts index S) =
        cubeRootGroupCountCode c.blocksFun (cubeRootGroupCounts c.index S) := by
      rw [funext hSize, funext (hFiber S)]
      exact cubeRootGroupCountCode_cast hDim _ _
    rw [← hCode]
    exact leafSigns_sound p sizes index hCap hθ μ hBlock active bits hActive hSigns S hS

/-- A retained tree leaf and its table of partition-logarithm values. -/
structure LogTable where
  bits : ℕ
  coefficient : ℤ
  keys : List ℕ
  width : ℕ
  packed : ℕ
/-- Signed entry of the packed group-log table at a key. -/
def LogTable.value (entry : LogTable) : ℕ → ℤ :=
  cubeRootPackedGroupLogValue entry.width entry.packed

/-- A certificate for all closed points with the specified group sizes. -/
structure Certificate where
  sizes : List ℕ
  nineKey : ℕ
  tree : ClosedRegionDecisionTree
  tables : List LogTable
/-- Tests whether a stored row matches the group sizes, short flags and signed coefficient of a table entry. -/
private def matchRow (sizes : List ℕ) (entry : LogTable) (r : CubeRoot31MarkRow) : Bool :=
  (r.groupSizes == sizes) && (r.shortBits == entry.bits) && (r.coefficient == entry.coefficient)
/-- Checks the grouped tree and its logarithm tables against the available rows. -/
def Certificate.check (cert : Certificate) (arity : ℕ) : Bool :=
  CubeRootGroupedRegionCertificate.check arity cert.sizes cert.nineKey
    (fun bits => cert.tables.any fun entry => entry.bits == bits) cert.tree &&
    cert.tables.all (fun entry =>
      checkCubeRootGroupLogTable cert.sizes entry.bits entry.keys entry.value entry.coefficient &&
        ((entry.coefficient == 0) || (cubeRoot31MarkRows arity).any (matchRow cert.sizes entry)))

/-- Verify all possible group-size lists and their row certificates at an arity. -/
def checkLayer (arity : ℕ) (certs : List Certificate) : Bool :=
  (cubeRootGroupSizeCandidates arity 1 28 arity).all (fun sizes => certs.any fun cert => cert.sizes == sizes) &&
    certs.all (fun cert => cert.check arity)

/-- The checked grouped layer covers all its nonzero closed patterns with the
correct signed multiplier and the closed row cut conditions. -/
theorem rows_exhaustive_of_checkLayer {k : ℕ} (p : CubeRootParameters .saving31Over200)
    (certs : List Certificate) (hCheck : checkLayer (k + 1) certs = true)
    {short : Finset (Finset (Fin (k + 1)))} (hValid : short ∈ cubeRootBlockPatterns (k + 1))
    {θ : Fin (k + 1) → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) (hCoeff : cubeRootPatternMultiplier short ≠ 0) :
    ∃ r ∈ cubeRoot31MarkRows (k + 1), short = r.pattern (k + 1) ∧
      r.coefficient = cubeRootPatternMultiplier short ∧ θ ∈ r.cell k p 0 := by
  obtain ⟨threshold, _, hCut, hGap, _, hMean⟩ := exists_cubeRootClosedGroupMean p hθ
  let c := cubeRootGapComposition threshold θ
  have hW := cubeRootComposition_weight_le c p hθ (fun a b h =>
    hGap a b ((cubeRootGapComposition_index_lt threshold θ a b).mp h))
  have hPossible := mem_cubeRootGroupSizeCandidates c.blocks 1 28 (k + 1) c.length_le
    (fun _ hs => c.blocks_pos hs) hW
  rw [c.blocks_sum] at hPossible
  simp only [checkLayer, Bool.and_eq_true, List.all_eq_true, List.any_eq_true, beq_iff_eq] at hCheck
  obtain ⟨cert, hCert, hSizes⟩ := hCheck.1 c.blocks hPossible
  have hCertCheck := hCheck.2 cert hCert
  simp only [Certificate.check, Bool.and_eq_true, List.all_eq_true] at hCertCheck
  have hTree := hCertCheck.1
  rw [hSizes] at hTree
  obtain ⟨bits, hEntry, hPattern⟩ := exists_pattern_of_check p hθ hGap hMean _ _ _ hTree
  obtain ⟨entry, hEntry, hBits⟩ := List.any_eq_true.mp hEntry
  have hEntryCheck := hCertCheck.2 entry hEntry
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.any_eq_true, matchRow] at hEntryCheck
  have hLog := hEntryCheck.1
  rw [hSizes] at hLog
  have hTag (S : Finset (Fin (k + 1))) : S ∈ short ↔ 0 < S.card ∧
      entry.bits.testBit (cubeRootGroupCountCode c.blocksFun (cubeRootGroupCounts c.index S)) = true := by
    by_cases hS : S.Nonempty
    · simpa only [card_pos.mpr hS, true_and, beq_iff_eq.mp hBits] using hPattern S hS
    · have hNo : S ∉ short := fun h => hS (mem_cubeRootNonemptyBlocks.mp (mem_powerset.mp hValid h))
      simp only [hNo, card_pos, hS, false_and]
  have hMultiplier : cubeRootPatternMultiplier short = entry.coefficient := by
    have hLog' := partitionLogCoefficient_eq_of_checkCubeRootGroupLogTable c.blocks c.index
      (funext (cubeRootGroupCounts_composition_univ c)) (Nat.succ_pos _) hLog
    change partitionLogCoefficient (fun S => if S ∈ short then 1 else 0) (univ : Finset (Fin (k + 1))) = _
    have hWeight (S : Finset (Fin (k + 1))) : (if S ∈ short then 1 else 0 : ℤ) =
        cubeRootGroupedBlockWeight c.blocksFun entry.bits (cubeRootGroupCounts c.index S) := by
      simp only [cubeRootGroupedBlockWeight, sum_cubeRootGroupCounts, ← hTag S]
    simp_rw [hWeight]
    exact hLog'
  rcases hEntryCheck.2 with hZero | ⟨r, hr, ⟨hGroup, hShort⟩, hMult⟩
  · exact (hCoeff (hMultiplier.trans hZero)).elim
  · have hGroupC : r.groupSizes = c.blocks := hGroup.trans hSizes
    have hRow : short = r.pattern (k + 1) := by
      ext S
      rw [hTag]
      simp only [CubeRoot31MarkRow.pattern, mem_filter, mem_cubeRootNonemptyBlocks, CubeRoot31MarkRow.shortBlock,
        hShort, cubeRootGroupBlockCode (Nat.succ_pos _) c r hGroupC S, card_pos]
    exact ⟨r, hr, hRow, hMult.trans hMultiplier.symm,
      cubeRootGapComposition_mem_cell p r hGroupC hCut (hRow ▸ hθ)⟩

end LeanGoldbach.CubeRootGroupedRegionCertificate
