/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
module

public import Mathlib

/-! A determinant bound for counting a finite set in an integer lattice. -/

public noncomputable section

open Finset Module

namespace LeanGoldbach
/-- Extract a tuple with nonzero determinant from any finite spanning set. -/
theorem exists_det_ne_zero_of_span_eq_top {K ι M : Type*} [Field K] [Fintype ι] [DecidableEq ι]
    [AddCommGroup M] [Module K M] (b : Basis ι K M) (S : Finset M)
    (hS : Submodule.span K (S : Set M) = ⊤) :
    ∃ v : ι → M, (∀ j, v j ∈ S) ∧ b.det v ≠ 0 := by
  classical
  obtain ⟨U, hU, hspan, hli⟩ := exists_linearIndependent K (S : Set M)
  let _ : Fintype U := (S.finite_toSet.subset hU).fintype
  have htop : Submodule.span K (Set.range ((↑) : U → M)) = ⊤ := by
    rw [Subtype.range_coe, hspan, hS]
  let b₀ := Basis.mk hli htop.ge
  have hcard : Fintype.card U = Fintype.card ι :=
    (Module.finrank_eq_card_basis b₀).symm.trans (Module.finrank_eq_card_basis b)
  let e : U ≃ ι := Fintype.equivOfCardEq hcard
  let v := b₀.reindex e
  refine ⟨v, fun i => ?_, (b.isUnit_det v).ne_zero⟩
  simpa only [v, Basis.reindex_apply, b₀, Basis.coe_mk, Finset.mem_coe] using hU (e.symm i).2
/-- Read the coordinates in an integral basis as rational numbers. -/
private def rationalCoordinates {ι M : Type*} [Fintype ι] [AddCommGroup M]
    (b : Basis ι ℤ M) : M →+ (ι → ℚ) where
  toFun x i := (b.repr x i : ℚ)
  map_zero' := by ext i; simp
  map_add' x y := by ext i; simp
/-- Passing from integral to rational coordinates preserves the determinant. -/
private theorem rationalCoordinates_det {ι M : Type*} [Fintype ι] [DecidableEq ι] [AddCommGroup M]
    (b : Basis ι ℤ M) (v : ι → M) :
    (Pi.basisFun ℚ ι).det (rationalCoordinates b ∘ v) = (b.det v : ℚ) := by
  rw [show (b.det v : ℚ) = (Int.castRingHom ℚ) (b.det v) by rfl,
    Basis.det_apply, Basis.det_apply, RingHom.map_det]
  congr 1

/-- Integral spanning rows contain a family with nonzero determinant over the rationals. -/
theorem exists_int_det_ne_zero_of_span_eq_top {ι M : Type*} [Fintype ι] [DecidableEq ι] [AddCommGroup M]
    (b : Basis ι ℤ M) (S : Finset M) (hS : Submodule.span ℤ (S : Set M) = ⊤) :
    ∃ v : ι → M, (∀ j, v j ∈ S) ∧ b.det v ≠ 0 := by
  classical
  let c := rationalCoordinates b
  let e := Pi.basisFun ℚ ι
  let T := S.image c
  let V := Submodule.span ℚ (T : Set (ι → ℚ))
  have hmap (x : M) (hx : x ∈ Submodule.span ℤ (S : Set M)) : c x ∈ V := by
    induction hx using Submodule.span_induction with
    | mem x hx => exact Submodule.subset_span (Finset.mem_image_of_mem _ hx)
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add x y hx hy hx' hy' => rw [map_add]; exact Submodule.add_mem _ hx' hy'
    | smul k x hx hx' =>
      rw [map_zsmul, ← Int.cast_smul_eq_zsmul ℚ]
      exact Submodule.smul_mem _ _ hx'
  have hspan : V = ⊤ := by
    apply top_unique
    rw [← e.span_eq]
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    have hi : b i ∈ Submodule.span ℤ (S : Set M) := by rw [hS]; trivial
    have he : e i = c (b i) := by
      ext j
      simp [e, c, Pi.basisFun_apply, rationalCoordinates, Basis.repr_self, Pi.single_apply,
        Finsupp.single_apply, eq_comm]
    exact he ▸ hmap _ hi
  obtain ⟨u, hu, hdet⟩ := exists_det_ne_zero_of_span_eq_top e T hspan
  have hlift (i : ι) : ∃ v ∈ S, c v = u i := Finset.mem_image.mp (hu i)
  choose v hv hvu using hlift
  refine ⟨v, hv, fun h => hdet ?_⟩
  have he : u = c ∘ v := funext (fun i => (hvu i).symm)
  rw [he, rationalCoordinates_det, h, Int.cast_zero]

