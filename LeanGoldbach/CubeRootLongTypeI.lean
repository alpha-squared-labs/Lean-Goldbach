/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootTypeI
import LeanGoldbach.CubeRootRoughEuler

/-! Grouping the long free cofactor after the smooth rough weight has been opened. -/

noncomputable section

open Finset
open scoped NNReal

namespace LeanGoldbach
/-- Integer lower cutoff on the long variable of a Type I sum. -/
def DualHeightParameters.longTypeICutoff (p : DualHeightParameters) (x : Scale) : ℕ :=
  ⌈x.X ^ (1 / 4 + p.delta / 2 + p.sigma)⌉₊
/-- The long-variable cutoff is at least one. -/
theorem DualHeightParameters.one_le_longTypeICutoff (p : DualHeightParameters) (x : Scale) :
    1 ≤ p.longTypeICutoff x := by
  exact_mod_cast (Real.one_le_rpow (by linarith [x.two_le] : 1 ≤ x.X)
    (by linarith only [p.delta_ge, p.sigma_pos] : 0 ≤ 1 / 4 + p.delta / 2 + p.sigma)).trans
    (Nat.le_ceil _)
/-- Above sufficiently large scales the allowed outer length stays below the Type I power threshold. -/
theorem DualHeightParameters.eventually_longTypeI_outerLength_le (p : DualHeightParameters) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      ((x.H0 / p.longTypeICutoff x : ℕ) : ℝ) ≤ x.X ^ (3 / 4 - p.delta / 2 - p.sigma / 2) := by
  obtain ⟨Y, hY, hLog⟩ := Scale.eventually_log_pow_le_rpow 2 (p.sigma / 2) (half_pos p.sigma_pos)
  refine ⟨Y, hY, fun x hx => ?_⟩
  let k := 1 / 4 + p.delta / 2 + p.sigma
  let L := p.longTypeICutoff x
  let M := x.H0 / L
  have hX : 0 < x.X := by linarith [x.two_le]
  have hN : (M : ℝ) * (L : ℝ) ≤ x.H0 := by
    exact_mod_cast Nat.div_mul_le_self x.H0 L
  have hCeil : x.X ^ k ≤ (L : ℝ) := Nat.le_ceil _
  have hMul : (M : ℝ) * x.X ^ k ≤ x.X * x.log ^ 2 :=
    (mul_le_mul_of_nonneg_left hCeil (Nat.cast_nonneg _)).trans (hN.trans (Nat.floor_le (by positivity)))
  calc
    (M : ℝ) ≤ (x.X * x.log ^ 2) / x.X ^ k :=
      (le_div_iff₀ (Real.rpow_pos_of_pos hX k)).mpr hMul
    _ ≤ (x.X * x.X ^ (p.sigma / 2)) / x.X ^ k := div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_left (hLog x hx) hX.le) (Real.rpow_nonneg hX.le _)
    _ = x.X ^ (3 / 4 - p.delta / 2 - p.sigma / 2) := by
      calc
        _ = x.X ^ (1 : ℝ) * x.X ^ (p.sigma / 2) / x.X ^ k := by rw [Real.rpow_one]
        _ = _ := by
          rw [← Real.rpow_add hX, ← Real.rpow_sub hX]
          congr 1
          dsimp only [k]
          ring
/-- Indices having a fixed outer product in the Type I box. -/
private def longTypeIFiber {ι : Type*} (I : Finset ι) (outer : ι → ℕ) (m : ℕ) : Finset ι :=
  I.filter (fun t => outer t = m)

/-- Group indices with the same outer product and divide their summed inner weights by the larger
of one and the fiber size. The outer coefficient is this same factor, including on empty fibers. -/
def cubeRootLongTypeIBox {ι : Type*} (x : Scale) (L : ℕ) (I : Finset ι)
    (outer : ι → ℕ) (weight : ι → ℕ → ℂ) : CubeRootTypeIBox where
  M := x.H0 / L
  outerCoefficient m := (max 1 (longTypeIFiber I outer m).card : ℕ)
  lo _ := L - 1
  hi m := x.H0 / m
  weight m j := (∑ t ∈ longTypeIFiber I outer m, weight t j) /
    ((max 1 (longTypeIFiber I outer m).card : ℕ) : ℂ)
