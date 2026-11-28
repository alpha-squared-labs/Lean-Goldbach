/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSampling

/-! Rank-one residual and multiplier counts for (DLV-E55)–(DLV-E56). -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- A family of rows of rank one contains at least one row. -/
private theorem rowRank_one_nonempty (rows : Finset GramRow) (hRank : rowRank rows = 1) :
    rows.Nonempty := by
  by_contra! h
  unfold rowRank at hRank
  have he : (rows : Set GramRow) = ∅ := by rw [h, Finset.coe_empty]
  rw [he, Set.image_empty, Submodule.span_empty, finrank_bot] at hRank
  exact zero_ne_one hRank
/-- Every row in a rank-one family is a rational multiple of a fixed nonzero row. -/
private theorem gramRow_eq_smul_of_rankOne (rows : Finset GramRow) (hrank : rowRank rows = 1)
    {v w : GramRow} (hv : v ∈ rows) (hw : w ∈ rows) (i : Fin 3) (hi : v i ≠ 0) :
    ∃ a : ℚ, ∀ j : Fin 3, a * (v j : ℚ) = (w j : ℚ) := by
  let castRow (v : GramRow) : Fin 3 → ℚ := fun i => (v i : ℚ)
  let S := Submodule.span ℚ (castRow '' (rows : Set GramRow))
  have hvS : castRow v ∈ S := Submodule.subset_span ⟨v, hv, rfl⟩
  have hwS : castRow w ∈ S := Submodule.subset_span ⟨w, hw, rfl⟩
  have hiv : (v i : ℚ) ≠ 0 := by exact_mod_cast hi
  have hv₀ : castRow v ≠ 0 := fun h => hiv (congrFun h i)
  have hS : Module.finrank ℚ S = 1 := hrank
  rw [eq_span_singleton_of_mem_of_finrank_eq_one hS hvS hv₀] at hwS
  obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp hwS
  exact ⟨a, fun j => congrFun ha j⟩
/-- A coordinate nonzero on a spanning row identifies the rows of a rank-one family. -/
private theorem gramRow_coordinate_injOn_of_rankOne (rows : Finset GramRow)
    (hrank : rowRank rows = 1) (i : Fin 3) (hnonzero : ∀ v ∈ rows, v i ≠ 0) :
    Set.InjOn (fun v : GramRow => v i) ↑rows := by
  intro v hv w hw hres
  change v i = w i at hres
  obtain ⟨a, hcoord⟩ := gramRow_eq_smul_of_rankOne rows hrank hv hw i (hnonzero v hv)
  have ha₁ : a = 1 := by
    refine mul_right_cancel₀ (show (v i : ℚ) ≠ 0 by exact_mod_cast hnonzero v hv) ?_
    rw [hcoord i, hres, one_mul]
  funext j
  exact_mod_cast (show (v j : ℚ) = (w j : ℚ) by simpa only [ha₁, one_mul] using hcoord j)
/-- Bounds the size of a separated family of real numbers in a bounded interval. -/
private theorem card_le_of_separated_real_radius {ι : Type*} (I : Finset ι) (u : ι → ℝ)
    {B : ℝ} (hB : 0 ≤ B) (hbound : ∀ i ∈ I, |u i| ≤ B)
    (hsep : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → 1 ≤ |u i - u j|) :
    (I.card : ℝ) ≤ 2 * B + 3 := by
  have h := card_le_of_separated_real I u ⌈B⌉₊
    (fun i hi => (hbound i hi).trans (Nat.le_ceil B)) hsep
  have hR : (I.card : ℝ) ≤ 2 * (⌈B⌉₊ : ℝ) + 1 := by exact_mod_cast h
  linarith only [hR, Nat.ceil_lt_add_one hB]

/-- The residual window bounds the number of rank-one rows with nonzero residual. -/
theorem gramRows_rankOne_card_le_of_residual (rows : Finset GramRow) {B : ℝ}
    (hB : 0 ≤ B) (hrank : rowRank rows = 1)
    (hnonzero : ∀ v ∈ rows, v 2 ≠ 0) (hbound : ∀ v ∈ rows, |(v 2 : ℝ)| ≤ B) :
    (rows.card : ℝ) ≤ 2 * B := by
  classical
  let J := (Icc (-⌊B⌋) ⌊B⌋ : Finset ℤ).erase 0
  have hB₀ : 0 ≤ ⌊B⌋ := Int.floor_nonneg.mpr hB
  have hJ : J.card = (2 * ⌊B⌋).toNat := by
    rw [Finset.card_erase_of_mem (Finset.mem_Icc.mpr ⟨by omega, hB₀⟩), Int.card_Icc]
    omega
  have hTo : Set.MapsTo (fun v : GramRow => v 2) ↑rows ↑J := by
    intro v hv
    obtain ⟨h₁, h₂⟩ := abs_le.mp (hbound v hv)
    apply mem_erase.mpr
    refine ⟨hnonzero v hv, mem_Icc.mpr ⟨?_, Int.le_floor.mpr h₂⟩⟩
    rw [neg_le]
    apply Int.le_floor.mpr
    push_cast
    exact neg_le.mp h₁
  have hCard := Finset.card_le_card_of_injOn _ hTo
    (gramRow_coordinate_injOn_of_rankOne rows hrank 2 hnonzero)
  rw [hJ] at hCard
  have hreal : (rows.card : ℝ) ≤ (2 : ℝ) * (⌊B⌋ : ℤ) := by
    exact_mod_cast (show (rows.card : ℤ) ≤ 2 * ⌊B⌋ by omega)
  exact hreal.trans (mul_le_mul_of_nonneg_left (Int.floor_le B) (by norm_num))