set_option maxHeartbeats 420000 in
/-- A maximal-determinant family bounds each rational coordinate of a point by one.
Two points with the same coordinates rounded down and the same class modulo the
span of this family must coincide. -/
theorem card_le_det_of_spanning_rows {ι M : Type*} [Fintype ι] [DecidableEq ι]
    [AddCommGroup M]
    (b : Basis ι ℤ M) (S : Finset M)
    (h : ∃ v : ι → M, (∀ j, v j ∈ S) ∧ b.det v ≠ 0) :
    ∃ v : ι → M, (∀ j, v j ∈ S) ∧ b.det v ≠ 0 ∧
      S.card ≤ 3 ^ Fintype.card ι * (b.det v).natAbs := by
  classical
  obtain ⟨v₀, hv₀, hdet₀⟩ := h
  let A := Fintype.piFinset (fun _ : ι => S)
  obtain ⟨v, hv, hmax⟩ := A.exists_max_image (fun v => (b.det v).natAbs)
    ⟨v₀, Fintype.mem_piFinset.mpr hv₀⟩
  have hvS := Fintype.mem_piFinset.mp hv
  have hvdet : b.det v ≠ 0 := by
    have h₀ := Int.natAbs_pos.mpr hdet₀
    have h₁ := hmax v₀ (Fintype.mem_piFinset.mpr hv₀)
    exact Int.natAbs_pos.mp (h₀.trans_le h₁)
  refine ⟨v, hvS, hvdet, ?_⟩
  let c := rationalCoordinates b
  have hc : Function.Injective c := by
    intro x y hxy
    apply b.repr.injective
    ext i
    have hi : (b.repr x i : ℚ) = (b.repr y i : ℚ) := congrFun hxy i
    exact_mod_cast hi
  let e := Pi.basisFun ℚ ι
  have hdet (z : ι → M) : e.det (c ∘ z) = (b.det z : ℚ) := rationalCoordinates_det b z
  have hvQ := (Basis.is_basis_iff_det e).mpr (isUnit_iff_ne_zero.mpr (by
    rw [hdet]
    exact_mod_cast hvdet))
  let bQ := Basis.mk hvQ.1 hvQ.2.ge
  let coord (i : ι) : M →+ ℚ := (bQ.coord i).toAddMonoidHom.comp c
  have hvZ : LinearIndependent ℤ v := by
    rw [Fintype.linearIndependent_iff]
    intro g hg i
    have hsum : ∑ j, (g j : ℚ) • (c ∘ v) j = 0 := by
      simpa only [Function.comp_apply, Int.cast_smul_eq_zsmul ℚ, map_sum, map_zsmul, map_zero]
        using congrArg c hg
    exact_mod_cast Fintype.linearIndependent_iff.mp hvQ.1 _ hsum i
  let N := Submodule.span ℤ (Set.range v)
  let : Module.Free ℤ M := Module.Free.of_basis b
  let : Module.Finite ℤ M := Module.Finite.of_basis b
  have hN : Nat.card (M ⧸ N) = (b.det v).natAbs := by
    let bN : Basis ι ℤ N := Basis.span hvZ
    have hNcoe : ((↑) ∘ bN : ι → M) = v := funext (Basis.coe_span_apply hvZ)
    simpa only [hNcoe] using (Submodule.natAbs_det_basis_change b N bN).symm
  let : Finite (M ⧸ N) := Nat.finite_of_card_ne_zero (by rw [hN]; exact Int.natAbs_ne_zero.mpr hvdet)
  have hcoord (x : M) (hx : x ∈ S) (i : ι) : |coord i x| ≤ 1 := by
    let u := Function.update v i x
    have hu : u ∈ A := Fintype.mem_piFinset.mpr (by
      intro j
      by_cases hij : j = i
      · simpa [u, hij] using hx
      · simpa [u, Function.update_of_ne hij] using hvS j)
    have hcupdate : c ∘ u = Function.update (c ∘ v) i (c x) := by
      ext j l
      by_cases hij : j = i <;> simp [u, hij]
    have hd := congrArg (fun f : (ι → ℚ) →ₗ[ℚ] ℚ => f (c x))
      (e.det_smul_mk_coord_eq_det_update hvQ.1 hvQ.2.ge i)
    change e.det (c ∘ v) * (coord i x) = e.det (Function.update (c ∘ v) i (c x)) at hd
    rw [← hcupdate, hdet, hdet] at hd
    have habs : |(b.det v : ℚ)| * |coord i x| = ((b.det u).natAbs : ℚ) := by
      rw [← abs_mul, hd, Nat.cast_natAbs, Int.cast_abs]
    have hle : ((b.det u).natAbs : ℚ) ≤ |(b.det v : ℚ)| := by
      rw [← Int.cast_abs, ← Nat.cast_natAbs]
      exact_mod_cast hmax u hu
    have hpos : 0 < |(b.det v : ℚ)| := abs_pos.mpr (by exact_mod_cast hvdet)
    exact (mul_le_iff_le_one_right hpos).mp (habs.trans_le hle)
  have hfloor (x : M) (hx : x ∈ S) (i : ι) :
      -1 ≤ ⌊coord i x⌋ ∧ ⌊coord i x⌋ ≤ 1 := by
    obtain ⟨h₁, h₂⟩ := abs_le.mp (hcoord x hx i)
    exact ⟨Int.le_floor.mpr (by simpa using h₁), by simpa using Int.floor_mono h₂⟩
  have hIntegral (i : ι) (u : M) (hu : u ∈ N) : ∃ z : ℤ, (z : ℚ) = coord i u := by
    induction hu using Submodule.span_induction with
    | mem u hu =>
      obtain ⟨j, rfl⟩ := hu
      refine ⟨if j = i then 1 else 0, ?_⟩
      change _ = bQ.coord i ((c ∘ v) j)
      rw [show bQ = Basis.mk hvQ.1 hvQ.2.ge from rfl, Basis.mk_coord_apply]
      split_ifs <;> norm_num
    | zero => exact ⟨0, by simp⟩
    | add u w hu hw hiu hiw =>
      obtain ⟨p, hp⟩ := hiu
      obtain ⟨q, hq⟩ := hiw
      exact ⟨p + q, by simp [hp, hq]⟩
    | smul k u hu hi =>
      obtain ⟨p, hp⟩ := hi
      exact ⟨k * p, by rw [map_zsmul, Int.cast_mul, hp, zsmul_eq_mul]⟩
  let F (x : S) : (M ⧸ N) × (ι → Fin 3) :=
    ⟨N.mkQ x.1, fun i => ⟨(⌊coord i x.1⌋ + 1).toNat, by
      have := hfloor x.1 x.2 i
      omega⟩⟩
  have hF : Function.Injective F := by
    intro x y hxy
    apply Subtype.ext
    apply hc
    apply bQ.repr.injective
    ext i
    change coord i x.1 = coord i y.1
    have hq : N.mkQ x.1 = N.mkQ y.1 := congrArg Prod.fst hxy
    have hn : x.1 - y.1 ∈ N := (Submodule.Quotient.eq N).mp hq
    obtain ⟨k, hk⟩ := hIntegral i (x.1 - y.1) hn
    have hcast : coord i x.1 = coord i y.1 + (k : ℚ) := by
      rw [map_sub] at hk
      linarith only [hk]
    have hval := congrArg (fun r => ((r.2 : ι → Fin 3) i).val) hxy
    change (⌊coord i x.1⌋ + 1).toNat = (⌊coord i y.1⌋ + 1).toNat at hval
    have hf : ⌊coord i x.1⌋ = ⌊coord i y.1⌋ := by
      have := (hfloor x.1 x.2 i).1
      have := (hfloor y.1 y.2 i).1
      omega
    rw [hcast, Int.floor_add_intCast] at hf
    have hk₀ : k = 0 := by omega
    simpa [hk₀] using hcast
  calc
    S.card = Nat.card S := by simp [Nat.card_eq_fintype_card]
    _ ≤ Nat.card ((M ⧸ N) × (ι → Fin 3)) := Nat.card_le_card_of_injective F hF
    _ = _ := by
      rw [Nat.card_prod, hN, Nat.card_eq_fintype_card, Fintype.card_fun, Fintype.card_fin, mul_comm]

end LeanGoldbach
