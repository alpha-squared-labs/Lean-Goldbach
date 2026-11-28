/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkRegions

/-! Cancellation of an atom below the width of the deletion window. -/

noncomputable section

open Finset Set

namespace LeanGoldbach

section FinitePartitions

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
/-- Partitions of the coordinate labels remaining after one distinguished label is removed. -/
private abbrev DeletedPartition (i : ι) := Finpartition ((Finset.univ : Finset ι) \ {i})
/-- Every block of the reduced partition omits the distinguished label. -/
private theorem deletedPartition_notMem {i : ι} {Q : DeletedPartition i} {S : Finset ι}
    (hS : S ∈ Q.parts) : i ∉ S :=
  fun h => (Finset.mem_sdiff.mp (Q.le hS h)).2 (Finset.mem_singleton_self i)

omit [Fintype ι] in
/-- Removing a singleton disjoint from a block leaves that block unchanged. -/ private theorem sdiff_singleton_of_notMem {i : ι} {S : Finset ι} (h : i ∉ S) : S \ {i} = S := by
  rw [Finset.sdiff_singleton_eq_erase, Finset.erase_eq_of_notMem h]

omit [Fintype ι] in
/-- Removing the newly inserted label recovers the original block. -/ private theorem insert_sdiff_singleton {i : ι} {S : Finset ι} (h : i ∉ S) : insert i S \ {i} = S := by
  rw [Finset.insert_sdiff_of_mem S (Finset.mem_singleton_self i), sdiff_singleton_of_notMem h]
/-- An available block for insertion contains no copy of the removed label. -/
private theorem partitionChoice_notMem {i : ι} {Q : DeletedPartition i} {S : Finset ι}
    (h : S ∈ Q.parts ∨ S = ∅) : i ∉ S := by
  rcases h with h | rfl
  · exact deletedPartition_notMem h
  · exact Finset.notMem_empty i

/-- Reinsert the deleted atom in the selected block. The empty selection gives it its own block. -/
private def extendPartitionAt (i : ι) (Q : DeletedPartition i) (S : Finset ι) (hS : S ∈ Q.parts ∨ S = ∅) :
    Finpartition (Finset.univ : Finset ι) where
  parts := insert (insert i S) (Q.parts.erase S)
  supIndep := by
    refine (Q.supIndep.subset (Finset.erase_subset _ _)).insert ?_
    rw [Finset.disjoint_sup_right]
    intro T hT
    refine Finset.disjoint_left.mpr fun x hx hx' => ?_
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact deletedPartition_notMem (Finset.mem_of_mem_erase hT) hx'
    · rcases hS with hS | rfl
      · exact Finset.disjoint_left.mp (Q.disjoint hS (Finset.mem_of_mem_erase hT)
          (Finset.mem_erase.mp hT).1.symm) hx hx'
      · exact (Finset.notMem_empty _) hx
  sup_parts := by
    ext x
    simp only [Finset.mem_univ, iff_true]
    by_cases hx : x = i
    · subst x
      exact Finset.mem_sup.mpr ⟨insert i S, Finset.mem_insert_self _ _, Finset.mem_insert_self _ _⟩
    · have hx' : x ∈ (Finset.univ : Finset ι) \ {i} :=
        Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, Finset.notMem_singleton.mpr hx⟩
      obtain ⟨T, hT, hxT⟩ := Q.exists_mem hx'
      by_cases hTS : T = S
      · subst T
        exact Finset.mem_sup.mpr ⟨insert i S, Finset.mem_insert_self _ _, Finset.mem_insert_of_mem hxT⟩
      · exact Finset.mem_sup.mpr ⟨T, Finset.mem_insert_of_mem (Finset.mem_erase.mpr ⟨hTS, hT⟩), hxT⟩
  bot_notMem := by
    intro h
    change (∅ : Finset ι) ∈ insert (insert i S) (Q.parts.erase S) at h
    rcases Finset.mem_insert.mp h with he | h
    · exact (Finset.notMem_empty i) (he ▸ Finset.mem_insert_self i S)
    · exact Q.bot_notMem (Finset.mem_of_mem_erase h)
/-- Identifies the block containing the restored label in the extended partition. -/
private theorem extendPartitionAt_part (i : ι) (Q : DeletedPartition i) (S : Finset ι)
    (hS : S ∈ Q.parts ∨ S = ∅) : (extendPartitionAt i Q S hS).part i = insert i S :=
  (extendPartitionAt i Q S hS).part_eq_of_mem (Finset.mem_insert_self _ _) (Finset.mem_insert_self _ _)
