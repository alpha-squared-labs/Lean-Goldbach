/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootDeletionSampling
import LeanGoldbach.CubeRootPartitionRecurrence

/-! Regrouping the long-block omission by one distinguished rough block. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Reindexes a marked-subset sum by first choosing its distinguished element and then its other members. -/
private theorem sum_marked_subset {ι R : Type*} [DecidableEq ι] [AddCommMonoid R] (I : Finset ι)
    (F : Finset ι → ι → R) :
    (∑ J ∈ I.powerset.erase ∅, ∑ i ∈ J, F J i) =
      ∑ i ∈ I, ∑ J ∈ (I.erase i).powerset, F (insert i J) i := by
  rw [Finset.sum_sigma' _ _ F, Finset.sum_sigma' _ _ (fun i J => F (insert i J) i)]
  refine Finset.sum_bij' (fun a _ => ⟨a.2, a.1.erase a.2⟩) (fun a _ => ⟨insert a.1 a.2, a.1⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨J, i⟩ ht
    obtain ⟨hJ, hi⟩ := mem_sigma.mp ht
    have hSub := mem_powerset.mp (mem_of_mem_erase hJ)
    exact mem_sigma.mpr ⟨hSub hi, mem_powerset.mpr (Finset.erase_subset_erase _ hSub)⟩
  · rintro ⟨i, J⟩ ht
    obtain ⟨hi, hJ⟩ := mem_sigma.mp ht
    have hSub := mem_powerset.mp hJ
    have hi' := mem_insert_self i J
    exact mem_sigma.mpr ⟨mem_erase.mpr ⟨(show (insert i J).Nonempty from ⟨i, hi'⟩).ne_empty,
      mem_powerset.mpr (Finset.insert_subset hi (hSub.trans (Finset.erase_subset _ _)))⟩, hi'⟩
  · rintro ⟨J, i⟩ ht
    rw [Finset.insert_erase (mem_sigma.mp ht).2]
  · rintro ⟨i, J⟩ ht
    have hi : i ∉ J := fun hi => (mem_erase.mp (mem_powerset.mp (mem_sigma.mp ht).2 hi)).1 rfl
    rw [Finset.erase_insert hi]
  · rintro ⟨J, i⟩ ht
    rw [Finset.insert_erase (mem_sigma.mp ht).2]

/-- Allocate each inclusion–exclusion monomial equally among its participating
blocks. The remainder of each term uses only the other blocks. -/
theorem one_sub_prod_one_sub_eq_distinguished {ι : Type*} [DecidableEq ι] (I : Finset ι) (f : ι → ℝ) :
    1 - ∏ i ∈ I, (1 - f i) = ∑ i ∈ I, f i *
      ∑ J ∈ (I.erase i).powerset, ((-1 : ℝ) ^ J.card / (J.card + 1 : ℝ)) * ∏ j ∈ J, f j := by
  rw [one_sub_prod_one_sub_eq_sum_nonempty_powerset]
  let G (J : Finset ι) (_ : ι) := -((-1 : ℝ) ^ J.card) / (J.card : ℝ) * ∏ j ∈ J, f j
  calc
    _ = ∑ J ∈ I.powerset.erase ∅, ∑ i ∈ J, G J i := by
      refine Finset.sum_congr rfl fun J hJ => ?_
      have hCard : (J.card : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr
        (Finset.card_ne_zero.mpr (Finset.nonempty_iff_ne_empty.mpr (mem_erase.mp hJ).1))
      simp only [G, Finset.sum_const, nsmul_eq_mul]
      rw [← mul_assoc, mul_comm (J.card : ℝ), div_mul_cancel₀ _ hCard]
    _ = ∑ i ∈ I, ∑ J ∈ (I.erase i).powerset, G (insert i J) i := sum_marked_subset I G
    _ = _ := by
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun J hJ => ?_
      have hi : i ∉ J := fun hi => (mem_erase.mp (mem_powerset.mp hJ hi)).1 rfl
      dsimp only [G]
      rw [Finset.card_insert_of_notMem hi, Finset.prod_insert hi, pow_succ, mul_neg_one, neg_neg,
        Nat.cast_add, Nat.cast_one]
      ring

section Partitions

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
/-- Restores the distinguished block to a partition of its complement. -/
private abbrev reinsertPart (S : Finset ι) (P : Finpartition ((univ : Finset ι) \ S)) :
    Finpartition (univ : Finset ι) := restorePartitionBlock S P
/-- The restored partition parts are exactly the old parts together with the distinguished block. -/
private theorem reinsertPart_parts (S : Finset ι) (hS : S.Nonempty)
    (P : Finpartition ((univ : Finset ι) \ S)) : (reinsertPart S P).parts = insert S P.parts :=
  restorePartitionBlock_parts S (subset_univ S) hS P
/-- The block to be restored is absent from the complementary partition. -/
private theorem reinsertPart_notMem (S : Finset ι) (hS : S.Nonempty)
    (P : Finpartition ((univ : Finset ι) \ S)) : S ∉ P.parts := restorePartitionBlock_notMem S hS P

/-- Sum over a partition with one distinguished block by choosing the block
and a partition of its complement. -/
theorem sum_distinguished_partition {R : Type*} [AddCommMonoid R]
    (F : Finpartition (univ : Finset ι) → Finset ι → R) :
    (∑ P : Finpartition (univ : Finset ι), ∑ S ∈ P.parts, F P S) =
      ∑ S ∈ (univ : Finset ι).powerset.erase ∅, ∑ Q : Finpartition ((univ : Finset ι) \ S),
        F (reinsertPart S Q) S := sum_partition_blocks univ F

end Partitions

variable {c : CubeRootCase}
/-- Expresses the omitted-block multiplier as corrections to the individual partition products. -/
private theorem cubeRootLongBlockOmissionMultiplier_eq_partitionDifference (p : CubeRootParameters c)
    {k : ℕ} (a : Fin k → ℝ) : cubeRootLongBlockOmissionMultiplier p a =
      ∑ P : Finpartition (univ : Finset (Fin k)),
        ((-1 : ℝ) ^ (P.parts.card - 1) * ((P.parts.card - 1).factorial : ℝ)) *
          (1 - ∏ S ∈ P.parts, cubeRootBlockWindow p (roughBlockScale a S)) := by
  have h := cubeRootMultiplierDifference_telescope p a
  rw [deletionOmissionWeights_sum_eq_one_sub] at h
  change roughPartitionMultiplier a (fun _ => 1) - cubeRootDeletionProduct p a *
    roughPartitionMultiplier a (cubeRootBlockWindow p) = cubeRootLongBlockOmissionMultiplier p a +
      (1 - cubeRootDeletionProduct p a) * roughPartitionMultiplier a (cubeRootBlockWindow p) at h
  have hEq : cubeRootLongBlockOmissionMultiplier p a = roughPartitionMultiplier a (fun _ => 1) -
      roughPartitionMultiplier a (cubeRootBlockWindow p) := by linear_combination -h
  rw [hEq, roughPartitionMultiplier, roughPartitionMultiplier, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun _ _ => by simp only [Finset.prod_const_one, mul_sub, mul_one]

/-- Once the distinguished block has been removed, this weight depends only
on the complementary coordinates. -/
def cubeRootLongBlockResidual (p : CubeRootParameters c) {k : ℕ} (T : Finset (Fin k)) (a : Fin k → ℝ) : ℝ :=
  ∑ P : Finpartition T, ((-1 : ℝ) ^ P.parts.card * (P.parts.card.factorial : ℝ)) *
    ∑ J ∈ P.parts.powerset, ((-1 : ℝ) ^ J.card / (J.card + 1 : ℝ)) *
      ∏ B ∈ J, (1 - cubeRootBlockWindow p (roughBlockScale a B))

set_option maxHeartbeats 500000 in
/-- Splits the omission multiplier into a sum over distinguished nonempty blocks and their complementary residuals. -/ theorem cubeRootLongBlockOmissionMultiplier_eq_distinguished (p : CubeRootParameters c)
    {k : ℕ} (a : Fin k → ℝ) : cubeRootLongBlockOmissionMultiplier p a =
      ∑ S ∈ (univ : Finset (Fin k)).powerset.erase ∅,
        (1 - cubeRootBlockWindow p (roughBlockScale a S)) * cubeRootLongBlockResidual p (univ \ S) a := by
  classical
  let f (B : Finset (Fin k)) := 1 - cubeRootBlockWindow p (roughBlockScale a B)
  let G (P : Finpartition (univ : Finset (Fin k))) (S : Finset (Fin k)) :=
    ((-1 : ℝ) ^ (P.parts.card - 1) * ((P.parts.card - 1).factorial : ℝ)) *
      (f S * ∑ J ∈ (P.parts.erase S).powerset, ((-1 : ℝ) ^ J.card / (J.card + 1 : ℝ)) * ∏ B ∈ J, f B)
  rw [cubeRootLongBlockOmissionMultiplier_eq_partitionDifference]
  calc
    _ = ∑ P : Finpartition (univ : Finset (Fin k)), ∑ S ∈ P.parts, G P S := by
      refine Finset.sum_congr rfl fun P _ => ?_
      have h := one_sub_prod_one_sub_eq_distinguished P.parts f
      simp only [f, sub_sub_cancel] at h
      rw [h, Finset.mul_sum]
    _ = ∑ S ∈ (univ : Finset (Fin k)).powerset.erase ∅, ∑ P : Finpartition ((univ : Finset (Fin k)) \ S),
        G (reinsertPart S P) S := sum_distinguished_partition G
    _ = _ := by
      refine Finset.sum_congr rfl fun S hS => ?_
      have hS₀ := nonempty_iff_ne_empty.mpr (mem_erase.mp hS).1
      rw [cubeRootLongBlockResidual, Finset.mul_sum]
      refine Finset.sum_congr rfl fun P _ => ?_
      simp only [G, reinsertPart_parts S hS₀, Finset.card_insert_of_notMem (reinsertPart_notMem S hS₀ P),
        Nat.add_sub_cancel, Finset.erase_insert (reinsertPart_notMem S hS₀ P), f]
      ring
/-- Transports a finite partition along an embedding of its underlying labels. -/
private def mapPartition {α β : Type*} [DecidableEq α] [DecidableEq β] (e : α ↪ β) {T : Finset α} (P : Finpartition T) :
    Finpartition (T.map e) :=
  Finpartition.ofExistsUnique (P.parts.map (Finset.mapEmbedding e).toEmbedding) (by
    intro B hB
    obtain ⟨A, hA, rfl⟩ := mem_map.mp hB
    exact Finset.map_subset_map.mpr (P.le hA)) (by
    intro b hb
    obtain ⟨a, ha, rfl⟩ := mem_map.mp hb
    obtain ⟨S, ⟨hS, haS⟩, hUnique⟩ := P.existsUnique_mem ha
    refine ⟨S.map e, ⟨mem_map.mpr ⟨S, hS, rfl⟩, mem_map.mpr ⟨a, haS, rfl⟩⟩, ?_⟩
    rintro B ⟨hB, hMem⟩
    obtain ⟨A, hA, rfl⟩ := mem_map.mp hB
    have haA : a ∈ A := by
      change e a ∈ A.map e at hMem
      simpa only [Finset.mem_map'] using hMem
    exact congrArg (Finset.map e) (hUnique A ⟨hA, haA⟩)) (by
    intro h
    obtain ⟨A, hA, hEmpty⟩ := mem_map.mp h
    exact P.ne_empty hA (Finset.map_eq_empty.mp hEmpty))
/-- Taking an embedding preimage and then mapping forward recovers a subset of its image. -/
private theorem map_preimage_of_subset {α β : Type*} (e : α ↪ β) {T : Finset α} {B : Finset β}
    (hB : B ⊆ T.map e) : (B.preimage e e.injective.injOn).map e = B := by
  ext b
  constructor
  · intro h
    obtain ⟨a, ha, rfl⟩ := mem_map.mp h
    exact mem_preimage.mp ha
  · intro h
    obtain ⟨a, _, rfl⟩ := mem_map.mp (hB h)
    exact mem_map.mpr ⟨a, mem_preimage.mpr h, rfl⟩
/-- Transport along an embedding parametrizes all partitions of the image set. -/
private theorem mapPartition_bijective {α β : Type*} [DecidableEq α] [DecidableEq β] (e : α ↪ β) (T : Finset α) :
    Function.Bijective (fun P : Finpartition T => mapPartition e P) := by
  classical
  constructor
  · intro P Q h
    apply Finpartition.ext
    exact Finset.map_injective _ (congrArg Finpartition.parts h)
  · intro Q
    let pre (S : Finset β) := S.preimage e e.injective.injOn
    let P : Finpartition T := Finpartition.ofExistsUnique (Q.parts.image pre) (by
      intro A hA a ha
      obtain ⟨B, hB, rfl⟩ := mem_image.mp hA
      obtain ⟨j, hj, hEq⟩ := mem_map.mp (Q.le hB (mem_preimage.mp ha))
      exact (e.injective hEq) ▸ hj) (by
      intro a ha
      obtain ⟨B, ⟨hB, haB⟩, hUnique⟩ := Q.existsUnique_mem (mem_map.mpr ⟨a, ha, rfl⟩)
      refine ⟨pre B, ⟨mem_image.mpr ⟨B, hB, rfl⟩, mem_preimage.mpr haB⟩, ?_⟩
      rintro A ⟨hA, haA⟩
      obtain ⟨D, hD, rfl⟩ := mem_image.mp hA
      exact congrArg pre (hUnique D ⟨hD, mem_preimage.mp haA⟩)) (by
      intro h
      obtain ⟨B, hB, hEmpty⟩ := mem_image.mp h
      exact Q.ne_empty hB (by rw [← map_preimage_of_subset e (Q.le hB), show B.preimage e e.injective.injOn = ∅ from hEmpty,
        Finset.map_empty]))
    refine ⟨P, Finpartition.ext ?_⟩
    change (Q.parts.image pre).map (Finset.mapEmbedding e).toEmbedding = Q.parts
    ext S
    constructor
    · intro hS
      obtain ⟨A, hA, rfl⟩ := mem_map.mp hS
      obtain ⟨B, hB, rfl⟩ := mem_image.mp hA
      change (pre B).map e ∈ Q.parts
      rw [map_preimage_of_subset e (Q.le hB)]
      exact hB
    · intro hS
      exact mem_map.mpr ⟨pre S, mem_image.mpr ⟨S, hS, rfl⟩, map_preimage_of_subset e (Q.le hS)⟩
/-- Forming the powerset commutes with an embedding of the underlying labels. -/
private theorem powerset_map_embedding {α β : Type*} [DecidableEq α] [DecidableEq β] (e : α ↪ β) (I : Finset α) :
    (I.map e).powerset = I.powerset.map (Finset.mapEmbedding e).toEmbedding := by
  ext J
  constructor
  · intro hJ
    have hSub := mem_powerset.mp hJ
    refine mem_map.mpr ⟨J.preimage e e.injective.injOn, mem_powerset.mpr ?_, map_preimage_of_subset e hSub⟩
    intro i hi
    obtain ⟨a, ha, hEq⟩ := mem_map.mp (hSub (mem_preimage.mp hi))
    exact (e.injective hEq) ▸ ha
  · intro hJ
    obtain ⟨S, hS, rfl⟩ := mem_map.mp hJ
    exact mem_powerset.mpr (Finset.map_subset_map.mpr (mem_powerset.mp hS))

/-- The residual is independent of the names and the ambient labels of its
coordinates. This permits collecting all lengths of the distinguished block. -/
theorem cubeRootLongBlockResidual_map (p : CubeRootParameters c) {k l : ℕ} (e : Fin l ↪ Fin k)
    (T : Finset (Fin l)) (a : Fin k → ℝ) : cubeRootLongBlockResidual p (T.map e) a =
      cubeRootLongBlockResidual p T (a ∘ e) := by
  classical
  let E := Equiv.ofBijective (fun P : Finpartition T => mapPartition e P) (mapPartition_bijective e T)
  unfold cubeRootLongBlockResidual
  rw [← E.sum_comp]
  refine Finset.sum_congr rfl fun P _ => ?_
  let f := (Finset.mapEmbedding e).toEmbedding
  change ((-1 : ℝ) ^ (P.parts.map f).card * ((P.parts.map f).card.factorial : ℝ)) *
    (∑ J ∈ (P.parts.map f).powerset, ((-1 : ℝ) ^ J.card / (J.card + 1 : ℝ)) *
      ∏ B ∈ J, (1 - cubeRootBlockWindow p (roughBlockScale a B))) = _
  rw [Finset.card_map, powerset_map_embedding, Finset.sum_map]
  congr 1
  refine Finset.sum_congr rfl fun J _ => ?_
  change ((-1 : ℝ) ^ (J.map f).card / ((J.map f).card + 1 : ℝ)) *
    (∏ B ∈ J.map f, (1 - cubeRootBlockWindow p (roughBlockScale a B))) = _
  rw [Finset.card_map, Finset.prod_map]
  congr 1
  refine Finset.prod_congr rfl fun B _ => ?_
  change 1 - cubeRootBlockWindow p (roughBlockScale a (B.map e)) = _
  unfold roughBlockScale
  rw [Finset.sum_map]
  rfl
/-- The residual weight from the undistinguished blocks is uniformly bounded in the coordinates. -/
theorem exists_abs_cubeRootLongBlockResidual_le (p : CubeRootParameters c) {k : ℕ} (T : Finset (Fin k)) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ a, |cubeRootLongBlockResidual p T a| ≤ C := by
  classical
  refine ⟨∑ P : Finpartition T, (P.parts.card.factorial : ℝ) * P.parts.powerset.card, by positivity, fun a => ?_⟩
  unfold cubeRootLongBlockResidual
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  refine Finset.sum_le_sum fun P _ => ?_
  rw [abs_mul, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_of_nonneg (Nat.cast_nonneg _)]
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  calc
    _ ≤ ∑ J ∈ P.parts.powerset, |((-1 : ℝ) ^ J.card / (J.card + 1 : ℝ)) *
      ∏ B ∈ J, (1 - cubeRootBlockWindow p (roughBlockScale a B))| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ J ∈ P.parts.powerset, (1 : ℝ) := by
      refine Finset.sum_le_sum fun J _ => ?_
      have hProd : (∏ B ∈ J, (1 - cubeRootBlockWindow p (roughBlockScale a B))) ∈ Set.Icc (0 : ℝ) 1 := by
        refine ⟨Finset.prod_nonneg (fun _ _ => sub_nonneg.mpr (Real.smoothTransition.le_one _)), ?_⟩
        exact Finset.prod_le_one₀ (fun _ _ => sub_nonneg.mpr (Real.smoothTransition.le_one _))
          (fun _ _ => sub_le_self _ (Real.smoothTransition.nonneg _))
      rw [abs_mul, abs_div, abs_pow, abs_neg, abs_one, one_pow, abs_of_nonneg (by positivity : 0 ≤ (J.card : ℝ) + 1),
        abs_of_nonneg hProd.1]
      exact (mul_le_of_le_one_right (by positivity) hProd.2).trans
        ((div_le_iff₀ (by positivity : 0 < (J.card : ℝ) + 1)).mpr
          (by simpa only [one_mul] using (le_add_of_nonneg_left (Nat.cast_nonneg J.card) : (1 : ℝ) ≤ J.card + 1)))
    _ = _ := by simp
/-- Complement of the short-block cutoff at the logarithmic scale of the distinguished product. -/
def cubeRootOmittedBlockWeight (x : Scale) (p : CubeRootParameters c) (v : ℕ) : ℝ :=
  1 - cubeRootBlockWindow p (roughAtomScale x v)
/-- Weight on the remaining variables combining the partition residual with their Euler atoms. -/
def cubeRootLongBlockOuterWeight (x : Scale) (p : CubeRootParameters c) {r : ℕ} (a : Fin r → ℕ) : ℝ :=
  cubeRootLongBlockResidual p univ (fun i => roughAtomScale x (a i)) *
    ∏ i, cubeRootEulerAtom (x.X ^ p.roughExponent) (a i)

set_option maxHeartbeats 600000 in
/-- Counting the orders of the complementary labels separates its factorial
from the factorial of the distinguished long block. -/
theorem cubeRootLongBlockTerm_eq_divisorProducts (x : Scale) (p : CubeRootParameters c)
    (r s n : ℕ) : ((r + s).factorial : ℝ)⁻¹ *
      (∑ I ∈ (univ : Finset (Fin (r + s))).powersetCard r, ∑ t ∈ orderedDivisorTuples (r + s) n,
        cubeRootLongBlockResidual p I (fun i => roughAtomScale x (t i)) *
          cubeRootOmittedBlockWeight x p (∏ i ∈ univ \ I, t i) *
          ∏ i, cubeRootEulerAtom (x.X ^ p.roughExponent) (t i)) =
      (r.factorial : ℝ)⁻¹ * (s.factorial : ℝ)⁻¹ *
        ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1, ∑ b ∈ orderedDivisorTuples s q.2,
          (cubeRootLongBlockOuterWeight x p a * cubeRootOmittedBlockWeight x p q.2) *
            ∏ i, cubeRootEulerAtom (x.X ^ p.roughExponent) (b i) := by
  classical
  let K := r + s
  let V := (univ : Finset (Fin K)).powersetCard r
  let U (n : ℕ) := cubeRootEulerAtom (x.X ^ p.roughExponent) n
  let W (a : Fin r → ℕ) (v : ℕ) := cubeRootLongBlockOuterWeight x p a * cubeRootOmittedBlockWeight x p v
  let F (I : Finset (Fin K)) (t : Fin K → ℕ) :=
    cubeRootLongBlockResidual p I (fun i => roughAtomScale x (t i)) *
      cubeRootOmittedBlockWeight x p (∏ i ∈ univ \ I, t i) * ∏ i, U (t i)
  have hEach (I : Finset (Fin K)) (e : Fin r ≃ ↥I) (t : Fin K → ℕ) :
      W (fun i => t (e i)) (∏ j ∈ (univ : Finset (Fin K)) \ I, t j) *
        ∏ j ∈ (univ : Finset (Fin K)) \ I, U (t j) = F I t := by
    let f : Fin r ↪ Fin K := e.toEmbedding.trans (Function.Embedding.subtype _)
    have hMap : (univ : Finset (Fin r)).map f = I := by
      ext i
      constructor
      · intro hi
        obtain ⟨j, _, rfl⟩ := mem_map.mp hi
        exact (e j).2
      · intro hi
        obtain ⟨j, hj⟩ := e.surjective ⟨i, hi⟩
        exact mem_map.mpr ⟨j, mem_univ _, congrArg Subtype.val hj⟩
    have hResidual : cubeRootLongBlockResidual p univ (fun i => roughAtomScale x (t (e i))) =
        cubeRootLongBlockResidual p I (fun i => roughAtomScale x (t i)) := by
      have h := cubeRootLongBlockResidual_map p f univ (fun i => roughAtomScale x (t i))
      rw [hMap] at h
      exact h.symm
    have hAtom : (∏ i : Fin r, U (t (e i))) = ∏ i ∈ I, U (t i) :=
      (e.prod_comp (fun i : ↥I => U (t i))).trans (Finset.prod_coe_sort I (fun i => U (t i)))
    have hAll : (∏ j ∈ (univ : Finset (Fin K)) \ I, U (t j)) * (∏ i ∈ I, U (t i)) = ∏ i, U (t i) :=
      Finset.prod_sdiff (Finset.subset_univ I)
    unfold W cubeRootLongBlockOuterWeight F
    simp only [hResidual]
    change _ * (∏ i : Fin r, U (t (e i))) * _ * _ = _
    rw [hAtom, ← hAll]
    ring
  have hOrders : (∑ I ∈ V, ∑ e : Fin r ≃ ↥I, ∑ t ∈ orderedDivisorTuples K n,
      W (fun i => t (e i)) (∏ j ∈ (univ : Finset (Fin K)) \ I, t j) *
        ∏ j ∈ (univ : Finset (Fin K)) \ I, U (t j)) =
      (r.factorial : ℝ) * ∑ I ∈ V, ∑ t ∈ orderedDivisorTuples K n, F I t := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun I hI => ?_
    let e₀ : Fin r ≃ ↥I := (finCongr (mem_powersetCard.mp hI).2.symm).trans I.equivFin.symm
    have hCard : Fintype.card (Fin r ≃ ↥I) = r.factorial := by
      simpa only [Fintype.card_fin] using Fintype.card_equiv e₀
    simp only [hEach, Finset.sum_const, Finset.card_univ, hCard, nsmul_eq_mul]
  change ((K.factorial : ℝ)⁻¹ * (∑ I ∈ V, ∑ t ∈ orderedDivisorTuples K n, F I t)) = _
  calc
    _ = (r.factorial : ℝ)⁻¹ * (((K.factorial : ℝ)⁻¹) *
        ∑ I ∈ V, ∑ e : Fin r ≃ ↥I, ∑ t ∈ orderedDivisorTuples K n,
          W (fun i => t (e i)) (∏ j ∈ (univ : Finset (Fin K)) \ I, t j) *
            ∏ j ∈ (univ : Finset (Fin K)) \ I, U (t j)) := by
      rw [hOrders]
      have hR : (r.factorial : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero r)
      field_simp [hR]
    _ = _ := by
      rw [show ((K.factorial : ℝ)⁻¹ *
          ∑ I ∈ V, ∑ e : Fin r ≃ ↥I, ∑ t ∈ orderedDivisorTuples K n,
            W (fun i => t (e i)) (∏ j ∈ (univ : Finset (Fin K)) \ I, t j) *
              ∏ j ∈ (univ : Finset (Fin K)) \ I, U (t j)) = _ from
        sum_orderedDivisorTuples_mark_factorial r s n W U]
      rw [mul_assoc]
/-- Reindexes complements of nonempty label sets by their proper cardinalities. -/
private theorem sum_proper_complement_card {R : Type*} [AddCommMonoid R] (k : ℕ) (F : Finset (Fin k) → R) :
    (∑ S ∈ (univ : Finset (Fin k)).powerset.erase ∅, F (univ \ S)) =
      ∑ r ∈ range k, ∑ I ∈ (univ : Finset (Fin k)).powersetCard r, F I := by
  let U := (univ : Finset (Fin k))
  let S := U.powerset.erase ∅
  let P := U.powerset.erase U
  have hProper (T : Finset (Fin k)) (hT : T ≠ ∅) : U \ T ≠ U := by
    intro heq
    obtain ⟨i, hi⟩ := nonempty_iff_ne_empty.mpr hT
    have hMem : i ∈ U \ T := by rw [heq]; exact mem_univ i
    exact (mem_sdiff.mp hMem).2 hi
  have hNonempty (T : Finset (Fin k)) (hT : T ≠ U) : U \ T ≠ ∅ := by
    intro heq
    exact hT (Finset.Subset.antisymm (subset_univ _) (sdiff_eq_empty_iff_subset.mp heq))
  calc
    _ = ∑ I ∈ P, F I := by
      refine Finset.sum_bij' (fun t _ => U \ t) (fun t _ => U \ t) ?_ ?_ ?_ ?_ (fun _ _ => rfl)
      · intro t ht
        exact mem_erase.mpr ⟨hProper t (mem_erase.mp ht).1, mem_powerset.mpr (subset_univ _)⟩
      · intro t ht
        exact mem_erase.mpr ⟨hNonempty t (mem_erase.mp ht).1, mem_powerset.mpr (subset_univ _)⟩
      · exact fun t _ => Finset.sdiff_sdiff_eq_self (subset_univ t)
      · exact fun t _ => Finset.sdiff_sdiff_eq_self (subset_univ t)
    _ = _ := by
      have hKey (I : Finset (Fin k)) (hI : I ∈ P) : I.card ∈ range k := by
        have hLt : I < U := lt_of_le_of_ne (subset_univ I) (mem_erase.mp hI).1
        apply mem_range.mpr
        simpa only [U, Finset.card_univ, Fintype.card_fin] using Finset.card_lt_card hLt
      rw [← Finset.sum_fiberwise_of_maps_to hKey F]
      refine Finset.sum_congr rfl fun r hr => ?_
      have hFiber : P.filter (fun I => I.card = r) = U.powersetCard r := by
        ext I
        simp only [mem_filter, P, mem_erase, mem_powerset, mem_powersetCard]
        refine ⟨fun h => ⟨h.1.2, h.2⟩, fun h => ⟨⟨?_, h.1⟩, h.2⟩⟩
        intro heq
        have hR : k = r := by simpa only [heq, U, Finset.card_univ, Fintype.card_fin] using h.2
        exact (mem_range.mp hr).ne hR.symm
      rw [hFiber]
/-- Exchanges the order of summation over the two complementary atom counts. -/
private theorem sum_triangle_complement {R : Type*} [AddCommMonoid R] (K : ℕ) (F : ℕ → ℕ → R) :
    (∑ k ∈ Icc 1 K, ∑ r ∈ range k, F r (k - r)) =
      ∑ r ∈ range K, ∑ s ∈ Icc 1 (K - r), F r s := by
  rw [Finset.sum_sigma' _ _ (fun k r => F r (k - r)), Finset.sum_sigma' _ _ F]
  refine Finset.sum_bij' (fun t _ => ⟨t.2, t.1 - t.2⟩) (fun t _ => ⟨t.1 + t.2, t.1⟩)
    ?_ ?_ ?_ ?_ (fun _ _ => rfl)
  · rintro ⟨k, r⟩ ht
    obtain ⟨hk, hr⟩ := mem_sigma.mp ht
    have hk' : k ≤ K := (mem_Icc.mp hk).2
    have hr' : r < k := mem_range.mp hr
    exact mem_sigma.mpr ⟨mem_range.mpr (show r < K by omega),
      mem_Icc.mpr ⟨show 1 ≤ k - r by omega, show k - r ≤ K - r by omega⟩⟩
  · rintro ⟨r, s⟩ ht
    obtain ⟨hr, hs⟩ := mem_sigma.mp ht
    have hr' : r < K := mem_range.mp hr
    have hs₁ : 1 ≤ s := (mem_Icc.mp hs).1
    have hTop : s ≤ K - r := (mem_Icc.mp hs).2
    exact mem_sigma.mpr ⟨mem_Icc.mpr ⟨show 1 ≤ r + s by omega, show r + s ≤ K by omega⟩,
      mem_range.mpr (show r < r + s by omega)⟩
  · rintro ⟨k, r⟩ ht
    have hr := mem_range.mp (mem_sigma.mp ht).2
    simp only [Nat.add_sub_of_le hr.le]
  · rintro ⟨r, s⟩ _
    simp only [Nat.add_sub_cancel_left]
/-- A distinguished block with product one has zero omission weight. -/
private theorem cubeRootOmittedBlockWeight_one (x : Scale) (p : CubeRootParameters c) :
    cubeRootOmittedBlockWeight x p 1 = 0 := by
  have h : 0 ≤ p.lower + p.width / 3 := by
    unfold CubeRootParameters.lower
    linarith [c.endpoint_bounds.1, p.width_bounds.1]
  simp only [cubeRootOmittedBlockWeight, roughAtomScale, Nat.cast_one, Real.log_one, zero_div,
    cubeRootBlockWindow_eq_one p h, sub_self]
/-- Regroups the factorial-weighted distinguished atom degrees into the truncated rough convolution on the block product. -/
private theorem sum_distinguished_atomDegrees (x : Scale) (p : CubeRootParameters c) (K r n : ℕ)
    (hr : r ≤ K) (hCut : (n : ℝ) < (x.X ^ p.roughExponent) ^ (K + 1)) :
    (∑ s ∈ Icc 1 (K - r), (s.factorial : ℝ)⁻¹ *
      ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1, ∑ b ∈ orderedDivisorTuples s q.2,
        (cubeRootLongBlockOuterWeight x p a * cubeRootOmittedBlockWeight x p q.2) *
          ∏ i, cubeRootEulerAtom (x.X ^ p.roughExponent) (b i)) =
      ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1,
        (cubeRootLongBlockOuterWeight x p a * cubeRootOmittedBlockWeight x p q.2) *
          cubeRootRoughWeight (x.X ^ p.roughExponent) q.2 := by
  let y := x.X ^ p.roughExponent
  let W (a : Fin r → ℕ) (v : ℕ) := cubeRootLongBlockOuterWeight x p a * cubeRootOmittedBlockWeight x p v
  have hy : 1 ≤ y := Real.one_le_rpow (one_le_two.trans x.two_le) p.roughExponent_pos.le
  calc
    _ = ∑ s ∈ Icc 1 (K - r), (s.factorial : ℝ)⁻¹ *
        ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1, W a q.2 * (cubeRootEulerAtom y ^ s) q.2 := by
      refine Finset.sum_congr rfl fun s _ => congrArg (fun v : ℝ => (s.factorial : ℝ)⁻¹ * v) ?_
      refine Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun a _ => ?_
      rw [cubeRootEulerAtom_pow_eq_orderedDivisorTuples, Finset.mul_sum]
    _ = ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1, W a q.2 *
        ∑ s ∈ Icc 1 (K - r), (s.factorial : ℝ)⁻¹ * (cubeRootEulerAtom y ^ s) q.2 := by
      simp only [Finset.mul_sum]
      rw [Finset.sum_comm (s := Icc 1 (K - r)) (t := n.divisorsAntidiagonal)]
      refine Finset.sum_congr rfl fun q _ => ?_
      rw [Finset.sum_comm (s := Icc 1 (K - r)) (t := orderedDivisorTuples r q.1)]
      exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun s _ => by ring
    _ = _ := by
      refine Finset.sum_congr rfl fun q hq => Finset.sum_congr rfl fun a ha => ?_
      by_cases hW : W a q.2 = 0
      · simp [W, hW]
      have hv : q.2 ≠ 1 := fun h => hW (by simp [W, h, cubeRootOmittedBlockWeight_one])
      have hAtoms : ∀ i, cubeRootEulerAtom y (a i) ≠ 0 := by
        intro i hi
        have hProd : (∏ j, cubeRootEulerAtom (x.X ^ p.roughExponent) (a j)) = 0 :=
          Finset.prod_eq_zero (mem_univ i) hi
        exact hW (by simp only [W, cubeRootLongBlockOuterWeight, hProd, mul_zero, zero_mul])
      have hY : y ^ r ≤ (q.1 : ℝ) := calc
        _ = ∏ _i : Fin r, y := by simp
        _ ≤ ∏ i, (a i : ℝ) := by
          refine Finset.prod_le_prod₀ (fun _ _ => zero_le_one.trans hy) (fun i _ => ?_)
          obtain ⟨b, j, hb, hj, hEq, hbY⟩ := cubeRootEulerAtom_support (zero_lt_one.trans_le hy) (hAtoms i)
          rw [← hEq, Nat.cast_pow]
          have hPow : (b : ℝ) ^ (1 : ℕ) ≤ (b : ℝ) ^ j := pow_le_pow_right₀ (Nat.one_le_cast.mpr hb.one_le) hj
          exact hbY.le.trans (by simpa only [pow_one] using hPow)
        _ = _ := by rw [← Nat.cast_prod, (mem_orderedDivisorTuples.mp ha).2]
      have hCut' : (q.2 : ℝ) < y ^ (K - r + 1) := by
        apply (mul_lt_mul_iff_of_pos_left (pow_pos (zero_lt_one.trans_le hy) r)).mp
        calc
          y ^ r * (q.2 : ℝ) ≤ (q.1 : ℝ) * (q.2 : ℝ) := mul_le_mul_of_nonneg_right hY (Nat.cast_nonneg _)
          _ = (n : ℝ) := by rw [← Nat.cast_mul, (Nat.mem_divisorsAntidiagonal.mp hq).1]
          _ < y ^ (K + 1) := hCut
          _ = _ := by rw [← pow_add, ← Nat.add_assoc, Nat.add_sub_of_le hr]
      have hRange : range (K - r + 1) = insert 0 (Icc 1 (K - r)) := by
        ext s
        simp only [mem_range, mem_insert, mem_Icc]
        omega
      have hExp : (∑ s ∈ Icc 1 (K - r), (s.factorial : ℝ)⁻¹ * (cubeRootEulerAtom y ^ s) q.2) =
          cubeRootRoughWeight y q.2 := by
        rw [← cubeRootRoughExp_eq_weight_of_lt hy _ hCut', cubeRootRoughExp_apply, hRange,
          Finset.sum_insert (by simp)]
        simp [hv]
      exact congrArg (W a q.2 * ·) hExp

set_option maxHeartbeats 700000 in
/-- Collect all atom degrees in the distinguished block. The common cutoff
leaves the full rough cofactor, with only the complementary tuples outside. -/
theorem cubeRootLongBlockAtoms_eq_roughCofactor (x : Scale) (p : CubeRootParameters c) (K n : ℕ)
    (hCut : (n : ℝ) < (x.X ^ p.roughExponent) ^ (K + 1)) :
    (∑ k ∈ Icc 1 K, (k.factorial : ℝ)⁻¹ * ∑ t ∈ orderedDivisorTuples k n,
      cubeRootLongBlockOmissionMultiplier p (fun i => roughAtomScale x (t i)) *
        ∏ i, cubeRootEulerAtom (x.X ^ p.roughExponent) (t i)) =
      ∑ r ∈ range K, (r.factorial : ℝ)⁻¹ *
        ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1,
          (cubeRootLongBlockOuterWeight x p a * cubeRootOmittedBlockWeight x p q.2) *
            cubeRootRoughWeight (x.X ^ p.roughExponent) q.2 := by
  classical
  let U (m : ℕ) := cubeRootEulerAtom (x.X ^ p.roughExponent) m
  let F (k : ℕ) (I : Finset (Fin k)) (t : Fin k → ℕ) :=
    cubeRootLongBlockResidual p I (fun i => roughAtomScale x (t i)) *
      cubeRootOmittedBlockWeight x p (∏ i ∈ univ \ I, t i) * ∏ i, U (t i)
  let W (r s : ℕ) := (r.factorial : ℝ)⁻¹ * (s.factorial : ℝ)⁻¹ *
    ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1, ∑ b ∈ orderedDivisorTuples s q.2,
      (cubeRootLongBlockOuterWeight x p a * cubeRootOmittedBlockWeight x p q.2) * ∏ i, U (b i)
  have hLayer (k : ℕ) :
      (∑ t ∈ orderedDivisorTuples k n, cubeRootLongBlockOmissionMultiplier p (fun i => roughAtomScale x (t i)) *
        ∏ i, U (t i)) = ∑ r ∈ range k, ∑ I ∈ (univ : Finset (Fin k)).powersetCard r,
          ∑ t ∈ orderedDivisorTuples k n, F k I t := by
    calc
      _ = ∑ t ∈ orderedDivisorTuples k n, ∑ S ∈ (univ : Finset (Fin k)).powerset.erase ∅, F k (univ \ S) t := by
        refine Finset.sum_congr rfl fun t ht => ?_
        rw [cubeRootLongBlockOmissionMultiplier_eq_distinguished, Finset.sum_mul]
        refine Finset.sum_congr rfl fun S _ => ?_
        have hPos (i : Fin k) : 0 < t i :=
          Nat.pos_of_mem_divisors (Fintype.mem_piFinset.mp (mem_filter.mp ht).1 i)
        simp only [F, Finset.sdiff_sdiff_eq_self (Finset.subset_univ S), cubeRootOmittedBlockWeight,
          roughBlockScale_eq_natProduct x t S hPos]
        ring
      _ = ∑ t ∈ orderedDivisorTuples k n, ∑ r ∈ range k, ∑ I ∈ (univ : Finset (Fin k)).powersetCard r, F k I t :=
        Finset.sum_congr rfl fun t _ => sum_proper_complement_card k (fun I => F k I t)
      _ = _ := by
        rw [Finset.sum_comm (s := orderedDivisorTuples k n) (t := range k)]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_comm
  calc
    _ = ∑ k ∈ Icc 1 K, ∑ r ∈ range k, W r (k - r) := by
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [hLayer, Finset.mul_sum]
      refine Finset.sum_congr rfl fun r hr => ?_
      have h := cubeRootLongBlockTerm_eq_divisorProducts x p r (k - r) n
      rw [Nat.add_sub_of_le (mem_range.mp hr).le] at h
      exact h
    _ = ∑ r ∈ range K, ∑ s ∈ Icc 1 (K - r), W r s := sum_triangle_complement K W
    _ = _ := by
      refine Finset.sum_congr rfl fun r hr => ?_
      rw [← sum_distinguished_atomDegrees x p K r n (mem_range.mp hr).le hCut, Finset.mul_sum]
      exact Finset.sum_congr rfl fun s _ => by dsimp only [W, U]; ring

end LeanGoldbach
