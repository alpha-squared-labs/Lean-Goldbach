/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRoughPrefix
import Mathlib.Analysis.Fourier.ZMod

/-! Exact separation of the integer order conditions in the divisor prefix. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Indicator that the first differing binary digit from the top is zero on the left and one on the right at position j. -/
private def binaryOrderBit (j u v : ℕ) : ℂ :=
  if u / 2 ^ (j + 1) = v / 2 ^ (j + 1) ∧ (u / 2 ^ j) % 2 = 0 ∧ (v / 2 ^ j) % 2 = 1 then 1 else 0
/-- Splits strict integer order into order of the halved numbers and the last-bit tie breaker. -/
private theorem binaryOrder_step (u v : ℕ) :
    (if u < v then (1 : ℂ) else 0) = (if u / 2 < v / 2 then 1 else 0) +
      (if u / 2 = v / 2 ∧ u % 2 = 0 ∧ v % 2 = 1 then 1 else 0) := by
  have hu := Nat.mod_lt u (by decide : 0 < 2)
  have hv := Nat.mod_lt v (by decide : 0 < 2)
  have hu' := Nat.div_add_mod u 2
  have hv' := Nat.div_add_mod v 2
  by_cases h : u / 2 < v / 2
  · have hUV : u < v := by omega
    simp [h, hUV, h.ne]
  · have hEquiv : u < v ↔ u / 2 = v / 2 ∧ u % 2 = 0 ∧ v % 2 = 1 := by omega
    simp only [ite_eq_right h, zero_add, hEquiv]
/-- Expands strict order through K binary levels with a remaining comparison of leading quotients. -/
private theorem binaryOrder_eq_cut_add_sum (K u v : ℕ) :
    (if u < v then (1 : ℂ) else 0) = (if u / 2 ^ K < v / 2 ^ K then 1 else 0) +
      ∑ j ∈ range K, binaryOrderBit j u v := by
  induction K with
  | zero => simp
  | succ K ih =>
    have h := binaryOrder_step (u / 2 ^ K) (v / 2 ^ K)
    simp only [Nat.div_div_eq_div_mul, ← Nat.pow_succ] at h
    change (if u / 2 ^ K < v / 2 ^ K then (1 : ℂ) else 0) =
      (if u / 2 ^ (K + 1) < v / 2 ^ (K + 1) then 1 else 0) + binaryOrderBit K u v at h
    rw [ih, h, Finset.sum_range_succ]
    ring
/-- On bounded inputs strict order is the sum of the finitely many first-differing-bit indicators. -/
private theorem binaryOrder_eq_sum {N u v : ℕ} (hu : u < N) (hv : v < N) :
    (if u < v then (1 : ℂ) else 0) = ∑ j ∈ range (Nat.log 2 N + 1), binaryOrderBit j u v := by
  have hN := Nat.lt_pow_succ_log_self (by decide : 1 < 2) N
  rw [binaryOrder_eq_cut_add_sum (Nat.log 2 N + 1) u v,
    Nat.div_eq_of_lt (hu.trans hN), Nat.div_eq_of_lt (hv.trans hN)]
  simp
/-- Additive character orthogonality represents equality of the bounded integer quotients. -/
private theorem binaryOrder_eq_characters {N : ℕ} [NeZero N] {u v : ℕ} (hu : u < N) (hv : v < N) :
    (if u = v then (1 : ℂ) else 0) = (N : ℂ)⁻¹ * ∑ h : ZMod N,
      ZMod.stdAddChar (h * (u : ZMod N)) * ZMod.stdAddChar (-(h * (v : ZMod N))) := by
  let d := (u : ZMod N) - (v : ZMod N)
  have hEq : d = 0 ↔ u = v := by
    rw [show d = (u : ZMod N) - (v : ZMod N) from rfl, sub_eq_zero]
    refine ⟨fun h => ?_, fun h => by rw [h]⟩
    have h' := congrArg ZMod.val h
    rwa [ZMod.val_natCast_of_lt hu, ZMod.val_natCast_of_lt hv] at h'
  have hTerm (h : ZMod N) : ZMod.stdAddChar (h * (u : ZMod N)) * ZMod.stdAddChar (-(h * (v : ZMod N))) =
      ZMod.stdAddChar (h * d) := by
    rw [← AddChar.map_add_eq_mul]
    congr 1
    unfold d
    ring
  simp_rw [hTerm]
  rw [AddChar.sum_mulShift d (ZMod.isPrimitive_stdAddChar N), ZMod.card]
  by_cases h : u = v
  · simp [h, hEq.mpr h, Nat.cast_ne_zero.mpr (NeZero.ne N)]
  · simp [h, not_congr hEq |>.mpr h]