/-- An integer lift of a small folded phase retains its congruence and actual offset. -/
private theorem foldedPhase_residual (Q c k : ℕ) (hQ : 0 < Q) (τ : ℝ) :
    ∃ n : ℤ, |(((k : ℤ) * c - (Q : ℤ) * n : ℤ) : ℝ) / Q + (k : ℝ) * τ| =
      ‖k • (((c : ℝ) / Q + τ : ℝ) : Circle)‖ := by
  let z := (k : ℝ) * ((c : ℝ) / Q + τ)
  let α := k • (((c : ℝ) / Q + τ : ℝ) : Circle)
  let β := circleRepresentative α
  have hz : (z : Circle) = α := by
    dsimp only [z, α]
    rw [← AddCircle.coe_nsmul, nsmul_eq_mul]
  have hz₀ : ((z - β : ℝ) : Circle) = 0 := by
    rw [AddCircle.coe_sub, hz, coe_circleRepresentative, sub_self]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp hz₀
  have hnR : (n : ℝ) = z - β := by simpa [zsmul_eq_mul] using hn
  refine ⟨n, ?_⟩
  change _ = ‖α‖
  rw [← abs_circleRepresentative α]
  congr 1
  push_cast
  rw [hnR]
  dsimp [z]
  field_simp [Nat.cast_ne_zero.mpr hQ.ne']; ring

/-- (DLV-E56). Count nondividing multipliers for a perturbed reduced rational point. -/
theorem foldedMultipliers_nondividing_card_le (Q c : ℕ) (hQ : 0 < Q) (hc : c.Coprime Q)
    {K Z τ : ℝ} (hK : (Q : ℝ) ≤ K) (hZ : 0 ≤ Z) (hτ : (Q : ℝ) * |τ| ≤ Z) :
    (((Icc 1 ⌊K⌋₊).filter (fun k : ℕ => ¬ Q ∣ k ∧
      ‖k • (((c : ℝ) / Q + τ : ℝ) : Circle)‖ ≤ Z)).card : ℝ) ≤ 50 * K * Z := by
  classical
  let I := (Icc 1 ⌊K⌋₊).filter (fun k : ℕ => ¬ Q ∣ k ∧
    ‖k • (((c : ℝ) / Q + τ : ℝ) : Circle)‖ ≤ Z)
  change (I.card : ℝ) ≤ _
  have hQR : (0 : ℝ) < Q := Nat.cast_pos.mpr hQ
  have hK₀ := hQR.trans_le hK
  rcases I.eq_empty_or_nonempty with hEmpty | hNonempty
  · simp only [hEmpty, card_empty, Nat.cast_zero]
    positivity
  choose n hn using fun k => foldedPhase_residual Q c k hQ τ
  let r (k : ℕ) : ℤ := (k : ℤ) * c - (Q : ℤ) * n k
  let W := (Q : ℝ) * Z
  let T := (Q : ℝ) * K * |τ|
  let R := I.image r
  let F (j : ℤ) := I.filter (fun k => r k = j)
  have hW : 0 ≤ W := by dsimp [W]; positivity
  have hT : 0 ≤ T := by dsimp [T]; positivity
  have hTZ : T ≤ K * Z := by
    dsimp [T]
    calc
      _ = K * ((Q : ℝ) * |τ|) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hτ hK₀.le
  have hI (k : ℕ) (hk : k ∈ I) : (k : ℝ) ≤ K ∧ ¬ Q ∣ k ∧
      |(r k : ℝ) / Q + (k : ℝ) * τ| ≤ Z := by
    obtain ⟨hRange, hkD, hkN⟩ := mem_filter.mp hk
    refine ⟨(Nat.le_floor_iff hK₀.le).mp (mem_Icc.mp hRange).2, hkD, ?_⟩
    exact (hn k).trans_le hkN
  have hr₀ (k : ℕ) (hk : k ∈ I) : r k ≠ 0 := by
    intro hr
    have hd : (Q : ℤ) ∣ (k : ℤ) * (c : ℤ) := ⟨n k, sub_eq_zero.mp hr⟩
    have hd' : Q ∣ k * c := by exact_mod_cast hd
    exact (hI k hk).2.1 (hc.symm.dvd_of_dvd_mul_left (by simpa only [mul_comm k c] using hd'))
  have hrBound (k : ℕ) (hk : k ∈ I) : |(r k : ℝ)| ≤ W + T := by
    have h : |(Q : ℝ) * ((r k : ℝ) / Q + (k : ℝ) * τ)| ≤ W := by
      rw [abs_mul, abs_of_pos hQR]
      exact mul_le_mul_of_nonneg_left (hI k hk).2.2 hQR.le
    have heq : (Q : ℝ) * ((r k : ℝ) / Q + (k : ℝ) * τ) =
        (r k : ℝ) + (Q : ℝ) * (k : ℝ) * τ := by field_simp
    rw [heq] at h
    calc
      |(r k : ℝ)| = |((r k : ℝ) + (Q : ℝ) * (k : ℝ) * τ) - (Q : ℝ) * (k : ℝ) * τ| := by ring_nf
      _ ≤ |(r k : ℝ) + (Q : ℝ) * (k : ℝ) * τ| + |(Q : ℝ) * (k : ℝ) * τ| := by
        simpa only [sub_eq_add_neg, abs_neg] using
          abs_add_le ((r k : ℝ) + (Q : ℝ) * (k : ℝ) * τ) (-((Q : ℝ) * (k : ℝ) * τ))
      _ ≤ W + T := by
        rw [show |(Q : ℝ) * (k : ℝ) * τ| = (Q : ℝ) * (k : ℝ) * |τ| by
          rw [abs_mul, abs_mul, abs_of_pos hQR, abs_of_nonneg (Nat.cast_nonneg k)]]
        exact add_le_add h (mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left (hI k hk).1 hQR.le) (abs_nonneg τ))
  obtain ⟨k, hk⟩ := hNonempty
  have hWT : 1 ≤ W + T :=
    (show (1 : ℝ) ≤ |(r k : ℝ)| by exact_mod_cast Int.one_le_abs (hr₀ k hk)).trans
      (hrBound k hk)
  have hR : (R.card : ℝ) ≤ 2 * (W + T) + 3 := by
    refine card_le_of_separated_real_radius R (fun j => (j : ℝ)) (add_nonneg hW hT) ?_ ?_
    · intro j hj
      obtain ⟨k, hk, rfl⟩ := mem_image.mp hj
      exact hrBound k hk
    · intro j _ j' _ hne
      exact_mod_cast Int.one_le_abs (sub_ne_zero.mpr hne)
  have hFsep (j : ℤ) (k : ℕ) (hk : k ∈ F j) (l : ℕ) (hl : l ∈ F j) (hne : k ≠ l) :
      (Q : ℝ) ≤ |(k : ℝ) - (l : ℝ)| := by
    have hr : r k = r l := (mem_filter.mp hk).2.trans (mem_filter.mp hl).2.symm
    have hdiff : ((k : ℤ) - l) * (c : ℤ) = (Q : ℤ) * (n k - n l) := by
      dsimp [r] at hr
      linear_combination hr
    have hco : Int.gcd (Q : ℤ) (c : ℤ) = 1 := by
      rw [Int.gcd_natCast_natCast]
      exact hc.symm.gcd_eq_one
    obtain ⟨u, hu⟩ := Int.dvd_of_dvd_mul_right_of_gcd_one (show
      (Q : ℤ) ∣ (c : ℤ) * ((k : ℤ) - l) from ⟨n k - n l, (mul_comm _ _).trans hdiff⟩) hco
    have hu₀ : u ≠ 0 := by
      intro h
      apply hne
      have hh : (k : ℤ) = (l : ℤ) := sub_eq_zero.mp (by simpa only [h, mul_zero] using hu)
      exact_mod_cast hh
    have huR : (k : ℝ) - (l : ℝ) = (Q : ℝ) * (u : ℝ) := by exact_mod_cast hu
    rw [huR, abs_mul, abs_of_pos hQR]
    exact le_mul_of_one_le_right hQR.le (by exact_mod_cast Int.one_le_abs hu₀)
  have hparts : (I.card : ℝ) = ∑ j ∈ R, ((F j).card : ℝ) := by
    simpa only [F, Finset.sum_const, nsmul_eq_mul, mul_one] using
      (Finset.sum_fiberwise_of_maps_to (fun i hi => mem_image_of_mem r hi :
        Set.MapsTo r ↑I ↑R) (fun _ => (1 : ℝ))).symm
  have hsum (A B : ℝ) (hB : 0 ≤ B) (hRA : (R.card : ℝ) ≤ A)
      (hFB : ∀ j ∈ R, ((F j).card : ℝ) ≤ B) : (I.card : ℝ) ≤ A * B := by
    calc
      _ = ∑ j ∈ R, ((F j).card : ℝ) := hparts
      _ ≤ ∑ _ ∈ R, B := sum_le_sum hFB
      _ = (R.card : ℝ) * B := by rw [sum_const, nsmul_eq_mul]
      _ ≤ A * B := mul_le_mul_of_nonneg_right hRA hB
  by_cases hTW : T ≤ W
  · have hW₀ : 1 / 2 ≤ W := by linarith only [hWT, hTW]
    have hR' : (R.card : ℝ) ≤ 10 * W := by linarith only [hR, hW₀, hTW]
    have hKQ : 1 ≤ K / (Q : ℝ) := (le_div_iff₀ hQR).mpr (by simpa using hK)
    have hF (j : ℤ) (_ : j ∈ R) : ((F j).card : ℝ) ≤ 5 * (K / (Q : ℝ)) := by
      have h := card_le_of_separated_real_radius (F j) (fun k => (k : ℝ) / Q)
        (by positivity : 0 ≤ K / (Q : ℝ))
        (fun k hk => by
          rw [abs_of_nonneg (by positivity)]
          exact div_le_div_of_nonneg_right (hI k (mem_filter.mp hk).1).1 hQR.le)
        (fun k hk l hl hne => by
          rw [← sub_div, abs_div, abs_of_pos hQR]
          exact (le_div_iff₀ hQR).mpr (by simpa using hFsep j k hk l hl hne))
      linarith only [h, hKQ]
    calc
      _ ≤ (10 * W) * (5 * (K / (Q : ℝ))) := hsum _ _ (by positivity) hR' hF
      _ = _ := by dsimp [W]; field_simp; ring
  · have hT₀ : 1 / 2 ≤ T := by linarith only [hWT, lt_of_not_ge hTW]
    have hR' : (R.card : ℝ) ≤ 10 * T := by linarith only [hR, hT₀, lt_of_not_ge hTW]
    have hτ₀ : 0 < |τ| := by
      by_contra! h
      have he := le_antisymm h (abs_nonneg τ)
      have ht : T = 0 := by simp [T, he]
      linarith only [hT₀, ht]
    let d := (Q : ℝ) * |τ|
    have hd : 0 < d := mul_pos hQR hτ₀
    have hF (j : ℤ) (_ : j ∈ R) : ((F j).card : ℝ) ≤ 2 * (Z / d) + 3 := by
      refine card_le_of_separated_real_radius (F j) (fun k => ((j : ℝ) / Q + (k : ℝ) * τ) / d)
        (div_nonneg hZ hd.le) ?_ ?_
      · intro k hk
        obtain ⟨hk₁, hk₂⟩ := mem_filter.mp hk
        rw [abs_div, abs_of_pos hd, ← hk₂]
        exact div_le_div_of_nonneg_right (hI k hk₁).2.2 hd.le
      · intro k hk l hl hne
        rw [← sub_div, show (j : ℝ) / Q + (k : ℝ) * τ - ((j : ℝ) / Q + (l : ℝ) * τ) =
          ((k : ℝ) - (l : ℝ)) * τ by ring, abs_div, abs_of_pos hd, abs_mul]
        rw [le_div_iff₀ hd, one_mul]
        exact mul_le_mul_of_nonneg_right (hFsep j k hk l hl hne) hτ₀.le
    have hTd : T * (Z / d) = K * Z := by dsimp [T, d]; field_simp
    calc
      _ ≤ (10 * T) * (2 * (Z / d) + 3) := hsum _ _ (by positivity) hR' hF
      _ = 20 * (K * Z) + 30 * T := by rw [mul_add]; linear_combination 20 * hTd
      _ ≤ _ := by linarith only [hTZ]

/-- A short integer relation between two phases yields a simultaneous folded multiplier.
The bins record the residual class modulo the first coefficient and the fractional part
of the second phase. -/
theorem exists_foldedMultiplier_of_relation (z : ℕ) (hz : 0 < z) (z' ell : ℤ)
    (α β : ℝ) {ρ : ℝ} (hρ : 0 < ρ) (hρ₁ : ρ ≤ 1)
    (hz' : |(z' : ℝ)| ≤ 2 * (z : ℝ))
    (hrel : |(z : ℝ) * α - (z' : ℝ) * β - (ell : ℝ)| ≤ ρ ^ 2) :
    ∃ k : ℕ, 0 < k ∧ (k : ℝ) ≤ 2 * (z : ℝ) / ρ ∧
      max ‖k • (α : Circle)‖ ‖k • (β : Circle)‖ ≤ 4 * ρ := by
  let N : ℕ := ⌈1 / ρ⌉₊
  have hN : 0 < N := Nat.ceil_pos.mpr (one_div_pos.mpr hρ)
  have hNR : (0 : ℝ) < N := Nat.cast_pos.mpr hN
  have hzR : (0 : ℝ) < z := Nat.cast_pos.mpr hz
  have hzI : (0 : ℤ) < z := Int.natCast_pos.mpr hz
  let j (k : ℕ) : ℤ := -⌊(k : ℝ) * β⌋
  let e (k : ℕ) : ℝ := (k : ℝ) * β + (j k : ℝ)
  let L (k : ℕ) : ℤ := ell * (k : ℤ) - z' * j k
  let bin (k : ℕ) : ℤ × ℕ := (L k % (z : ℤ), ⌊(N : ℝ) * e k⌋₊)
  let I := range (z * N + 1)
  let J := (Ico 0 (z : ℤ)).product (range N)
  have he (k : ℕ) : 0 ≤ e k ∧ e k < 1 := by
    simpa only [e, j, Int.cast_neg, ← sub_eq_add_neg, Int.fract] using
      And.intro (Int.fract_nonneg ((k : ℝ) * β)) (Int.fract_lt_one ((k : ℝ) * β))
  have hTo (k : ℕ) (_ : k ∈ I) : bin k ∈ J := by
    apply mem_product.mpr
    refine ⟨mem_Ico.mpr ⟨Int.emod_nonneg _ hzI.ne', Int.emod_lt_of_pos _ hzI⟩, mem_range.mpr ?_⟩
    apply (Nat.floor_lt (mul_nonneg hNR.le (he k).1)).mpr
    simpa only [mul_one] using mul_lt_mul_of_pos_left (he k).2 hNR
  have hCard : J.card < I.card := by
    simp [I, J, Int.card_Ico]
  obtain ⟨k₁, hk₁, k₂, hk₂, hne, hbin⟩ := exists_ne_map_eq_of_card_lt_of_maps_to hCard hTo
  have hPair : ∃ l r : ℕ, l ∈ I ∧ r ∈ I ∧ r < l ∧ bin l = bin r := by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact ⟨k₂, k₁, hk₂, hk₁, hlt, hbin.symm⟩
    · exact ⟨k₁, k₂, hk₁, hk₂, hgt, hbin⟩
  obtain ⟨l, r, hl, _, hrl, hbin⟩ := hPair
  let k := l - r
  let j' := j l - j r
  have hk₀ : 0 < k := Nat.sub_pos_of_lt hrl
  have hkL : k ≤ z * N := (Nat.sub_le _ _).trans (Nat.le_of_lt_succ (mem_range.mp hl))
  have hkN : (k : ℝ) ≤ (z : ℝ) * (N : ℝ) := by exact_mod_cast hkL
  have hNρ : (N : ℝ) ≤ 2 / ρ := by
    have h₁ : 1 ≤ 1 / ρ := (le_div_iff₀ hρ).mpr (by simpa only [one_mul] using hρ₁)
    have h₂ := Nat.ceil_lt_add_one ((one_div_pos.mpr hρ).le)
    dsimp only [N]
    rw [show (2 : ℝ) / ρ = 1 / ρ + 1 / ρ by ring]
    linarith only [h₁, h₂]
  have hk : (k : ℝ) ≤ 2 * (z : ℝ) / ρ := hkN.trans (by
    calc
      _ ≤ (z : ℝ) * (2 / ρ) := mul_le_mul_of_nonneg_left hNρ hzR.le
      _ = _ := by ring)
  have hJ' : |(k : ℝ) * β + (j' : ℝ)| ≤ ρ := by
    have hfloor : ⌊(N : ℝ) * e l⌋₊ = ⌊(N : ℝ) * e r⌋₊ := congrArg Prod.snd hbin
    have hFloL := Nat.floor_le (mul_nonneg hNR.le (he l).1)
    have hFloR := Nat.floor_le (mul_nonneg hNR.le (he r).1)
    have hLtL := Nat.lt_floor_add_one ((N : ℝ) * e l)
    have hLtR := Nat.lt_floor_add_one ((N : ℝ) * e r)
    rw [hfloor] at hFloL hLtL
    have hdist : |(N : ℝ) * e l - (N : ℝ) * e r| ≤ 1 :=
      abs_le.mpr ⟨by linarith only [hFloL, hLtR], by linarith only [hLtL, hFloR]⟩
    have hdiff : e l - e r = (k : ℝ) * β + (j' : ℝ) := by
      dsimp only [e, k, j']
      rw [Nat.cast_sub hrl.le, Int.cast_sub]
      ring
    rw [← mul_sub, hdiff, abs_mul, abs_of_pos hNR] at hdist
    have hρN : 1 / (N : ℝ) ≤ ρ := by
      have hceil : 1 / ρ ≤ (N : ℝ) := Nat.le_ceil _
      rw [div_le_iff₀ hρ] at hceil
      exact (div_le_iff₀ hNR).mpr (by rwa [mul_comm])
    exact ((le_div_iff₀ hNR).mpr (by rwa [mul_comm])).trans hρN
  have hmod : L r ≡ L l [ZMOD (z : ℤ)] := (congrArg Prod.fst hbin).symm
  have hmod' := hmod.dvd
  have hL : L l - L r = ell * (k : ℤ) - z' * j' := by
    dsimp only [L, k, j']
    rw [Nat.cast_sub hrl.le]
    ring
  rw [hL] at hmod'
  obtain ⟨i, hi⟩ := hmod'
  have hiR : (ell : ℝ) * (k : ℝ) - (z' : ℝ) * (j' : ℝ) = (z : ℝ) * (i : ℝ) := by
    exact_mod_cast hi
  have hI' : |(k : ℝ) * α - (i : ℝ)| ≤ 4 * ρ := by
    let s := (z : ℝ) * α - (z' : ℝ) * β - (ell : ℝ)
    have hEq : (z : ℝ) * ((k : ℝ) * α - (i : ℝ)) = (k : ℝ) * s +
        (z' : ℝ) * ((k : ℝ) * β + (j' : ℝ)) := by
      dsimp only [s]
      linear_combination hiR
    have hkρ : (k : ℝ) * ρ ≤ 2 * (z : ℝ) := (le_div_iff₀ hρ).mp hk
    have hmul : (k : ℝ) * |s| ≤ (2 * (z : ℝ)) * ρ :=
      (mul_le_mul_of_nonneg_left hrel (Nat.cast_nonneg k)).trans (by
        rw [pow_two, ← mul_assoc]
        exact mul_le_mul_of_nonneg_right hkρ hρ.le)
    apply (le_of_mul_le_mul_left · hzR)
    rw [← abs_of_pos hzR, ← abs_mul, abs_of_pos hzR, hEq]
    calc
      _ ≤ |(k : ℝ) * s| + |(z' : ℝ) * ((k : ℝ) * β + (j' : ℝ))| := abs_add_le _ _
      _ ≤ (2 * (z : ℝ)) * ρ + (2 * (z : ℝ)) * ρ := by
        rw [abs_mul, abs_mul, abs_of_nonneg (Nat.cast_nonneg k)]
        exact add_le_add hmul (mul_le_mul hz' hJ' (abs_nonneg _) (by positivity))
      _ = _ := by ring
  refine ⟨k, hk₀, hk, max_le_iff.mpr ⟨?_, ?_⟩⟩
  · rw [← AddCircle.coe_nsmul, nsmul_eq_mul, ← TauCeti.distInt_eq_norm]
    exact (TauCeti.distInt_le_abs_sub_intCast _ i).trans hI'
  · rw [← AddCircle.coe_nsmul, nsmul_eq_mul, ← TauCeti.distInt_eq_norm]
    refine (TauCeti.distInt_le_abs_sub_intCast _ (-j')).trans ?_
    rw [Int.cast_neg, sub_neg_eq_add]
    exact hJ'.trans (by linarith only [hρ])

/-- A rank-one set of congruence rows has a short direction. It can be obtained by
subtracting two nearby rows along the first coordinate. -/
private theorem gramRows_rankOne_short_relation (Q Q' c c' : ℕ) {A B G t t' V : ℝ}
    (hA : 0 < A) (hV : 0 ≤ V) :
    let rows := gramRows Q Q' c c' A B G t t' V
    rowRank rows = 1 → ∃ d : GramRow, 0 < d 0 ∧ gramCongruence Q Q' c c' d ∧
      |(d 1 : ℝ)| ≤ 2 * (d 0 : ℝ) ∧ (d 0 : ℝ) ≤ 16 * A / rows.card ∧
        |(d 2 : ℝ) + t * (d 0 : ℝ) - t' * (d 1 : ℝ)| ≤ 16 * V / rows.card := by
  classical
  dsimp only
  intro hRank
  let rows := gramRows Q Q' c c' A B G t t' V
  let shear (v : GramRow) := (v 2 : ℝ) + t * (v 0 : ℝ) - t' * (v 1 : ℝ)
  have hNonempty := rowRank_one_nonempty rows hRank
  have hJ : (0 : ℝ) < rows.card := Nat.cast_pos.mpr hNonempty.card_pos
  have hdata (v : GramRow) (hv : v ∈ rows) :
      A ≤ (v 0 : ℝ) ∧ (v 0 : ℝ) ≤ 2 * A ∧ |(v 1 : ℝ)| ≤ 2 * A ∧
        gramCongruence Q Q' c c' v ∧ |shear v| ≤ V := by
    change v ∈ gramRows Q Q' c c' A B G t t' V at hv
    unfold gramRows at hv
    obtain ⟨hvBox, _, _, _, _, _, hCong, hShear⟩ := mem_filter.mp hv
    have hInterval (i : Fin 3) (hi : i ≠ 2) : A ≤ (v i : ℝ) ∧ (v i : ℝ) ≤ 2 * A := by
      have hiBox : v i ∈ Ico ⌈A⌉ ⌈2 * A⌉ := by simpa [hi] using Fintype.mem_piFinset.mp hvBox i
      obtain ⟨hlo, hhi⟩ := mem_Ico.mp hiBox
      exact ⟨Int.ceil_le.mp hlo, (Int.lt_ceil.mp hhi).le⟩
    obtain ⟨hlo, hhi⟩ := hInterval 0 (by decide)
    obtain ⟨hlo', hhi'⟩ := hInterval 1 (by decide)
    exact ⟨hlo, hhi, by rwa [abs_of_pos (hA.trans_le hlo')], hCong, hShear⟩
  by_cases hsmall : (rows.card : ℝ) ≤ 8
  · obtain ⟨v, hv⟩ := hNonempty
    obtain ⟨hlo, hhi, hB, hC, hS⟩ := hdata v hv
    refine ⟨v, by exact_mod_cast hA.trans_le hlo, hC, hB.trans ?_, ?_, ?_⟩
    · linarith only [hlo]
    · apply (le_div_iff₀ hJ).mpr
      calc
        _ ≤ (2 * A) * 8 := mul_le_mul hhi hsmall hJ.le (by positivity)
        _ = _ := by ring
    · apply (le_div_iff₀ hJ).mpr
      have := mul_le_mul hS hsmall hJ.le hV
      linarith only [this, hV]
  let L := 8 * A / (rows.card : ℝ)
  have hL : 0 < L := by dsimp [L]; positivity
  have hclose : ∃ v ∈ rows, ∃ w ∈ rows, v ≠ w ∧ |(v 0 : ℝ) - (w 0 : ℝ)| ≤ L := by
    by_contra! h
    have hcount := card_le_of_separated_real_radius rows (fun v => ((v 0 : ℝ) - A) / L)
      (div_nonneg hA.le hL.le)
      (fun v hv => by
        obtain ⟨hlo, hhi, _⟩ := hdata v hv
        rw [abs_div, abs_of_pos hL, abs_of_nonneg (sub_nonneg.mpr hlo)]
        exact div_le_div_of_nonneg_right (by linarith only [hhi]) hL.le)
      (fun v hv w hw hne => by
        rw [← sub_div, sub_sub_sub_cancel_right, abs_div, abs_of_pos hL, le_div_iff₀ hL, one_mul]
        exact (h v hv w hw hne).le)
    have hEq : A / L = (rows.card : ℝ) / 8 := by dsimp [L]; field_simp
    rw [hEq] at hcount
    linarith only [hcount, lt_of_not_ge hsmall]
  obtain ⟨v, hv, w, hw, hne, hClose⟩ := hclose
  have hInj := gramRow_coordinate_injOn_of_rankOne rows hRank 0
    (fun v hv => by exact_mod_cast (hA.trans_le (hdata v hv).1).ne')
  have h0ne : v 0 ≠ w 0 := fun h => hne (hInj hv hw h)
  have hOrdered : ∃ u ∈ rows, ∃ v ∈ rows, u 0 < v 0 ∧ (v 0 : ℝ) - (u 0 : ℝ) ≤ L := by
    rcases lt_or_gt_of_ne h0ne with hlt | hgt
    · exact ⟨v, hv, w, hw, hlt, by linarith only [(abs_le.mp hClose).1]⟩
    · exact ⟨w, hw, v, hv, hgt, (abs_le.mp hClose).2⟩
  obtain ⟨u, hu, v, hv, hlt, hClose⟩ := hOrdered
  let d : GramRow := fun i => v i - u i
  have hD : 0 < d 0 := sub_pos.mpr hlt
  have hDR : (0 : ℝ) < d 0 := by exact_mod_cast hD
  have hdL : (d 0 : ℝ) ≤ L := by dsimp [d]; exact_mod_cast hClose
  obtain ⟨huA, _, huB, huC, huS⟩ := hdata u hu
  have hu₀ : (0 : ℝ) < u 0 := hA.trans_le huA
  have huI : u 0 ≠ 0 := by exact_mod_cast hu₀.ne'
  obtain ⟨b, hb⟩ := gramRow_eq_smul_of_rankOne rows hRank hu hv 0 huI
  have hprop (i : Fin 3) : (d i : ℝ) = ((d 0 : ℝ) / (u 0 : ℝ)) * (u i : ℝ) := by
    have hcross : u 0 * d i = d 0 * u i := by
      exact_mod_cast (show (u 0 : ℚ) * (d i : ℚ) = (d 0 : ℚ) * (u i : ℚ) by
        dsimp only [d]
        push_cast
        rw [← hb i, ← hb 0]
        ring)
    rw [div_mul_eq_mul_div, eq_div_iff hu₀.ne', mul_comm (d i : ℝ)]
    exact_mod_cast hcross
  let s := (d 0 : ℝ) / (u 0 : ℝ)
  have hs : 0 ≤ s := by dsimp [s]; positivity
  have hsJ : s ≤ 8 / (rows.card : ℝ) := by
    apply (div_le_iff₀ hu₀).mpr
    calc
      _ ≤ L := hdL
      _ = (8 / (rows.card : ℝ)) * A := by dsimp [L]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left huA (div_nonneg (by norm_num) hJ.le)
  refine ⟨d, hD, ?_, ?_, ?_, ?_⟩
  · have hvC := (hdata v hv).2.2.2.1
    unfold gramCongruence at huC hvC ⊢
    convert hvC.sub huC using 1
    dsimp [d]
    ring
  · rw [hprop 1, abs_mul, abs_of_nonneg hs]
    have hB' := (mul_le_mul_of_nonneg_left huB hs).trans
      (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left huA (by norm_num : (0 : ℝ) ≤ 2)) hs)
    have hEq : s * (2 * (u 0 : ℝ)) = 2 * (d 0 : ℝ) := by dsimp [s]; field_simp
    exact hB'.trans_eq hEq
  · exact hdL.trans (div_le_div_of_nonneg_right (by linarith only [hA]) hJ.le)
  · change |shear d| ≤ _
    have heq : shear d = s * shear u := by
      dsimp only [shear]
      rw [hprop 2, hprop 1]
      have hs₀ : (d 0 : ℝ) = s * (u 0 : ℝ) := hprop 0
      linear_combination t * hs₀
    rw [heq, abs_mul, abs_of_nonneg hs]
    calc
      _ ≤ (8 / (rows.card : ℝ)) * V :=
        mul_le_mul hsJ huS (abs_nonneg _) (div_nonneg (by norm_num) hJ.le)
      _ = 8 * V / (rows.card : ℝ) := by ring
      _ ≤ _ := div_le_div_of_nonneg_right (by linarith only [hV]) hJ.le

/-- (DLV-E55). Actual reduced phases in a rank-one pair have a common small
multiple. The integer in the relation is recovered from the exact congruence. -/
theorem gramRows_rankOne_foldedMultiplier (Q Q' c c' : ℕ) (hQ : 0 < Q) (hQ' : 0 < Q')
    {A B G V ρ : ℝ} (τ τ' : ℝ) (hA : 0 < A) (hV : 0 ≤ V) (hρ : 0 < ρ) (hρ₁ : ρ ≤ 1) :
    let P := (Q : ℝ) * (Q' : ℝ)
    let rows := gramRows Q Q' c c' A B G (P * τ) (P * τ') V
    rowRank rows = 1 → 16 * V ≤ P * (rows.card : ℝ) * ρ ^ 2 →
      ∃ k : ℕ, 0 < k ∧ (k : ℝ) ≤ 32 * A / ((rows.card : ℝ) * ρ) ∧
        max ‖k • ((((c : ℝ) / Q) + τ : ℝ) : Circle)‖
          ‖k • ((((c' : ℝ) / Q') + τ' : ℝ) : Circle)‖ ≤ 4 * ρ := by
  intro P rows hRank hSmall
  obtain ⟨v, hv, hCong, hSecond, hFirst, hShear⟩ :=
    gramRows_rankOne_short_relation Q Q' c c' hA hV hRank
  let z := (v 0).toNat
  have hzI : (z : ℤ) = v 0 := Int.toNat_of_nonneg hv.le
  have hz : 0 < z := by rw [← Int.natCast_pos, hzI]; exact hv
  have hzR : (z : ℝ) = (v 0 : ℝ) := by exact_mod_cast hzI
  have hP : 0 < P := by dsimp [P]; positivity
  have hJ : (0 : ℝ) < rows.card := Nat.cast_pos.mpr (rowRank_one_nonempty rows hRank).card_pos
  obtain ⟨ell, hell⟩ := hCong.dvd
  let α := (c : ℝ) / Q + τ
  let β := (c' : ℝ) / Q' + τ'
  have hrel : |(z : ℝ) * α - (v 1 : ℝ) * β - (ell : ℝ)| ≤ ρ ^ 2 := by
    have hellR : (c : ℝ) * (Q' : ℝ) * (v 0 : ℝ) - (c' : ℝ) * (Q : ℝ) * (v 1 : ℝ) -
        (v 2 : ℝ) = P * (ell : ℝ) := by dsimp only [P]; exact_mod_cast hell
    have heq : P * ((z : ℝ) * α - (v 1 : ℝ) * β - (ell : ℝ)) =
        (v 2 : ℝ) + (P * τ) * (v 0 : ℝ) - (P * τ') * (v 1 : ℝ) := by
      rw [hzR]
      dsimp only [P, α, β] at hellR ⊢
      field_simp [Nat.cast_ne_zero.mpr hQ.ne', Nat.cast_ne_zero.mpr hQ'.ne']
      linear_combination hellR
    apply le_of_mul_le_mul_left _ hP
    calc
      _ = |P * ((z : ℝ) * α - (v 1 : ℝ) * β - (ell : ℝ))| := by rw [abs_mul, abs_of_pos hP]
      _ ≤ 16 * V / rows.card := by rw [heq]; exact hShear
      _ ≤ _ := (div_le_iff₀ hJ).mpr (by linarith only [hSmall])
  obtain ⟨k, hk, hkSize, hkPhases⟩ := exists_foldedMultiplier_of_relation z hz (v 1) ell α β
    hρ hρ₁ (by rwa [hzR]) hrel
  refine ⟨k, hk, hkSize.trans ?_, hkPhases⟩
  rw [hzR]
  calc
    _ ≤ (2 * (16 * A / (rows.card : ℝ))) / ρ :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hFirst (by norm_num)) hρ.le
    _ = _ := by ring

namespace DualHeightSamples

variable {x : Scale} {p : DualHeightParameters} {ι : Type*}
/-- Expresses the multiple of a sample point using its reduced rational phase and displacement. -/
theorem smul_point_eq_reduced (S : DualHeightSamples x p ι) {i : ι} (hi : i ∈ S.indices)
    {g : ℕ} (hg : 0 < g) (hgq : g ∣ S.denominator i) :
    let Q := S.denominator i / g
    g • S.point i = (((S.numerator i : ℝ) / Q + (g : ℝ) * S.offset i : ℝ) : Circle) := by
  dsimp only
  obtain ⟨hq, _, _, hPoint⟩ := S.dirichlet i hi
  have hq₀ := (mem_Icc.mp hq).1
  have hQ : 0 < S.denominator i / g := Nat.div_pos (Nat.le_of_dvd hq₀ hgq) hg
  have hEq : ((S.denominator i / g : ℕ) : ℝ) * (g : ℝ) = S.denominator i := by
    exact_mod_cast Nat.div_mul_cancel hgq
  rw [hPoint, arcPoint, rationalPoint, ← AddCircle.coe_add, ← AddCircle.coe_nsmul, nsmul_eq_mul]
  congr 1
  rw [← hEq]
  field_simp [Nat.cast_ne_zero.mpr hg.ne', Nat.cast_ne_zero.mpr hQ.ne']

/-- Fix the row on which the folded multiplier is nondividing, and use (DLV-E48)
to count its possible partners with the same multiplier. -/
theorem rankOne_nondividingPartnerCount (S : DualHeightSamples x p ι) {η C : ℝ}
    (hBound : DualHeightSampleBound S η C) (hC : 0 ≤ C)
    {i : ι} (hi : i ∈ S.indices) {g : ℕ} (hg : 0 < g) (hgq : g ∣ S.denominator i)
    {K Z : ℝ} (hK : ((S.denominator i / g : ℕ) : ℝ) ≤ K) (hZ : 0 ≤ Z) (hZ₂ : Z ≤ 1 / 2)
    (hOffset : 1 / (x.D : ℝ) ≤ Z) (hKX : (g : ℝ) * K ≤ x.X) (hKZ : (g : ℝ) * K / x.X ≤ Z)
    (partners : Finset ι) (hPartners : partners ⊆ S.indices)
    (hHit : ∀ j ∈ partners, ∃ k : ℕ, 0 < k ∧ (k : ℝ) ≤ K ∧
      ¬ S.denominator i / g ∣ k ∧ max ‖(g * k) • S.point i‖ ‖(g * k) • S.point j‖ ≤ Z) :
    (partners.card : ℝ) ≤ 100 * C * x.X ^ (1 / 2 + min S.layer.a S.layer.b + η) * K * Z ^ 2 := by
  classical
  let Q := S.denominator i / g
  let c := S.numerator i
  let τ := (g : ℝ) * S.offset i
  let I := (Icc 1 ⌊K⌋₊).filter (fun k : ℕ => ¬ Q ∣ k ∧
    ‖k • (((c : ℝ) / Q + τ : ℝ) : Circle)‖ ≤ Z)
  let F (k : ℕ) := S.foldedFiber (g * k) Z
  have hX : 0 < x.X := by linarith [x.two_le]
  obtain ⟨hq, hc, hβ, _⟩ := S.dirichlet i hi
  have hQ : 0 < Q := Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp hq).1 hgq) hg
  have hK₀ : 0 ≤ K := (Nat.cast_nonneg Q).trans hK
  have hCoprime : c.Coprime Q :=
    (mem_filter.mp hc).2.of_dvd_right (Nat.div_dvd_of_dvd hgq)
  have hτ : (Q : ℝ) * |τ| ≤ Z := by
    have hqR : (Q : ℝ) * (g : ℝ) = S.denominator i := by exact_mod_cast Nat.div_mul_cancel hgq
    dsimp only [τ]
    rw [abs_mul, abs_of_nonneg (Nat.cast_nonneg g), ← mul_assoc, hqR]
    calc
      _ ≤ (S.denominator i : ℝ) * x.dirichletRadius (S.denominator i) :=
        mul_le_mul_of_nonneg_left hβ (Nat.cast_nonneg _)
      _ = 1 / (x.D : ℝ) := by
        unfold Scale.dirichletRadius
        have hq₀ : (S.denominator i : ℝ) ≠ 0 :=
          Nat.cast_ne_zero.mpr (Nat.ne_of_gt (mem_Icc.mp hq).1)
        field_simp [hq₀, Nat.cast_ne_zero.mpr x.D_pos.ne']
      _ ≤ _ := hOffset
  have hCard : (I.card : ℝ) ≤ 50 * K * Z := foldedMultipliers_nondividing_card_le Q c hQ hCoprime hK hZ hτ
  have hCover : partners ⊆ I.biUnion F := by
    intro j hj
    obtain ⟨k, hk, hkK, hNot, hMax⟩ := hHit j hj
    obtain ⟨hiZ, hjZ⟩ := max_le_iff.mp hMax
    have hiZ' : ‖k • (((c : ℝ) / Q + τ : ℝ) : Circle)‖ ≤ Z := by
      rw [← S.smul_point_eq_reduced hi hg hgq, smul_smul, mul_comm k g]
      exact hiZ
    refine mem_biUnion.mpr ⟨k, mem_filter.mpr ⟨mem_Icc.mpr ⟨hk, Nat.le_floor hkK⟩, hNot, hiZ'⟩, ?_⟩
    exact mem_filter.mpr ⟨hPartners hj, hjZ⟩
  let B := C * x.X ^ (1 / 2 + min S.layer.a S.layer.b + η) * (2 * Z)
  have hF (k : ℕ) (hk : k ∈ I) : ((F k).card : ℝ) ≤ B := by
    obtain ⟨hk₁, hk₂⟩ := mem_Icc.mp (mem_filter.mp hk).1
    have hkR : ((g * k : ℕ) : ℝ) ≤ (g : ℝ) * K := by
      rw [Nat.cast_mul]
      exact mul_le_mul_of_nonneg_left ((Nat.le_floor_iff hK₀).mp hk₂) (Nat.cast_nonneg _)
    refine (hBound.2 (g * k) Z (Nat.mul_pos hg hk₁) (hkR.trans hKX) hZ hZ₂).trans ?_
    apply mul_le_mul_of_nonneg_left _ (mul_nonneg hC (Real.rpow_nonneg hX.le _))
    have hkZ := (div_le_div_of_nonneg_right hkR hX.le).trans hKZ
    linarith only [hkZ]
  calc
    _ ≤ ∑ k ∈ I, ((F k).card : ℝ) := by
      exact_mod_cast (card_le_card hCover).trans (card_biUnion_le (s := I) (t := F))
    _ ≤ ∑ _ ∈ I, B := sum_le_sum hF
    _ = (I.card : ℝ) * B := by rw [sum_const, nsmul_eq_mul]
    _ ≤ (50 * K * Z) * B := mul_le_mul_of_nonneg_right hCard (by dsimp [B]; positivity)
    _ = _ := by dsimp only [B]; ring

/-- When both reduced denominators divide the multiplier, the partner count uses
the divisor bound and the denominator fibers, with the full sample multiplicity. -/
theorem rankOne_doubleDividingPartnerCount {η ε : ℝ} (hε : 0 < ε) :
    ∃ D : ℝ, 0 < D ∧ ∀ (x : Scale) (p : DualHeightParameters) {ι : Type*}
      (S : DualHeightSamples x p ι) {C : ℝ}, 0 ≤ C →
      DualHeightSampleBound S η C → ∀ {i : ι}, i ∈ S.indices →
      ∀ {g : ℕ}, 0 < g → g ∣ S.denominator i → ∀ {K : ℝ}, 0 ≤ K → K ≤ x.X →
      ∀ partners : Finset ι, partners ⊆ S.indices →
      (∀ j ∈ partners, g ∣ S.denominator j ∧ ∃ k : ℕ, 0 < k ∧ (k : ℝ) ≤ K ∧
        S.denominator i / g ∣ k ∧ S.denominator j / g ∣ k) →
      (partners.card : ℝ) ≤ D * C * x.X ^ (min S.layer.a S.layer.b + η + ε) *
        (K / ((S.denominator i / g : ℕ) : ℝ)) := by
  classical
  obtain ⟨D, hD, hDiv⟩ := TauCeti.exists_pos_card_divisors_le_rpow hε
  refine ⟨D, hD, ?_⟩
  intro x p ι S C hC hBound i hi g hg hgi K hK hKX partners hPartners hHit
  let Q := S.denominator i / g
  let I := (Icc 1 ⌊K⌋₊).filter (fun k : ℕ => Q ∣ k)
  let F (k : ℕ) := k.divisors.biUnion (fun d => S.denominatorFiber (g * d))
  have hX : 0 < x.X := by linarith [x.two_le]
  have hQ : 0 < Q := Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp (S.dirichlet i hi).1).1 hgi) hg
  have hQR : (0 : ℝ) < Q := Nat.cast_pos.mpr hQ
  have hCount : (I.card : ℝ) ≤ K / (Q : ℝ) := by
    let J := Icc 1 ⌊K / (Q : ℝ)⌋₊
    have hTo : Set.MapsTo (fun k : ℕ => k / Q) ↑I ↑J := by
      intro k hk
      obtain ⟨hkr, hd⟩ := mem_filter.mp hk
      obtain ⟨hk₁, hk₂⟩ := mem_Icc.mp hkr
      obtain ⟨y, rfl⟩ := hd
      change Q * y / Q ∈ J
      rw [Nat.mul_comm Q y, Nat.mul_div_cancel _ hQ]
      have hy : y ≠ 0 := by
        intro he
        simp [he] at hk₁
      refine mem_Icc.mpr ⟨Nat.pos_of_ne_zero hy, Nat.le_floor ((le_div_iff₀ hQR).mpr ?_)⟩
      have h := (Nat.le_floor_iff hK).mp hk₂
      simpa only [Nat.cast_mul, mul_comm] using h
    have hInj : Set.InjOn (fun k : ℕ => k / Q) ↑I := by
      intro k hk l hl heq
      have hkD := (mem_filter.mp hk).2
      have hlD := (mem_filter.mp hl).2
      change k / Q = l / Q at heq
      exact (Nat.div_mul_cancel hkD).symm.trans ((congrArg (· * Q) heq).trans (Nat.div_mul_cancel hlD))
    have h := Finset.card_le_card_of_injOn _ hTo hInj
    have h' : I.card ≤ ⌊K / (Q : ℝ)⌋₊ := by simpa [J, Nat.card_Icc] using h
    exact (Nat.cast_le.mpr h').trans (Nat.floor_le (div_nonneg hK hQR.le))
  have hCover : partners ⊆ I.biUnion F := by
    intro j hj
    obtain ⟨hgd, k, hk, hkK, hki, hkj⟩ := hHit j hj
    refine mem_biUnion.mpr ⟨k, mem_filter.mpr ⟨mem_Icc.mpr ⟨hk, Nat.le_floor hkK⟩, hki⟩, ?_⟩
    refine mem_biUnion.mpr ⟨S.denominator j / g, Nat.mem_divisors.mpr ⟨hkj, hk.ne'⟩, ?_⟩
    exact mem_filter.mpr ⟨hPartners hj, by rw [mul_comm, Nat.div_mul_cancel hgd]⟩
  let B := D * C * x.X ^ (min S.layer.a S.layer.b + η + ε)
  have hF (k : ℕ) (hk : k ∈ I) : ((F k).card : ℝ) ≤ B := by
    have hkX := ((Nat.le_floor_iff hK).mp (mem_Icc.mp (mem_filter.mp hk).1).2).trans hKX
    have hDivX := (hDiv k).trans (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow (Nat.cast_nonneg _) hkX hε.le) hD.le)
    let A := C * x.X ^ (min S.layer.a S.layer.b + η)
    calc
      _ ≤ ∑ d ∈ k.divisors, ((S.denominatorFiber (g * d)).card : ℝ) := by
        exact_mod_cast (card_biUnion_le (s := k.divisors) (t := fun d => S.denominatorFiber (g * d)))
      _ ≤ ∑ _ ∈ k.divisors, A := sum_le_sum (fun d _ => hBound.1 (g * d))
      _ = (k.divisors.card : ℝ) * A := by rw [sum_const, nsmul_eq_mul]
      _ ≤ (D * x.X ^ ε) * A := mul_le_mul_of_nonneg_right hDivX (by dsimp [A]; positivity)
      _ = _ := by
        dsimp only [B, A]
        rw [Real.rpow_add hX (min S.layer.a S.layer.b + η) ε]
        ring
  calc
    _ ≤ ∑ k ∈ I, ((F k).card : ℝ) := by
      exact_mod_cast (card_le_card hCover).trans (card_biUnion_le (s := I) (t := F))
    _ ≤ ∑ _ ∈ I, B := sum_le_sum hF
    _ = (I.card : ℝ) * B := by rw [sum_const, nsmul_eq_mul]
    _ ≤ (K / (Q : ℝ)) * B := mul_le_mul_of_nonneg_right hCount (by dsimp [B]; positivity)
    _ = _ := mul_comm _ _

end DualHeightSamples

end LeanGoldbach