/-- Unfolds the Type I box as a sum over the original outer indices and their long inner intervals. -/
theorem cubeRootLongTypeIBox_value {ι : Type*} (x : Scale) (L : ℕ) (I : Finset ι)
    (outer : ι → ℕ) (weight : ι → ℕ → ℂ) (θ : Circle)
    (hOuter : ∀ t ∈ I, outer t ∈ Icc 1 (x.H0 / L)) :
    (cubeRootLongTypeIBox x L I outer weight).value x θ =
      ∑ t ∈ I, ∑ j ∈ Ioc (L - 1) (x.H0 / outer t),
        weight t j * (x.damping (outer t * j : ℕ) : ℂ) * frequency (↑(outer t * j : ℕ)) θ := by
  let G (t : ι) := ∑ j ∈ Ioc (L - 1) (x.H0 / outer t),
    weight t j * (x.damping (outer t * j : ℕ) : ℂ) * frequency (↑(outer t * j : ℕ)) θ
  have hMap : Set.MapsTo outer ↑I ↑(Icc 1 (x.H0 / L)) := hOuter
  change _ = ∑ t ∈ I, G t
  rw [← Finset.sum_fiberwise_of_maps_to hMap G]
  refine Finset.sum_congr rfl fun m _ => ?_
  let U := longTypeIFiber I outer m
  let A : ℂ := (max 1 U.card : ℕ)
  have hA : A ≠ 0 := by
    dsimp only [A]
    exact_mod_cast (zero_lt_one.trans_le (le_max_left 1 U.card)).ne'
  let d (j : ℕ) : ℂ := x.damping (m * j : ℕ)
  let f (j : ℕ) := frequency (↑(m * j : ℕ)) θ
  let J := Ioc (L - 1) (x.H0 / m)
  change A * (∑ j ∈ J, (∑ t ∈ U, weight t j) / A * d j * f j) = ∑ t ∈ U, G t
  calc
    _ = ∑ j ∈ J, (∑ t ∈ U, weight t j) * d j * f j := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← mul_assoc A, ← mul_assoc A, mul_div_cancel₀ _ hA]
    _ = ∑ t ∈ U, ∑ j ∈ J, weight t j * d j * f j := by
      simp_rw [Finset.sum_mul]
      rw [Finset.sum_comm]
    _ = _ := by
      refine Finset.sum_congr rfl fun t ht => ?_
      have ht' : outer t = m := (Finset.mem_filter.mp ht).2
      simp only [G, ht', J, d, f]
/-- The fibre and variation hypotheses yield the required Type I coefficient bounds. -/
theorem cubeRootLongTypeIBox_weightsBounded {ι : Type*} (x : Scale) (L B : ℕ) {η : ℝ} (hη : 0 ≤ η)
    (I : Finset ι) (outer : ι → ℕ) (weight : ι → ℕ → ℂ)
    (hCount : ∀ m ∈ Icc 1 (x.H0 / L), ((I.filter (fun t => outer t = m)).card : ℝ) ≤ x.X ^ η)
    (hWeight : ∀ t ∈ I, ‖weight t (x.H0 / outer t)‖ +
      ∑ j ∈ Ico 1 (x.H0 / outer t), ‖weight t (j + 1) - weight t j‖ ≤ x.log ^ B) :
    (cubeRootLongTypeIBox x L I outer weight).WeightsBounded x B η := by
  intro m hm
  let U := longTypeIFiber I outer m
  let A : ℝ := (max 1 U.card : ℕ)
  let W (j : ℕ) : ℂ := (∑ t ∈ U, weight t j) / (A : ℂ)
  let J := Ico 1 (x.H0 / m)
  have hA₁ : 1 ≤ A := by
    dsimp only [A]
    exact_mod_cast le_max_left 1 U.card
  have hA : 0 < A := zero_lt_one.trans_le hA₁
  have hACard : (U.card : ℝ) ≤ A := by
    dsimp only [A]
    exact_mod_cast le_max_right 1 U.card
  have hX : 1 ≤ x.X := by linarith [x.two_le]
  have hLog : 0 ≤ x.log := Real.log_nonneg (by linarith [x.two_le])
  constructor
  · change ‖(A : ℂ)‖ ≤ x.X ^ η
    rw [Complex.norm_real, Real.norm_of_nonneg hA.le]
    exact_mod_cast max_le (Real.one_le_rpow hX hη) (hCount m hm)
  · change ‖W (x.H0 / m)‖ + ∑ j ∈ J, ‖W (j + 1) - W j‖ ≤ x.log ^ B
    have hBound (v : ι → ℂ) : ‖(∑ t ∈ U, v t) / (A : ℂ)‖ ≤ (∑ t ∈ U, ‖v t‖) / A := by
      rw [norm_div, Complex.norm_real, Real.norm_of_nonneg hA.le]
      exact div_le_div_of_nonneg_right (norm_sum_le _ _) hA.le
    have hDiff (j : ℕ) : ‖W (j + 1) - W j‖ ≤ (∑ t ∈ U, ‖weight t (j + 1) - weight t j‖) / A := by
      dsimp only [W]
      rw [← sub_div, ← Finset.sum_sub_distrib]
      exact hBound _
    calc
      _ ≤ (∑ t ∈ U, ‖weight t (x.H0 / m)‖) / A +
          ∑ j ∈ J, (∑ t ∈ U, ‖weight t (j + 1) - weight t j‖) / A :=
        add_le_add (hBound _) (Finset.sum_le_sum fun j _ => hDiff j)
      _ = (∑ t ∈ U, (‖weight t (x.H0 / m)‖ +
          ∑ j ∈ J, ‖weight t (j + 1) - weight t j‖)) / A := by
        rw [← Finset.sum_div, ← add_div, Finset.sum_comm (s := J), ← Finset.sum_add_distrib]
      _ ≤ ((U.card : ℝ) * x.log ^ B) / A := by
        apply div_le_div_of_nonneg_right _ hA.le
        rw [← nsmul_eq_mul, ← Finset.sum_const]
        refine Finset.sum_le_sum fun t ht => ?_
        obtain ⟨htI, htM⟩ := Finset.mem_filter.mp ht
        simpa only [htM, J] using hWeight t htI
      _ ≤ _ := (div_le_iff₀ hA).mpr (by
        simpa only [mul_comm] using mul_le_mul_of_nonneg_right hACard (pow_nonneg hLog B))
/-- Reindexes the divisor sum with long quotient as a sum over divisors and quotients separately. -/
private theorem sum_long_divisorQuotients {R : Type*} [AddCommMonoid R] (N L : ℕ) (hL : 1 ≤ L)
    (F : ℕ → ℕ → R) :
    (∑ r ∈ Icc 1 N, ∑ d ∈ r.divisors with L ≤ r / d, F d (r / d)) =
      ∑ d ∈ Icc 1 (N / L), ∑ v ∈ Icc L (N / d), F d v := by
  classical
  rw [Finset.sum_sigma' (Icc 1 N) (fun r => r.divisors.filter (fun d => L ≤ r / d))
    (fun r d => F d (r / d)), Finset.sum_sigma' (Icc 1 (N / L)) (fun d => Icc L (N / d)) F]
  refine Finset.sum_bij' (fun t _ => ⟨t.2, t.1 / t.2⟩) (fun t _ => ⟨t.1 * t.2, t.1⟩) ?_ ?_ ?_ ?_ ?_
  · intro t ht
    obtain ⟨r, d⟩ := t
    obtain ⟨hr, hd⟩ := Finset.mem_sigma.mp ht
    obtain ⟨hd, hv⟩ := Finset.mem_filter.mp hd
    have hd₀ := Nat.pos_of_mem_divisors hd
    have hr₁ := (Finset.mem_Icc.mp hr).2
    have hrEq : d * (r / d) = r := by rw [Nat.mul_comm, Nat.div_mul_cancel (Nat.dvd_of_mem_divisors hd)]
    apply Finset.mem_sigma.mpr
    refine ⟨Finset.mem_Icc.mpr ⟨hd₀, ?_⟩, Finset.mem_Icc.mpr ⟨hv, ?_⟩⟩
    · exact (Nat.le_div_iff_mul_le hL).mpr ((Nat.mul_le_mul_left d hv).trans (hrEq.le.trans hr₁))
    · exact (Nat.le_div_iff_mul_le hd₀).mpr (by rw [Nat.mul_comm, hrEq]; exact hr₁)
  · intro t ht
    obtain ⟨d, v⟩ := t
    obtain ⟨hd, hv⟩ := Finset.mem_sigma.mp ht
    obtain ⟨hd₀, _⟩ := Finset.mem_Icc.mp hd
    obtain ⟨hv₀, hv₁⟩ := Finset.mem_Icc.mp hv
    have hvPos : 0 < v := hL.trans hv₀
    have hr : 0 < d * v := Nat.mul_pos hd₀ hvPos
    have hrN : d * v ≤ N := by rw [Nat.mul_comm]; exact (Nat.le_div_iff_mul_le hd₀).mp hv₁
    apply Finset.mem_sigma.mpr
    refine ⟨Finset.mem_Icc.mpr ⟨hr, hrN⟩, Finset.mem_filter.mpr ⟨?_, ?_⟩⟩
    · exact Nat.mem_divisors.mpr ⟨dvd_mul_right _ _, hr.ne'⟩
    · simpa only [Nat.mul_div_cancel_left _ hd₀] using hv₀
  · intro t ht
    obtain ⟨r, d⟩ := t
    have hd := (Finset.mem_filter.mp (Finset.mem_sigma.mp ht).2).1
    change (⟨d * (r / d), d⟩ : Sigma (fun _ : ℕ => ℕ)) = ⟨r, d⟩
    rw [Nat.mul_comm, Nat.div_mul_cancel (Nat.dvd_of_mem_divisors hd)]
  · intro t ht
    obtain ⟨d, v⟩ := t
    have hd₀ := (Finset.mem_Icc.mp (Finset.mem_sigma.mp ht).1).1
    change (⟨d, d * v / d⟩ : Sigma (fun _ : ℕ => ℕ)) = ⟨d, v⟩
    rw [Nat.mul_div_cancel_left _ hd₀]
  · intro _ _
    rfl

/-- The long part of the divisor expansion of one rough coordinate, with the
other product fixed. The cutoff is imposed on the free quotient. -/
def cubeRootLongRoughSum (x : Scale) (y : ℝ) (L a : ℕ) (weight : ℕ → ℂ) (θ : Circle) : ℂ :=
  ∑ r ∈ Icc 1 (x.H0 / a), ∑ d ∈ r.divisors with L ≤ r / d,
    (cubeRootRoughDivisorWeight y d : ℂ) * weight r *
      (x.damping (a * r : ℕ) : ℂ) * frequency (↑(a * r : ℕ)) θ
/-- Contribution of divisors with quotient below L to the weighted rough exponential sum. -/
def cubeRootShortRoughSum (x : Scale) (y : ℝ) (L a : ℕ) (weight : ℕ → ℂ) (θ : Circle) : ℂ :=
  ∑ r ∈ Icc 1 (x.H0 / a), ∑ d ∈ r.divisors with r / d < L,
    (cubeRootRoughDivisorWeight y d : ℂ) * weight r *
      (x.damping (a * r : ℕ) : ℂ) * frequency (↑(a * r : ℕ)) θ
/-- Damped exponential sum weighted by the smoothed rough integer weight at a fixed outer factor. -/
def cubeRootRoughSum (x : Scale) (y : ℝ) (a : ℕ) (weight : ℕ → ℂ) (θ : Circle) : ℂ :=
  ∑ r ∈ Icc 1 (x.H0 / a), (cubeRootRoughWeight y r : ℂ) * weight r *
    (x.damping (a * r : ℕ) : ℂ) * frequency (↑(a * r : ℕ)) θ
/-- Splits the rough sum at the quotient threshold into its long and short contributions. -/
theorem cubeRootRoughSum_eq_long_add_short (x : Scale) (y : ℝ) (L a : ℕ) (weight : ℕ → ℂ) (θ : Circle) :
    cubeRootRoughSum x y a weight θ =
      cubeRootLongRoughSum x y L a weight θ + cubeRootShortRoughSum x y L a weight θ := by
  unfold cubeRootRoughSum cubeRootLongRoughSum cubeRootShortRoughSum
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [cubeRootRoughWeight_eq_divisorSum, Complex.ofReal_sum]
  simp only [Finset.sum_mul]
  simpa only [not_le] using
    (Finset.sum_filter_add_sum_filter_not r.divisors (fun d => L ≤ r / d)
      (fun d => (cubeRootRoughDivisorWeight y d : ℂ) * weight r *
        (x.damping (a * r : ℕ) : ℂ) * frequency (↑(a * r : ℕ)) θ)).symm
/-- Expresses the short contribution as a sum over divisors and quotients below L. -/
theorem cubeRootShortRoughSum_eq_sum_quotients (x : Scale) (y : ℝ) (L a : ℕ) (weight : ℕ → ℂ) (θ : Circle) :
    cubeRootShortRoughSum x y L a weight θ =
      ∑ d ∈ Icc 1 (x.H0 / a), ∑ v ∈ Icc 1 (x.H0 / a / d) with v < L,
        (cubeRootRoughDivisorWeight y d : ℂ) * weight (d * v) *
          (x.damping (a * (d * v) : ℕ) : ℂ) * frequency (↑(a * (d * v) : ℕ)) θ := by
  let N := x.H0 / a
  let F (d v : ℕ) := (cubeRootRoughDivisorWeight y d : ℂ) * weight (d * v) *
    (x.damping (a * (d * v) : ℕ) : ℂ) * frequency (↑(a * (d * v) : ℕ)) θ
  calc
    _ = ∑ r ∈ Icc 1 N, ∑ d ∈ r.divisors with r / d < L, F d (r / d) := by
      unfold cubeRootShortRoughSum
      refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun d hd => ?_
      have hD : d ∣ r := Nat.dvd_of_mem_divisors (Finset.mem_filter.mp hd).1
      dsimp only [F]
      rw [Nat.mul_div_cancel' hD]
    _ = ∑ r ∈ Icc 1 N, ∑ d ∈ r.divisors with 1 ≤ r / d, if r / d < L then F d (r / d) else 0 := by
      refine Finset.sum_congr rfl fun r hr => ?_
      have hLeft : r.divisors.filter (fun d => 1 ≤ r / d) = r.divisors := Finset.filter_eq_self.mpr fun d hd =>
        Nat.div_pos (Nat.le_of_dvd (mem_Icc.mp hr).1 (Nat.dvd_of_mem_divisors hd)) (Nat.pos_of_mem_divisors hd)
      rw [hLeft, Finset.sum_filter]
    _ = ∑ d ∈ Icc 1 N, ∑ v ∈ Icc 1 (N / d), if v < L then F d v else 0 := by
      simpa only [Nat.div_one] using sum_long_divisorQuotients N 1 le_rfl
        (fun d v => if v < L then F d v else 0)
    _ = _ := by simp only [N, F, Finset.sum_filter]
/-- The product of an outer factor and divisor lies in the short outer range when the quotient is long. -/
private theorem longRough_outer_mem (x : Scale) {L a d : ℕ} (hL : 1 ≤ L) (ha : 1 ≤ a)
    (hd : d ∈ Icc 1 (x.H0 / a / L)) : a * d ∈ Icc 1 (x.H0 / L) := by
  obtain ⟨hd₀, hdN⟩ := Finset.mem_Icc.mp hd
  refine Finset.mem_Icc.mpr ⟨Nat.mul_pos ha hd₀, (Nat.le_div_iff_mul_le hL).mpr ?_⟩
  rw [mul_assoc, Nat.mul_comm a]
  exact (Nat.le_div_iff_mul_le ha).mp ((Nat.le_div_iff_mul_le hL).mp hdN)
/-- Reindexes the long contribution by divisor and quotient, putting the quotient in the Type I inner interval. -/
private theorem cubeRootLongRoughSum_eq_sum_quotients (x : Scale) (y : ℝ) {L a : ℕ} (hL : 1 ≤ L)
    (weight : ℕ → ℂ) (θ : Circle) :
    cubeRootLongRoughSum x y L a weight θ =
      ∑ d ∈ Icc 1 (x.H0 / a / L), ∑ v ∈ Ioc (L - 1) (x.H0 / (a * d)),
        (cubeRootRoughDivisorWeight y d : ℂ) * weight (d * v) *
          (x.damping ((a * d) * v : ℕ) : ℂ) * frequency (↑((a * d) * v : ℕ)) θ := by
  let N := x.H0 / a
  let I := Icc 1 (N / L)
  let F (d v : ℕ) :=
    (cubeRootRoughDivisorWeight y d : ℂ) * weight (d * v) *
      (x.damping (a * (d * v) : ℕ) : ℂ) * frequency (↑(a * (d * v) : ℕ)) θ
  calc
    _ = ∑ r ∈ Icc 1 N, ∑ d ∈ r.divisors with L ≤ r / d, F d (r / d) := by
      unfold cubeRootLongRoughSum
      refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun d hd => ?_
      have hD : d ∣ r := Nat.dvd_of_mem_divisors (Finset.mem_filter.mp hd).1
      dsimp only [F]
      rw [Nat.mul_comm d, Nat.div_mul_cancel hD]
    _ = ∑ d ∈ I, ∑ v ∈ Icc L (N / d), F d v := sum_long_divisorQuotients N L hL F
    _ = _ := by
      refine Finset.sum_congr rfl fun d _ => ?_
      have hInterval : Icc L (N / d) = Ioc (L - 1) (x.H0 / (a * d)) := by
        rw [show N / d = x.H0 / (a * d) from Nat.div_div_eq_div_mul _ _ _]
        ext v
        simp only [mem_Icc, mem_Ioc]
        omega
      rw [hInterval]
      simp only [F, Nat.mul_assoc]
/-- Realizes the rough sum with long quotient as a Type I box. -/
theorem cubeRootLongRoughSum_eq_typeIBox (x : Scale) (y : ℝ) {L a : ℕ} (hL : 1 ≤ L) (ha : 1 ≤ a)
    (weight : ℕ → ℂ) (θ : Circle) :
    cubeRootLongRoughSum x y L a weight θ =
      (cubeRootLongTypeIBox x L (Icc 1 (x.H0 / a / L)) (fun d => a * d)
        (fun d v => (cubeRootRoughDivisorWeight y d : ℂ) * weight (d * v))).value x θ := by
  rw [cubeRootLongTypeIBox_value _ _ _ _ _ _ (fun d hd => longRough_outer_mem x hL ha hd)]
  exact cubeRootLongRoughSum_eq_sum_quotients x y hL weight θ
/-- Outer indices paired with divisors that leave room for a quotient of length at least L. -/
private def longRoughIndices {ι : Type*} (x : Scale) (L : ℕ) (I : Finset ι)
    (outer : ι → ℕ) : Finset (Σ _t : ι, ℕ) :=
  I.sigma fun t => Icc 1 (x.H0 / outer t / L)

/-- All long free quotients with the same outer product are grouped into one
Type I box, including quotients arising from different marked tuples. -/
def cubeRootLongRoughProductsBox {ι : Type*} (x : Scale) (y : ℝ) (L : ℕ) (I : Finset ι)
    (outer : ι → ℕ) (weight : ι → ℕ → ℂ) : CubeRootTypeIBox :=
  cubeRootLongTypeIBox x L (longRoughIndices x L I outer) (fun t => outer t.1 * t.2)
    (fun t v => (cubeRootRoughDivisorWeight y t.2 : ℂ) * weight t.1 (t.2 * v))
/-- The combined product box evaluates to the sum of the individual long rough contributions. -/
theorem cubeRootLongRoughProductsBox_value {ι : Type*} (x : Scale) (y : ℝ) {L : ℕ} (hL : 1 ≤ L)
    (I : Finset ι) (outer : ι → ℕ) (weight : ι → ℕ → ℂ) (θ : Circle)
    (hOuter : ∀ t ∈ I, 1 ≤ outer t) :
    (cubeRootLongRoughProductsBox x y L I outer weight).value x θ =
      ∑ t ∈ I, cubeRootLongRoughSum x y L (outer t) (weight t) θ := by
  have hRange (t : Σ _a : ι, ℕ) (ht : t ∈ longRoughIndices x L I outer) :
      outer t.1 * t.2 ∈ Icc 1 (x.H0 / L) :=
    longRough_outer_mem x hL (hOuter t.1 (mem_sigma.mp ht).1) (mem_sigma.mp ht).2
  unfold cubeRootLongRoughProductsBox
  rw [cubeRootLongTypeIBox_value _ _ _ _ _ _ hRange]
  unfold longRoughIndices
  rw [Finset.sum_sigma]
  exact Finset.sum_congr rfl (fun t _ => (cubeRootLongRoughSum_eq_sum_quotients x y hL (weight t) θ).symm)
/-- Bounds the multiplicity of a fixed outer product by a power of its divisor count. -/
private theorem longRough_productFiber_card_le {k : ℕ} (x : Scale) (L : ℕ)
    (I : Finset (Fin k → ℕ)) (outer : (Fin k → ℕ) → ℕ) {m : ℕ} (hm : 0 < m)
    (hOuter : ∀ t ∈ I, 1 ≤ outer t ∧ ∀ i, t i ∣ outer t) :
    (longTypeIFiber (longRoughIndices x L I outer) (fun t => outer t.1 * t.2) m).card ≤
      m.divisors.card ^ k := by
  let U := longTypeIFiber (longRoughIndices x L I outer) (fun t => outer t.1 * t.2) m
  calc
    _ ≤ (Fintype.piFinset (fun _i : Fin k => m.divisors)).card := by
      apply Finset.card_le_card_of_injOn (fun t : Σ _a : Fin k → ℕ, ℕ => t.1)
      · intro t ht
        obtain ⟨htI, htM⟩ := Finset.mem_filter.mp ht
        refine Fintype.mem_piFinset.mpr fun i => Nat.mem_divisors.mpr ⟨?_, hm.ne'⟩
        exact ((hOuter t.1 (Finset.mem_sigma.mp htI).1).2 i).trans ⟨t.2, htM.symm⟩
      · rintro ⟨a, d⟩ ht ⟨b, e⟩ hu hab
        change a = b at hab
        subst b
        obtain ⟨htI, htM⟩ := Finset.mem_filter.mp ht
        obtain ⟨_, huM⟩ := Finset.mem_filter.mp hu
        have hde := Nat.mul_left_cancel (hOuter a (Finset.mem_sigma.mp htI).1).1 (htM.trans huM.symm)
        change d = e at hde
        rw [hde]
    _ = _ := by simp
/-- Fixed powers of the divisor count are bounded uniformly below the coefficient cutoff by any positive power of X. -/
theorem Scale.eventually_divisors_card_pow_le (k : ℕ) {η : ℝ} (hη : 0 < η) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ n ≤ x.H0,
      (n.divisors.card : ℝ) ^ k ≤ x.X ^ η := by
  let ζ := η / (4 * ((k : ℝ) + 1))
  have hζ : 0 < ζ := by dsimp only [ζ]; positivity
  obtain ⟨D, hD, hDivisor⟩ := TauCeti.exists_pos_card_divisors_le_rpow hζ
  obtain ⟨Y, hY, hLog⟩ := Scale.eventually_log_pow_le_rpow 2 1 zero_lt_one
  obtain ⟨Z, hZ⟩ := Filter.eventually_atTop.mp
    ((tendsto_rpow_atTop (half_pos hη)).eventually_ge_atTop (D ^ k))
  refine ⟨max Y Z, hY.trans (le_max_left _ _), fun x hx n hn => ?_⟩
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hN : (n : ℝ) ≤ x.X ^ 2 := calc
    _ ≤ (x.H0 : ℝ) := Nat.cast_le.mpr hn
    _ ≤ x.X * x.log ^ 2 := Nat.floor_le (by positivity)
    _ ≤ x.X * x.X := by
      have h := hLog x ((le_max_left Y Z).trans hx)
      rw [Real.rpow_one] at h
      exact mul_le_mul_of_nonneg_left h hX.le
    _ = _ := (pow_two _).symm
  have hExp : 2 * ζ * (k : ℝ) ≤ η / 2 := by
    dsimp only [ζ]
    have hDen : 0 < 4 * ((k : ℝ) + 1) := by positivity
    rw [show 2 * (η / (4 * ((k : ℝ) + 1))) * (k : ℝ) =
      (2 * η * (k : ℝ)) / (4 * ((k : ℝ) + 1)) by ring]
    apply (div_le_iff₀ hDen).mpr
    nlinarith only [hη]
  have hTau : (n.divisors.card : ℝ) ≤ D * x.X ^ (2 * ζ) := calc
    _ ≤ D * (n : ℝ) ^ ζ := hDivisor n
    _ ≤ D * (x.X ^ 2) ^ ζ := mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow (Nat.cast_nonneg _) hN hζ.le) hD.le
    _ = _ := by rw [← Real.rpow_natCast_mul hX.le]; norm_num
  calc
    _ ≤ (D * x.X ^ (2 * ζ)) ^ k := pow_le_pow_left₀ (Nat.cast_nonneg _) hTau k
    _ = D ^ k * x.X ^ (2 * ζ * (k : ℝ)) := by rw [mul_pow, ← Real.rpow_mul_natCast hX.le]
    _ ≤ x.X ^ (η / 2) * x.X ^ (η / 2) := mul_le_mul (hZ x.X ((le_max_right Y Z).trans hx))
      (Real.rpow_le_rpow_of_exponent_le hX₁ hExp) (Real.rpow_nonneg hX.le _) (Real.rpow_nonneg hX.le _)
    _ = _ := by rw [← Real.rpow_add hX]; ring_nf

/-- The extra divisor in the long quotient is determined by the outer product
and the marked tuple, so it does not consume another divisor factor. -/
theorem eventually_cubeRootLongRoughProductsBox_weightsBounded (k B : ℕ) {η : ℝ} (hη : 0 < η) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ (y : ℝ) (L : ℕ)
      (I : Finset (Fin k → ℕ)) (outer : (Fin k → ℕ) → ℕ) (weight : (Fin k → ℕ) → ℕ → ℂ),
      (∀ t ∈ I, 1 ≤ outer t ∧ ∀ i, t i ∣ outer t) →
      (∀ t ∈ I, ∀ d ∈ Icc 1 (x.H0 / outer t / L),
        ‖weight t (d * (x.H0 / (outer t * d)))‖ +
          ∑ j ∈ Ico 1 (x.H0 / (outer t * d)), ‖weight t (d * (j + 1)) - weight t (d * j)‖ ≤ x.log ^ B) →
      (cubeRootLongRoughProductsBox x y L I outer weight).WeightsBounded x B η := by
  obtain ⟨Y, hY, hTau⟩ := Scale.eventually_divisors_card_pow_le k hη
  refine ⟨Y, hY, fun x hx y L I outer weight hOuter hWeight => ?_⟩
  unfold cubeRootLongRoughProductsBox
  apply cubeRootLongTypeIBox_weightsBounded x L B hη.le
  · intro m hm
    obtain ⟨hm₁, hm₂⟩ := Finset.mem_Icc.mp hm
    have hCount : ((longTypeIFiber (longRoughIndices x L I outer) (fun t => outer t.1 * t.2) m).card : ℝ) ≤
        (m.divisors.card : ℝ) ^ k := by
      exact_mod_cast longRough_productFiber_card_le x L I outer hm₁ hOuter
    exact hCount.trans (hTau x hx m (hm₂.trans (Nat.div_le_self _ _)))
  · intro t ht
    obtain ⟨htI, htD⟩ := Finset.mem_sigma.mp ht
    have hμ : ‖(cubeRootRoughDivisorWeight y t.2 : ℂ)‖ ≤ 1 := by
      simpa only [Complex.norm_real, Real.norm_eq_abs] using abs_cubeRootRoughDivisorWeight_le_one y t.2
    simp_rw [← mul_sub, norm_mul, ← Finset.mul_sum, ← mul_add]
    exact (mul_le_of_le_one_left (by positivity) hμ).trans (hWeight t.1 htI t.2 htD)

/-- A Lipschitz weight in the logarithmic cofactor coordinate has bounded
discrete variation after multiplication of the free coordinate by `d`. -/
theorem roughAtomScale_weight_variation_le (x : Scale) {d H : ℕ} (hd : 1 ≤ d) (hH : 1 ≤ H)
    (w : ℝ → ℂ) {C : ℝ} {K : ℝ≥0} {J : Set ℝ} (hW : LipschitzOnWith K w J)
    (hRange : ∀ j ∈ Icc 1 H, roughAtomScale x ((d * j : ℕ) : ℝ) ∈ J)
    (hEnd : ‖w (roughAtomScale x ((d * H : ℕ) : ℝ))‖ ≤ C) :
    ‖w (roughAtomScale x ((d * H : ℕ) : ℝ))‖ +
      (∑ j ∈ Ico 1 H, ‖w (roughAtomScale x ((d * (j + 1) : ℕ) : ℝ)) -
        w (roughAtomScale x ((d * j : ℕ) : ℝ))‖) ≤ C + (K : ℝ) * roughAtomScale x H := by
  let a (j : ℕ) := roughAtomScale x (j : ℝ)
  let b (j : ℕ) := roughAtomScale x ((d * j : ℕ) : ℝ)
  have hLog : 0 < Real.log x.X := Real.log_pos (by linarith [x.two_le])
  have hMul (j : ℕ) (hj : 1 ≤ j) : b j = a d + a j := by
    unfold b a roughAtomScale
    rw [Nat.cast_mul, Real.log_mul (Nat.cast_ne_zero.mpr (by omega)) (Nat.cast_ne_zero.mpr (by omega)), add_div]
  have hStep (j : ℕ) (hj : j ∈ Ico 1 H) : ‖w (b (j + 1)) - w (b j)‖ ≤ (K : ℝ) * (a (j + 1) - a j) := by
    obtain ⟨hj₁, hjH⟩ := mem_Ico.mp hj
    have hj₁' : 1 ≤ j + 1 := by omega
    have hMon : a j ≤ a (j + 1) := div_le_div_of_nonneg_right
      (Real.log_le_log (Nat.cast_pos.mpr hj₁) (Nat.cast_le.mpr (Nat.le_succ _))) hLog.le
    calc
      _ ≤ (K : ℝ) * ‖b (j + 1) - b j‖ := hW.norm_sub_le
        (hRange _ (mem_Icc.mpr ⟨hj₁', hjH⟩)) (hRange _ (mem_Icc.mpr ⟨hj₁, hjH.le⟩))
      _ = _ := by
        rw [hMul _ hj₁', hMul _ hj₁, add_sub_add_left_eq_sub, Real.norm_of_nonneg (sub_nonneg.mpr hMon)]
  change ‖w (b H)‖ + (∑ j ∈ Ico 1 H, ‖w (b (j + 1)) - w (b j)‖) ≤ C + (K : ℝ) * a H
  calc
    _ ≤ C + ∑ j ∈ Ico 1 H, (K : ℝ) * (a (j + 1) - a j) := add_le_add hEnd (Finset.sum_le_sum hStep)
    _ = _ := by rw [← Finset.mul_sum, Finset.sum_Ico_sub a hH]; simp [a, roughAtomScale]

end LeanGoldbach