/-- Left character factor for a binary comparison, supported on a zero bit. -/
def binaryOrderLeft (j : ℕ) {N : ℕ} [NeZero N] (h : ZMod N) (u : ℕ) : ℂ :=
  if (u / 2 ^ j) % 2 = 0 then ZMod.stdAddChar (h * ((u / 2 ^ (j + 1) : ℕ) : ZMod N)) else 0
/-- Right conjugate character factor for a binary comparison, supported on a one bit. -/
def binaryOrderRight (j : ℕ) {N : ℕ} [NeZero N] (h : ZMod N) (v : ℕ) : ℂ :=
  if (v / 2 ^ j) % 2 = 1 then ZMod.stdAddChar (-(h * ((v / 2 ^ (j + 1) : ℕ) : ZMod N))) else 0
/-- The left comparison factor has norm at most one. -/
theorem norm_binaryOrderLeft_le_one {N : ℕ} [NeZero N] (j : ℕ) (h : ZMod N) (u : ℕ) :
    ‖binaryOrderLeft j h u‖ ≤ 1 := by
  unfold binaryOrderLeft
  split_ifs
  · rw [ZMod.stdAddChar_apply, Circle.norm_coe]
  · simp
/-- The right comparison factor has norm at most one. -/
theorem norm_binaryOrderRight_le_one {N : ℕ} [NeZero N] (j : ℕ) (h : ZMod N) (v : ℕ) :
    ‖binaryOrderRight j h v‖ ≤ 1 := by
  unfold binaryOrderRight
  split_ifs
  · rw [ZMod.stdAddChar_apply, Circle.norm_coe]
  · simp

/-- At each possible highest unequal bit, equality of the higher prefix is
detected by finite character orthogonality. The two digit conditions stay on
their respective sides of the bilinear product. -/
theorem nat_lt_indicator_separation {N : ℕ} [NeZero N] {u v : ℕ} (hu : u < N) (hv : v < N) :
    (if u < v then (1 : ℂ) else 0) = ∑ j ∈ range (Nat.log 2 N + 1), ∑ h : ZMod N,
      (N : ℂ)⁻¹ * (binaryOrderLeft j h u * binaryOrderRight j h v) := by
  rw [binaryOrder_eq_sum hu hv]
  refine Finset.sum_congr rfl fun j _ => ?_
  unfold binaryOrderBit binaryOrderLeft binaryOrderRight
  by_cases hU : (u / 2 ^ j) % 2 = 0 <;> by_cases hV : (v / 2 ^ j) % 2 = 1
  · simp only [hU, hV, and_true, ite_true]
    rw [← Finset.mul_sum]
    exact binaryOrder_eq_characters (u := u / 2 ^ (j + 1)) (v := v / 2 ^ (j + 1))
      ((Nat.div_le_self _ _).trans_lt hu) ((Nat.div_le_self _ _).trans_lt hv)
  · simp [hU, hV]
  · simp [hU, hV]
  · simp [hU, hV]

/-- The normalized character sum costs one unit of total amplitude per bit. -/
theorem nat_lt_indicator_amplitudeSum (N : ℕ) [NeZero N] :
    (∑ _j ∈ range (Nat.log 2 N + 1), ∑ _h : ZMod N, ‖(N : ℂ)⁻¹‖) = ((Nat.log 2 N + 1 : ℕ) : ℝ) := by
  have hN : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne N)
  simp only [norm_inv, Complex.norm_natCast, Finset.sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul,
    mul_inv_cancel₀ hN, Finset.card_range, mul_one]