/-- Deleting the restored label recovers the reduced partition. -/
private theorem extendPartitionAt_avoid (i : ι) (Q : DeletedPartition i) (S : Finset ι)
    (hS : S ∈ Q.parts ∨ S = ∅) : (extendPartitionAt i Q S hS).avoid {i} = Q := by
  apply Finpartition.ext
  ext T
  rw [Finpartition.mem_avoid]
  constructor
  · rintro ⟨D, hD, hNot, rfl⟩
    change D ∈ insert (insert i S) (Q.parts.erase S) at hD
    rcases Finset.mem_insert.mp hD with rfl | hD
    · rw [insert_sdiff_singleton (partitionChoice_notMem hS)]
      rcases hS with h | rfl
      · exact h
      · exact False.elim (hNot (by simp))
    · have hD' := Finset.mem_of_mem_erase hD
      rwa [sdiff_singleton_of_notMem (deletedPartition_notMem hD')]
  · intro hT
    have hNo : i ∉ T := deletedPartition_notMem hT
    have hOutside : ¬T ≤ {i} := by
      obtain ⟨x, hx⟩ := Q.nonempty_of_mem_parts hT
      intro h
      exact hNo ((Finset.mem_singleton.mp (h hx)) ▸ hx)
    by_cases hTS : T = S
    · subst T
      refine ⟨insert i S, Finset.mem_insert_self _ _, fun h => hOutside ?_, insert_sdiff_singleton hNo⟩
      exact (Finset.subset_insert i S).trans h
    · exact ⟨T, Finset.mem_insert_of_mem (Finset.mem_erase.mpr ⟨hTS, hT⟩), hOutside, sdiff_singleton_of_notMem hNo⟩
/-- The block chosen for insertion, with the empty set denoting a new singleton. -/
private def chosenBlock {i : ι} (Q : DeletedPartition i) : Option ↥Q.parts → Finset ι
  | none => ∅
  | some S => S.1
/-- An optional block choice selects either a genuine block or the empty set. -/
private theorem chosenBlock_mem_or_empty {i : ι} (Q : DeletedPartition i) (o : Option ↥Q.parts) :
    chosenBlock Q o ∈ Q.parts ∨ chosenBlock Q o = ∅ := by
  cases o with
  | none => exact Or.inr rfl
  | some S => exact Or.inl S.2
/-- Distinct insertion choices select distinct subsets. -/
private theorem chosenBlock_injective {i : ι} (Q : DeletedPartition i) : Function.Injective (chosenBlock Q) := by
  intro a b h
  cases a with
  | none =>
      cases b with
      | none => rfl
      | some B => exact False.elim (Q.ne_empty B.2 h.symm)
  | some A =>
      cases b with
      | none => exact False.elim (Q.ne_empty A.2 h)
      | some B => exact congrArg some (Subtype.ext h)
/-- After deletion, discarding the remainder of the affected block leaves exactly the unaffected blocks. -/
private theorem erase_avoid_parts (i : ι) (P : Finpartition (Finset.univ : Finset ι)) :
    (P.avoid {i}).parts.erase (P.part i \ {i}) = P.parts.erase (P.part i) := by
  have hPart : P.part i ∈ P.parts := P.part_mem.mpr (Finset.mem_univ i)
  ext T
  constructor
  · intro hT
    obtain ⟨hne, hm⟩ := Finset.mem_erase.mp hT
    obtain ⟨D, hD, _, rfl⟩ := (Finpartition.mem_avoid P).mp hm
    have hDP : D ≠ P.part i := fun h => hne (by rw [h])
    have hNo : i ∉ D := fun h => hDP (P.part_eq_of_mem hD h).symm
    rw [sdiff_singleton_of_notMem hNo]
    exact Finset.mem_erase.mpr ⟨hDP, hD⟩
  · intro hT
    obtain ⟨hne, hT⟩ := Finset.mem_erase.mp hT
    have hNo : i ∉ T := fun h => hne (P.part_eq_of_mem hT h).symm
    obtain ⟨x, hx⟩ := P.nonempty_of_mem_parts hT
    have hOutside : ¬ T ≤ {i} := fun h => hNo ((Finset.mem_singleton.mp (h hx)) ▸ hx)
    have hResidual : T ≠ P.part i \ {i} := by
      intro h
      have hx' : x ∈ P.part i := (Finset.mem_sdiff.mp (show x ∈ P.part i \ {i} from h ▸ hx)).1
      exact hne (P.eq_of_mem_parts hT hPart hx hx')
    exact Finset.mem_erase.mpr ⟨hResidual,
      (Finpartition.mem_avoid P).mpr ⟨T, hT, hOutside, sdiff_singleton_of_notMem hNo⟩⟩
/-- Reconstructs a full partition from a reduced partition and an optional insertion block. -/
private def extendPartitionChoice (i : ι) (q : Σ Q : DeletedPartition i, Option ↥Q.parts) :
    Finpartition (Finset.univ : Finset ι) :=
  extendPartitionAt i q.1 (chosenBlock q.1 q.2) (chosenBlock_mem_or_empty q.1 q.2)
/-- Such pairs of a reduced partition and an insertion choice parametrize all full partitions bijectively. -/
private theorem extendPartitionChoice_bijective (i : ι) : Function.Bijective (extendPartitionChoice i) := by
  constructor
  · rintro ⟨Q, a⟩ ⟨Q', b⟩ heq
    have hQ : Q = Q' := by
      simpa only [extendPartitionChoice, extendPartitionAt_avoid] using
        congrArg (fun P : Finpartition (Finset.univ : Finset ι) => P.avoid {i}) heq
    subst Q'
    have hBlock : insert i (chosenBlock Q a) = insert i (chosenBlock Q b) := by
      simpa only [extendPartitionChoice, extendPartitionAt_part] using
        congrArg (fun P : Finpartition (Finset.univ : Finset ι) => P.part i) heq
    have hChoose := congrArg (fun S : Finset ι => S \ {i}) hBlock
    simp only [insert_sdiff_singleton (partitionChoice_notMem (chosenBlock_mem_or_empty Q _))] at hChoose
    exact congrArg (Sigma.mk Q) (chosenBlock_injective Q hChoose)
  · intro P
    let Q := P.avoid {i}
    let S := P.part i \ {i}
    have hPart : P.part i ∈ P.parts := P.part_mem.mpr (Finset.mem_univ i)
    have hiPart : i ∈ P.part i := P.mem_part (Finset.mem_univ i)
    have hParts (o : Option ↥Q.parts) (ho : chosenBlock Q o = S) : extendPartitionChoice i ⟨Q, o⟩ = P := by
      apply Finpartition.ext
      change insert (insert i (chosenBlock Q o)) (Q.parts.erase (chosenBlock Q o)) = P.parts
      rw [ho]
      change insert (insert i (P.part i \ {i})) ((P.avoid {i}).parts.erase (P.part i \ {i})) = P.parts
      rw [Finset.insert_sdiff_self_of_mem hiPart, erase_avoid_parts, Finset.insert_erase hPart]
    by_cases hS : S = ∅
    · refine ⟨⟨Q, none⟩, hParts none ?_⟩
      exact hS.symm
    · have hm : S ∈ Q.parts := (Finpartition.mem_avoid P).mpr ⟨P.part i, hPart,
        fun h => hS (sdiff_eq_bot_iff.mpr h), rfl⟩
      refine ⟨⟨Q, some ⟨S, hm⟩⟩, hParts (some ⟨S, hm⟩) rfl⟩
/-- Signed factorial coefficient of a partition multiplied by the product of its block weights. -/
private def partitionTerm {s : Finset ι} (f : Finset ι → ℝ) (P : Finpartition s) : ℝ :=
  (-1 : ℝ) ^ (P.parts.card - 1) * ((P.parts.card - 1).factorial : ℝ) * ∏ S ∈ P.parts, f S
/-- Computes the partition term when the distinguished label is restored as a singleton. -/
private theorem partitionTerm_extend_none (i : ι) (Q : DeletedPartition i) (f : Finset ι → ℝ)
    (hSingleton : f {i} = 1) :
    partitionTerm f (extendPartitionChoice i ⟨Q, none⟩) =
      (-1 : ℝ) ^ Q.parts.card * (Q.parts.card.factorial : ℝ) * ∏ S ∈ Q.parts, f S := by
  have hNew : insert i ∅ ∉ Q.parts := fun h => deletedPartition_notMem h (Finset.mem_insert_self _ _)
  have hNew' : insert i ∅ ∉ Q.parts.erase ∅ := fun h => hNew (Finset.mem_of_mem_erase h)
  unfold partitionTerm extendPartitionChoice chosenBlock extendPartitionAt
  dsimp only
  rw [Finset.card_insert_of_notMem hNew', Finset.prod_insert hNew',
    Finset.erase_eq_of_notMem (show (∅ : Finset ι) ∉ Q.parts from Q.bot_notMem)]
  simp only [Nat.add_sub_cancel, Finset.insert_empty, hSingleton, one_mul]
/-- Under the block-weight assumptions inserting the label into an existing block preserves the term. -/
private theorem partitionTerm_extend_some (i : ι) (Q : DeletedPartition i) (f : Finset ι → ℝ)
    (A : ↥Q.parts) (hAttach : f (insert i A.1) = f A.1) :
    partitionTerm f (extendPartitionChoice i ⟨Q, some A⟩) = partitionTerm f Q := by
  have hNew : insert i A.1 ∉ Q.parts.erase A.1 := fun h =>
    deletedPartition_notMem (Finset.mem_of_mem_erase h) (Finset.mem_insert_self _ _)
  have hCard : 1 ≤ Q.parts.card := Finset.card_pos.mpr ⟨A.1, A.2⟩
  unfold partitionTerm extendPartitionChoice chosenBlock extendPartitionAt
  dsimp only
  rw [Finset.card_insert_of_notMem hNew, Finset.card_erase_of_mem A.2, Nat.sub_add_cancel hCard,
    Finset.prod_insert hNew, hAttach, Finset.mul_prod_erase _ f A.2]

/-- If an atom has singleton weight one and leaves all old block weights unchanged,
its singleton contribution cancels its insertions in the partition logarithm. -/
theorem partitionLog_cancel_atom (i : ι) (f : Finset ι → ℝ)
    (hOther : ((Finset.univ : Finset ι) \ {i}).Nonempty) (hSingleton : f {i} = 1)
    (hAttach : ∀ S ⊆ (Finset.univ : Finset ι) \ {i}, S.Nonempty → f (insert i S) = f S) :
    (∑ P : Finpartition (Finset.univ : Finset ι),
      (-1 : ℝ) ^ (P.parts.card - 1) * ((P.parts.card - 1).factorial : ℝ) * ∏ S ∈ P.parts, f S) = 0 := by
  classical
  change (∑ P : Finpartition (Finset.univ : Finset ι), partitionTerm f P) = 0
  let e : (Σ Q : DeletedPartition i, Option ↥Q.parts) ≃ Finpartition (Finset.univ : Finset ι) :=
    Equiv.ofBijective (extendPartitionChoice i) (extendPartitionChoice_bijective i)
  rw [← e.sum_comp (partitionTerm f), Fintype.sum_sigma]
  refine Finset.sum_eq_zero fun Q _ => ?_
  change (∑ o : Option ↥Q.parts, partitionTerm f (extendPartitionChoice i ⟨Q, o⟩)) = 0
  rw [Fintype.sum_option, partitionTerm_extend_none i Q f hSingleton]
  simp_rw [show ∀ A : ↥Q.parts, partitionTerm f (extendPartitionChoice i ⟨Q, some A⟩) = partitionTerm f Q from
    fun A => partitionTerm_extend_some i Q f A (hAttach A.1 (Q.le A.2) (Q.nonempty_of_mem_parts A.2))]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_coe, nsmul_eq_mul]
  have hPos : 0 < Q.parts.card := by
    obtain ⟨a, ha⟩ := hOther
    obtain ⟨T, hT, _⟩ := Q.exists_mem ha
    exact Finset.card_pos.mpr ⟨T, hT⟩
  have hFact : (Q.parts.card : ℝ) * ((Q.parts.card - 1).factorial : ℝ) = Q.parts.card.factorial := by
    exact_mod_cast Nat.mul_factorial_pred hPos.ne'
  have hSign : (-1 : ℝ) ^ Q.parts.card = - (-1 : ℝ) ^ (Q.parts.card - 1) := by
    calc
      _ = (-1 : ℝ) ^ ((Q.parts.card - 1) + 1) := by rw [Nat.sub_add_cancel hPos]
      _ = _ := by rw [pow_succ, mul_neg_one]
  unfold partitionTerm
  rw [hSign]
  linear_combination (∏ S ∈ Q.parts, f S) * (-1 : ℝ) ^ (Q.parts.card - 1) * hFact

end FinitePartitions

variable {c : CubeRootCase}
/-- A surviving block lies strictly on one side of the normalized window and has the corresponding cutoff value at the absolute scale. -/
theorem cubeRootSurvivingBlock_normalized_side (p : CubeRootParameters c) {k : ℕ}
    {absolute normalized : Fin k → ℝ} (hSurvive : cubeRootDeletionProduct p absolute ≠ 0)
    {S : Finset (Fin k)} (hS : S.Nonempty)
    (hClose : |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8) :
    (roughBlockScale normalized S < p.lower ∨ p.upper < roughBlockScale normalized S) ∧
    cubeRootBlockWindow p (roughBlockScale absolute S) = if roughBlockScale normalized S < p.lower then 1 else 0 := by
  have hWidth : 0 < p.width := by linarith only [p.width_bounds.1]
  have hWidth' : p.width = p.upper - p.lower := rfl
  obtain ⟨hLo, hHi⟩ := abs_le.mp hClose
  by_cases hShort : roughBlockScale absolute S < p.lower - p.gap / 8
  · have hNorm : roughBlockScale normalized S < p.lower := by linarith only [hShort, hLo]
    refine ⟨Or.inl hNorm, ?_⟩
    rw [ite_eq_left hNorm, cubeRootBlockWindow]
    exact Real.smoothTransition.one_of_one_le ((le_div_iff₀ (by linarith only [hWidth])).mpr
      (by linarith only [hShort, hWidth, p.gap_pos]))
  · have hLong : p.upper + p.gap / 8 < roughBlockScale absolute S :=
      lt_of_not_ge (fun h => hSurvive (cubeRootDeletionProduct_eq_zero p absolute S hS (le_of_not_gt hShort) h))
    have hNorm : p.upper < roughBlockScale normalized S := by linarith only [hLong, hHi]
    refine ⟨Or.inr hNorm, ?_⟩
    rw [ite_eq_right (by linarith only [hNorm, hWidth, hWidth'] : ¬ roughBlockScale normalized S < p.lower),
      cubeRootBlockWindow]
    exact Real.smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg
      (by linarith only [hLong, hWidth, hWidth', p.gap_pos]) (by linarith only [hWidth]))

/-- Every coordinate of a nonzero surviving tuple lies strictly between w and A. -/
theorem cubeRootSurvivingCoords_mem_Ioo (p : CubeRootParameters c) {k : ℕ}
    (absolute normalized : Fin k → ℝ) (hSurvive : cubeRootDeletionProduct p absolute ≠ 0)
    (hPartition : roughPartitionMultiplier absolute (cubeRootBlockWindow p) ≠ 0)
    (hClose : ∀ S : Finset (Fin k), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8)
    (hNonneg : ∀ i, 0 ≤ normalized i) (hSum : (∑ i, normalized i) = 1) :
    ∀ i, normalized i ∈ Set.Ioo p.width p.lower := by
  have hWidth' : p.width = p.upper - p.lower := rfl
  have hA : p.lower < 1 := by unfold CubeRootParameters.lower; linarith only [c.endpoint_bounds.2]
  have hWindow (S : Finset (Fin k)) (hS : S.Nonempty) :=
    cubeRootSurvivingBlock_normalized_side p hSurvive hS (hClose S hS)
  have hUpper (i : Fin k) : normalized i < p.lower := by
    by_contra! hLarge
    apply hPartition
    unfold roughPartitionMultiplier
    refine Finset.sum_eq_zero fun P _ => ?_
    obtain ⟨S, hSP, hiS⟩ := P.exists_mem (Finset.mem_univ i)
    have hShort : p.lower ≤ roughBlockScale normalized S := hLarge.trans
      (Finset.single_le_sum (fun j _ => hNonneg j) hiS)
    have hBlock := (hWindow S (P.nonempty_of_mem_parts hSP)).2
    rw [ite_eq_right (not_lt_of_ge hShort)] at hBlock
    rw [Finset.prod_eq_zero hSP hBlock, mul_zero]
  intro i
  refine ⟨?_, hUpper i⟩
  by_contra! hSmall
  apply hPartition
  have hOther : ((Finset.univ : Finset (Fin k)) \ {i}).Nonempty := by
    by_contra! hEmpty
    have hEq := (Finset.sum_sdiff (f := normalized) (Finset.subset_univ ({i} : Finset (Fin k)))).trans hSum
    rw [hEmpty, Finset.sum_empty, Finset.sum_singleton, zero_add] at hEq
    linarith only [hA, hUpper i, hEq]
  unfold roughPartitionMultiplier
  refine partitionLog_cancel_atom i (fun S => cubeRootBlockWindow p (roughBlockScale absolute S)) hOther ?_ ?_
  · have hSingle := (hWindow {i} (Finset.singleton_nonempty i)).2
    have hShort : roughBlockScale normalized {i} < p.lower := by
      simpa only [roughBlockScale, Finset.sum_singleton] using hUpper i
    simpa only [ite_eq_left hShort] using hSingle
  · intro S hS hS₀
    have hNo : i ∉ S := fun hi => (Finset.mem_sdiff.mp (hS hi)).2 (Finset.mem_singleton_self _)
    have hInsert : (insert i S).Nonempty := ⟨i, Finset.mem_insert_self _ _⟩
    have hScale : roughBlockScale normalized (insert i S) = normalized i + roughBlockScale normalized S :=
      Finset.sum_insert hNo
    have hShort : roughBlockScale normalized (insert i S) < p.lower ↔ roughBlockScale normalized S < p.lower := by
      constructor
      · intro h
        linarith only [hScale, h, hNonneg i]
      · intro h
        exact (hWindow (insert i S) hInsert).1.resolve_right (by
          linarith only [hScale, h, hSmall, hWidth'])
    simp only [(hWindow (insert i S) hInsert).2, (hWindow S hS₀).2, hShort]

/-- The logarithmic coordinates of a surviving tuple satisfy the simplex and both cutoffs. -/
theorem cubeRootActiveTuple_coordinates (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {k : ℕ} (t : Fin k → ℝ) {n : ℝ} (hProduct : (∏ i, t i) = n) (hn : 1 < n)
    (hPositive : ∀ i, 1 ≤ t i)
    (hScale : |Real.log n / Real.log x.X - 1| ≤ p.gap / 8)
    (hActive : 0 < cubeRootPartTupleWeight x p part t) :
    let absolute (i : Fin k) := roughAtomScale x (t i)
    let normalized (i : Fin k) := Real.log (t i) / Real.log n
    cubeRootDeletionProduct p absolute ≠ 0 ∧ (∑ i, normalized i) = 1 ∧
      (∀ S : Finset (Fin k), S.Nonempty → |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8) ∧
      ∀ i, normalized i ∈ Set.Ioo p.width p.lower := by
  intro absolute normalized
  have hLogN := Real.log_pos hn
  have hLogX : 0 < Real.log x.X := Real.log_pos (by linarith only [x.two_le])
  have hNonneg (i : Fin k) : 0 ≤ normalized i := div_nonneg (Real.log_nonneg (hPositive i)) hLogN.le
  have hSum : (∑ i, normalized i) = 1 := by
    dsimp only [normalized]
    rw [← Finset.sum_div, ← Real.log_prod (fun i _ => (zero_lt_one.trans_le (hPositive i)).ne'), hProduct,
      div_self hLogN.ne']
  have hAbsolute (i : Fin k) : absolute i = (Real.log n / Real.log x.X) * normalized i := by
    dsimp [absolute, normalized, roughAtomScale]
    field_simp [hLogN.ne', hLogX.ne']
  have hClose (S : Finset (Fin k)) (_ : S.Nonempty) :
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8 := by
    have hNorm₀ : 0 ≤ roughBlockScale normalized S := Finset.sum_nonneg (fun i _ => hNonneg i)
    have hNorm₁ : roughBlockScale normalized S ≤ 1 :=
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ S) (fun i _ _ => hNonneg i)).trans_eq hSum
    have hAbs : roughBlockScale absolute S = (Real.log n / Real.log x.X) * roughBlockScale normalized S := by
      unfold roughBlockScale
      simp only [hAbsolute, Finset.mul_sum]
    rw [hAbs, ← sub_one_mul, abs_mul, abs_of_nonneg hNorm₀]
    exact (mul_le_of_le_one_right (abs_nonneg _) hNorm₁).trans hScale
  have hSurvive : cubeRootDeletionProduct p absolute ≠ 0 := by
    by_contra h
    change cubeRootDeletionProduct p (fun i => roughAtomScale x (t i)) = 0 at h
    have h' : cubeRootPartTupleWeight x p part t = 0 := by simp [cubeRootPartTupleWeight, h]
    exact hActive.ne' h'
  have hPartition : roughPartitionMultiplier absolute (cubeRootBlockWindow p) ≠ 0 := by
    by_contra h
    have h' : cubeRootPartTupleWeight x p part t = 0 := by
      unfold cubeRootPartTupleWeight
      change Real.log _ * x.damping _ * roughProductWindow x _ *
        (cubeRootDeletionProduct p absolute * part.multiplier (roughPartitionMultiplier absolute (cubeRootBlockWindow p))) /
        (k.factorial : ℝ) = 0
      cases part <;> simp [h, RoughLogPart.multiplier]
    exact hActive.ne' h'
  exact ⟨hSurvive, hSum, hClose,
    cubeRootSurvivingCoords_mem_Ioo p absolute normalized hSurvive hPartition hClose hNonneg hSum⟩

/-- After taking logarithmic coordinates relative to the actual product, every nonzero
sign tuple belongs to one of the finite closed regions. -/
theorem cubeRootActiveTuple_closedRegion (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {k : ℕ} (t : Fin k → ℝ) {n : ℝ} (hProduct : (∏ i, t i) = n) (hn : 1 < n)
    (hPositive : ∀ i, 1 ≤ t i) (hOrder : Monotone t)
    (hScale : |Real.log n / Real.log x.X - 1| ≤ p.gap / 8)
    (hActive : 0 < cubeRootPartTupleWeight x p part t) :
    let normalized (i : Fin k) := Real.log (t i) / Real.log n
    ∃ short ∈ cubeRootBlockPatterns k, normalized ∈ cubeRootClosedRegion p short ∧
      roughPartitionMultiplier (fun i => roughAtomScale x (t i)) (cubeRootBlockWindow p) =
        (cubeRootPatternMultiplier short : ℝ) := by
  intro normalized
  let absolute (i : Fin k) := roughAtomScale x (t i)
  obtain ⟨hSurvive, hSum, hClose, hCoords⟩ := cubeRootActiveTuple_coordinates x p part t hProduct hn hPositive hScale hActive
  have hMonotone : Monotone normalized := fun i j hij => div_le_div_of_nonneg_right
    (Real.log_le_log (zero_lt_one.trans_le (hPositive i)) (hOrder hij)) (Real.log_pos hn).le
  exact cubeRootClosedRegion_cover_of_surviving p absolute normalized hSurvive hClose
    (fun i => Set.Ioo_subset_Icc_self (hCoords i))
    hMonotone hSum

/-- The central addend cutoff makes the logarithmic scales uniformly close at any fixed tolerance. -/
theorem eventually_cubeRootCentralLogScale_of_pos {ε : ℝ} (hε : 0 < ε) (hε' : ε < 1) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (n : ℝ), X₀ ≤ x.X → x.X / x.log ^ 8 ≤ n → n ≤ 2 * x.X →
      1 < n ∧ |Real.log n / Real.log x.X - 1| ≤ ε := by
  obtain ⟨Z, hZ, hPow⟩ := Scale.eventually_log_pow_le_rpow 8 ε hε
  obtain ⟨Y, hTwo⟩ := Filter.eventually_atTop.mp
    ((tendsto_rpow_atTop hε).eventually (Filter.eventually_ge_atTop (2 : ℝ)))
  refine ⟨max Z Y, hZ.trans (le_max_left _ _), ?_⟩
  intro x n hx hLo hHi
  have hx₁ : 1 < x.X := by linarith only [x.two_le]
  have hx₀ : 0 < x.X := zero_lt_one.trans hx₁
  have hLog₀ : 0 < Real.log x.X := Real.log_pos hx₁
  have hLog : 0 < x.log := Real.log_pos (by linarith only [x.two_le])
  have hBelow : x.X ^ (1 - ε) ≤ n := by
    rw [Real.rpow_sub hx₀, Real.rpow_one]
    exact (div_le_div_of_nonneg_left hx₀.le (pow_pos hLog 8) (hPow x ((le_max_left Z Y).trans hx))).trans hLo
  have hn : 1 < n := (Real.one_lt_rpow hx₁ (sub_pos.mpr hε')).trans_le hBelow
  have hAbove : n ≤ x.X ^ (1 + ε) := by
    rw [Real.rpow_add hx₀, Real.rpow_one, mul_comm x.X]
    exact hHi.trans (mul_le_mul_of_nonneg_right (hTwo x.X ((le_max_right Z Y).trans hx)) hx₀.le)
  have hLogLo := Real.log_le_log (Real.rpow_pos_of_pos hx₀ _) hBelow
  have hLogHi := Real.log_le_log (zero_lt_one.trans hn) hAbove
  rw [Real.log_rpow hx₀] at hLogLo hLogHi
  have hRatioLo := (le_div_iff₀ hLog₀).mpr hLogLo
  have hRatioHi := (div_le_iff₀ hLog₀).mpr hLogHi
  exact ⟨hn, abs_le.mpr ⟨by linarith only [hRatioLo], by linarith only [hRatioHi]⟩⟩
/-- On large central scales the logarithmic normalization differs from one by at most an eighth of the gap. -/
theorem eventually_cubeRootCentralLogScale (p : CubeRootParameters c) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (n : ℝ), X₀ ≤ x.X → x.X / x.log ^ 8 ≤ n → n ≤ 2 * x.X →
      1 < n ∧ |Real.log n / Real.log x.X - 1| ≤ p.gap / 8 :=
  eventually_cubeRootCentralLogScale_of_pos (div_pos p.gap_pos (by norm_num)) (by linarith only [p.gap_lt])

/-- An active ordered squarefree tuple in the central addend window has all exponents
one and lies in a closed mode of the genuine signed comparison. -/
theorem eventually_cubeRootSquarefreeTuples_regions (p : CubeRootParameters c) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (n : ℕ), X₀ ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → Squarefree n → ∀ {k : ℕ} {j a : Fin k → ℕ},
      j ∈ roughExponents k groupedMaxAtoms → a ∈ roughAtomTuples x j n → Monotone a →
      ∀ part : RoughLogPart, 0 < cubeRootPartTupleWeight x p part (fun i => (a i ^ j i : ℕ)) →
      (∀ i, j i = 1) ∧ Function.Injective a ∧
      ∃ short ∈ cubeRootBlockPatterns k,
        (fun i => Real.log (a i) / Real.log n) ∈ cubeRootClosedRegion p short ∧
        roughPartitionMultiplier (fun i => roughAtomScale x (a i)) (cubeRootBlockWindow p) =
          (cubeRootPatternMultiplier short : ℝ) := by
  obtain ⟨X₀, hX₀, hLog⟩ := eventually_cubeRootCentralLogScale p
  refine ⟨X₀, hX₀, ?_⟩
  intro x n hx hlo hhi hsquare k j a hj ha hOrder part hActive
  obtain ⟨hn, hRatio⟩ := hLog x n hx hlo hhi
  have hPrime (i : Fin k) : (a i).Prime :=
    (Finset.mem_filter.mp (Fintype.mem_piFinset.mp (Finset.mem_filter.mp ha).1 i)).2
  have hProd : (∏ i, a i ^ j i) = n := (Finset.mem_filter.mp ha).2
  rw [Nat.squarefree_iff_prime_squarefree] at hsquare
  have hJ (i : Fin k) : j i = 1 := by
    have h₁ : 1 ≤ j i := (Finset.mem_Icc.mp (Fintype.mem_piFinset.mp (Finset.mem_filter.mp hj).1 i)).1
    by_contra h
    have h₂ : 2 ≤ j i := by omega
    have hDiv : a i ^ 2 ∣ n := (pow_dvd_pow _ h₂).trans
      (hProd ▸ Finset.dvd_prod_of_mem (fun t => a t ^ j t) (Finset.mem_univ i))
    exact hsquare (a i) (hPrime i) (by simpa only [pow_two] using hDiv)
  have hProd' : (∏ i, a i) = n := by simpa only [hJ, pow_one] using hProd
  refine ⟨hJ, ?_, ?_⟩
  · intro i i' heq
    by_contra hne
    have hDiv : a i * a i ∣ n := by
      rw [← hProd']
      have h := Finset.prod_dvd_prod_of_subset {i, i'} Finset.univ a (Finset.subset_univ _)
      rwa [Finset.prod_pair hne, ← heq] at h
    exact hsquare (a i) (hPrime i) hDiv
  · exact cubeRootActiveTuple_closedRegion x p part (fun i => (a i : ℝ))
      (by exact_mod_cast hProd') hn (fun i => by exact_mod_cast (hPrime i).one_lt.le)
      (fun _ _ hij => Nat.cast_le.mpr (hOrder hij)) hRatio (by simpa only [hJ, pow_one] using hActive)

end LeanGoldbach