/-- The number of binary comparison levels costs at most any positive power of X for large X. -/
theorem eventually_hardSeparation_amplitude_le_rpow {η : ℝ} (hη : 0 < η) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ((Nat.log 2 (x.H0 + 2) + 1 : ℕ) : ℝ) ≤ x.X ^ η := by
  let C : ℝ := 1 + 3 / Real.log 2
  have hLog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hC : 1 ≤ C := le_add_of_nonneg_right (div_nonneg (by norm_num) hLog2.le)
  obtain ⟨Y, hY, hLogPow⟩ := Scale.eventually_log_pow_le_rpow 2 1 one_pos
  obtain ⟨Z, _, hLogη⟩ := Scale.eventually_log_pow_le_rpow 2 η hη
  refine ⟨max Y (max Z (Real.exp C)), hY.trans (le_max_left _ _), fun x hx => ?_⟩
  have hYC := (le_max_left Y (max Z (Real.exp C))).trans hx
  have hZC := (le_max_left Z (Real.exp C)).trans ((le_max_right Y (max Z (Real.exp C))).trans hx)
  have hC' := (le_max_right Z (Real.exp C)).trans ((le_max_right Y (max Z (Real.exp C))).trans hx)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hLog : C ≤ x.log := by
    have h := Real.log_le_log (Real.exp_pos C) (hC'.trans (by linarith [x.two_le] : x.X ≤ 2 * x.X))
    simpa only [Scale.log, Real.log_exp] using h
  have hH : (x.H0 : ℝ) ≤ x.X ^ 2 := calc
    _ ≤ x.X * x.log ^ 2 := Nat.floor_le (mul_nonneg hX.le (sq_nonneg _))
    _ ≤ x.X * x.X := mul_le_mul_of_nonneg_left (by simpa only [Real.rpow_one] using hLogPow x hYC) hX.le
    _ = _ := (pow_two _).symm
  have hN : ((x.H0 + 2 : ℕ) : ℝ) ≤ x.X ^ 3 := calc
    _ ≤ x.X ^ 2 + 2 := by push_cast; exact add_le_add_left hH _
    _ ≤ 2 * x.X ^ 2 := by nlinarith only [x.two_le, sq_nonneg (x.X - 1)]
    _ ≤ x.X * x.X ^ 2 := mul_le_mul_of_nonneg_right x.two_le (sq_nonneg _)
    _ = _ := by ring
  have hPow : (2 : ℝ) ^ Nat.log 2 (x.H0 + 2) ≤ ((x.H0 + 2 : ℕ) : ℝ) := by
    exact_mod_cast Nat.pow_log_le_self 2 (by omega : x.H0 + 2 ≠ 0)
  have hRaw := Real.log_le_log (pow_pos (by norm_num : (0 : ℝ) < 2) _) (hPow.trans hN)
  rw [Real.log_pow, Real.log_pow] at hRaw
  have hLogX : Real.log x.X ≤ x.log := Real.log_le_log hX (by linarith [x.two_le])
  have hRaw' : ((Nat.log 2 (x.H0 + 2) : ℕ) : ℝ) ≤ (3 / Real.log 2) * x.log := calc
    _ ≤ 3 * x.log / Real.log 2 := (le_div_iff₀ hLog2).mpr (by norm_num at hRaw; linarith only [hRaw, hLogX])
    _ = _ := by ring
  calc
    _ ≤ C * x.log := by
      dsimp only [C]
      rw [add_mul, one_mul]
      push_cast
      linarith only [hRaw', hC.trans hLog]
    _ ≤ x.log * x.log := mul_le_mul_of_nonneg_right hLog (zero_le_one.trans (hC.trans hLog))
    _ = x.log ^ 2 := (pow_two _).symm
    _ ≤ _ := hLogη x hZC
/-- Least prime factor of a nonunit cofactor, using a sentinel beyond the cutoff for the unit. -/
def cofactorLeastPrimeOrTop (B d : ℕ) : ℕ := if d = 1 then B + 1 else d.minFac
/-- The least-factor encoding of a bounded cofactor is within the chosen character modulus. -/
private theorem cofactorLeastPrimeOrTop_lt {B d : ℕ} (hd : 0 < d) (hB : d ≤ B) :
    cofactorLeastPrimeOrTop B d < B + 2 := by
  unfold cofactorLeastPrimeOrTop
  split_ifs
  · omega
  · exact (Nat.minFac_le hd).trans_lt (by omega)
/-- The least-factor test encodes strict order against every prime divisor, including for the unit cofactor. -/
theorem primeFactors_lt_cofactorLeastPrimeOrTop {B q d : ℕ} (hq : q ≤ B) (hd : 0 < d) :
    (∀ a ∈ d.primeFactors, q < a) ↔ q < cofactorLeastPrimeOrTop B d := by
  unfold cofactorLeastPrimeOrTop
  by_cases h : d = 1
  · subst d
    simp only [ite_true, Nat.primeFactors_one]
    simp [Nat.lt_succ_of_le hq]
  · rw [ite_eq_right h]
    have hMin : q + 1 ≤ d.minFac ↔ ∀ a, a.Prime → a ∣ d → q + 1 ≤ a := by
      simpa only [h, false_or] using (Nat.le_minFac (m := q + 1) (n := d))
    change (∀ a ∈ d.primeFactors, q + 1 ≤ a) ↔ q + 1 ≤ d.minFac
    rw [hMin]
    simp only [Nat.mem_primeFactors_of_ne_zero hd.ne', and_imp]

/-- The hard growth and divisor-prefix conditions are separated exactly.
The arbitrary left mask permits the quotient cut, the first-crossing cut,
and the divisor-order conditions that involve only the left coordinates. -/
theorem cofactorOrderMask_separation {B q d : ℕ} (hq : q ≤ B) (hd : 0 < d) (hB : d ≤ B)
    (P : Prop) [Decidable P] :
    (if P ∧ (∀ a ∈ d.primeFactors, q < a) then (1 : ℂ) else 0) =
      ∑ j ∈ range (Nat.log 2 (B + 2) + 1), ∑ h : ZMod (B + 2), ((B + 2 : ℕ) : ℂ)⁻¹ *
        ((if P then binaryOrderLeft j h q else 0) * binaryOrderRight j h (cofactorLeastPrimeOrTop B d)) := by
  by_cases hP : P
  · simp only [hP, true_and, ite_true, primeFactors_lt_cofactorLeastPrimeOrTop hq hd]
    exact nat_lt_indicator_separation (show q < B + 2 by omega) (cofactorLeastPrimeOrTop_lt hd hB)
  · simp [hP]
/-- Conditions on the quotient, prime prefix and crossing prime defining the left short-prefix factor. -/
abbrev cubeRootShortPrefixLeftCondition (x : Scale) (s : DualHeightParameters) {c : CubeRootCase}
    (p : CubeRootParameters c) (v d₁ q : ℕ) : Prop :=
  v < s.longTypeICutoff x ∧ (v : ℝ) < x.X ^ p.lower ∧ (v : ℝ) * d₁ < x.X ^ p.lower ∧
    x.X ^ p.lower ≤ (v : ℝ) * d₁ * q ∧ ∀ a ∈ d₁.primeFactors, a < q

/-- Specialize the finite character separation to the actual short-quotient
prefix, keeping the pivot and its cutoff conditions in the first factor. -/
theorem cubeRootShortPrefixIndicator_separation (x : Scale) (s : DualHeightParameters) {c : CubeRootCase}
    (p : CubeRootParameters c) (v d₁ q d₂ : ℕ) (hq : q ≤ x.H0) (hd₂ : 0 < d₂) (hD₂ : d₂ ≤ x.H0) :
    (if cubeRootShortPrefixLeftCondition x s p v d₁ q ∧ (∀ a ∈ d₂.primeFactors, q < a) then (1 : ℂ) else 0) =
      ∑ j ∈ range (Nat.log 2 (x.H0 + 2) + 1), ∑ h : ZMod (x.H0 + 2), ((x.H0 + 2 : ℕ) : ℂ)⁻¹ *
        ((if cubeRootShortPrefixLeftCondition x s p v d₁ q then binaryOrderLeft j h q else 0) *
          binaryOrderRight j h (cofactorLeastPrimeOrTop x.H0 d₂)) := by
  classical
  exact cofactorOrderMask_separation hq hd₂ hD₂ _

/-- The exact product cutoff compares the right factor to the integral
quotient of the cutoff by the left factor. The modulus remains fixed as the
cutoff varies up to the common bound. -/
theorem nat_product_le_cutoff_indicator_separation {M B m n : ℕ} (hB : B ≤ M) (hm : 0 < m) (hn : n ≤ M) :
    (if m * n ≤ B then (1 : ℂ) else 0) =
      ∑ j ∈ range (Nat.log 2 (M + 2) + 1), ∑ h : ZMod (M + 2), ((M + 2 : ℕ) : ℂ)⁻¹ *
        (binaryOrderRight j h (B / m + 1) * binaryOrderLeft j h n) := by
  have hCut : m * n ≤ B ↔ n < B / m + 1 := by
    rw [Nat.lt_succ_iff, Nat.le_div_iff_mul_le hm, Nat.mul_comm]
  have hLeft : B / m + 1 < M + 2 := by
    have h := Nat.div_le_self B m
    omega
  simp only [hCut]
  have h := nat_lt_indicator_separation (show n < M + 2 by omega) hLeft
  simpa only [mul_comm (binaryOrderLeft _ _ _)] using h
/-- Separates the strict lower product cutoff into bounded left and right character factors. -/
theorem nat_cutoff_lt_product_indicator_separation {M B m n : ℕ} (hB : B ≤ M) (hm : 0 < m) (hn : n ≤ M) :
    (if B < m * n then (1 : ℂ) else 0) =
      ∑ j ∈ range (Nat.log 2 (M + 2) + 1), ∑ h : ZMod (M + 2), ((M + 2 : ℕ) : ℂ)⁻¹ *
        (binaryOrderLeft j h (B / m) * binaryOrderRight j h n) := by
  have hCut : B < m * n ↔ B / m < n := by
    simp only [← not_le, Nat.le_div_iff_mul_le hm, Nat.mul_comm (m := n) (n := m)]
  have hLeft : B / m < M + 2 := by
    have h := Nat.div_le_self B m
    omega
  simp only [hCut]
  exact nat_lt_indicator_separation hLeft (show n < M + 2 by omega)
/-- Separates the weak upper product cutoff into bounded left and right character factors. -/
theorem nat_product_le_indicator_separation {B m n : ℕ} (hm : 0 < m) (hn : n ≤ B) :
    (if m * n ≤ B then (1 : ℂ) else 0) =
      ∑ j ∈ range (Nat.log 2 (B + 2) + 1), ∑ h : ZMod (B + 2), ((B + 2 : ℕ) : ℂ)⁻¹ *
        (binaryOrderRight j h (B / m + 1) * binaryOrderLeft j h n) :=
  nat_product_le_cutoff_indicator_separation le_rfl hm hn

/-- Impose the prefix crossing and the total frequency cutoff in the same
finite separated sum. Both factors and both character amplitudes are explicit. -/
theorem cofactorOrderProductMask_separation {B q d m n : ℕ} (hq : q ≤ B) (hd : 0 < d) (hD : d ≤ B)
    (hm : 0 < m) (hn : n ≤ B) (P : Prop) [Decidable P] :
    (if (P ∧ (∀ a ∈ d.primeFactors, q < a)) ∧ m * n ≤ B then (1 : ℂ) else 0) =
      ∑ j ∈ range (Nat.log 2 (B + 2) + 1), ∑ h : ZMod (B + 2),
        ∑ l ∈ range (Nat.log 2 (B + 2) + 1), ∑ k : ZMod (B + 2),
          (((B + 2 : ℕ) : ℂ)⁻¹ * ((B + 2 : ℕ) : ℂ)⁻¹) *
            (((if P then binaryOrderLeft j h q else 0) * binaryOrderRight l k (B / m + 1)) *
              (binaryOrderRight j h (cofactorLeastPrimeOrTop B d) * binaryOrderLeft l k n)) := by
  have hBoth : (if (P ∧ (∀ a ∈ d.primeFactors, q < a)) ∧ m * n ≤ B then (1 : ℂ) else 0) =
      (if P ∧ (∀ a ∈ d.primeFactors, q < a) then (1 : ℂ) else 0) * (if m * n ≤ B then 1 else 0) := by
    by_cases h₁ : P ∧ (∀ a ∈ d.primeFactors, q < a)
    · by_cases h₂ : m * n ≤ B
      · rw [ite_eq_left (And.intro h₁ h₂), ite_eq_left h₁, ite_eq_left h₂, one_mul]
      · have h := fun h : (P ∧ (∀ a ∈ d.primeFactors, q < a)) ∧ m * n ≤ B => h₂ h.2
        rw [ite_eq_right h, ite_eq_left h₁, ite_eq_right h₂, mul_zero]
    · have h := fun h : (P ∧ (∀ a ∈ d.primeFactors, q < a)) ∧ m * n ≤ B => h₁ h.1
      rw [ite_eq_right h, ite_eq_right h₁, zero_mul]
  rw [hBoth, cofactorOrderMask_separation hq hd hD P, nat_product_le_indicator_separation hm hn]
  simp_rw [Finset.sum_mul]
  simp_rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
    Finset.sum_congr rfl (fun _ _ => by ring)
/-- Computes the total absolute coefficient weight of the two separated binary comparisons. -/
theorem cofactorOrderProductMask_amplitudeSum (B : ℕ) :
    (∑ _j ∈ range (Nat.log 2 (B + 2) + 1), ∑ _h : ZMod (B + 2),
      ∑ _l ∈ range (Nat.log 2 (B + 2) + 1), ∑ _k : ZMod (B + 2),
        ‖(((B + 2 : ℕ) : ℂ)⁻¹ * ((B + 2 : ℕ) : ℂ)⁻¹)‖) = ((Nat.log 2 (B + 2) + 1 : ℕ) : ℝ) ^ 2 := by
  rw [pow_two, ← nat_lt_indicator_amplitudeSum (B + 2)]
  simp only [norm_mul, Finset.sum_mul, Finset.mul_sum]

end LeanGoldbach
