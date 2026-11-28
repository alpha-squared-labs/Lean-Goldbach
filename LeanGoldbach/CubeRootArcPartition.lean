/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcBounds

/-! Finite dyadic boxes for the actual discrete and mixed cube-root comparison. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped ENNReal

namespace LeanGoldbach
/-- The logarithmic scale is at least one throughout the dyadic decomposition. -/
private theorem cubeRootScale_one_le_log (x : Scale) : 1 ≤ x.log := by
  calc
    1 ≤ Real.log 4 := by
      rw [show (4 : ℝ) = 2 ^ (2 : ℕ) by norm_num, Real.log_pow]
      norm_num only [Nat.cast_ofNat]
      linarith only [Real.log_two_gt_d9]
    _ ≤ x.log := Real.log_le_log (by norm_num) (by linarith only [x.two_le])
/-- Number of dyadic levels needed to cover the prime-power coordinate range at scale X. -/
def cubeRootDyadicDepth (x : Scale) : ℕ := ⌈3 * x.log / Real.log 2⌉₊
/-- All k-tuples of dyadic levels up to the scale-dependent depth. -/
def cubeRootDyadicBoxes (x : Scale) (k : ℕ) : Finset (Fin k → ℕ) :=
  Fintype.piFinset (fun _ => Finset.range (cubeRootDyadicDepth x + 1))
/-- The largest dyadic endpoint covers the full coordinate range up to X times the squared logarithmic factor. -/
theorem cubeRootDyadicDepth_covers (x : Scale) :
    x.X * x.log ^ 2 ≤ (2 : ℝ) ^ cubeRootDyadicDepth x := by
  have hx : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hlog : 0 < x.log := zero_lt_one.trans_le (cubeRootScale_one_le_log x)
  have h₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hXlog : Real.log x.X ≤ x.log := Real.log_le_log hx (by linarith only [hx])
  have hLog : Real.log (x.X * x.log ^ 2) ≤ 3 * x.log := by
    rw [Real.log_mul hx.ne' (pow_ne_zero _ hlog.ne'), Real.log_pow]
    norm_num only [Nat.cast_ofNat]
    linarith only [hXlog, Real.log_le_self hlog.le]
  have hD : 3 * x.log ≤ (cubeRootDyadicDepth x : ℝ) * Real.log 2 :=
    (div_le_iff₀ h₂).mp (Nat.le_ceil _)
  apply (Real.log_le_log_iff (by positivity) (by positivity)).mp
  rw [Real.log_pow]
  exact hLog.trans hD
/-- Bound the number of boxes of arity k by the kth power of a logarithmic bound. -/
theorem card_cubeRootDyadicBoxes_le (x : Scale) (k : ℕ) :
    ((cubeRootDyadicBoxes x k).card : ℝ) ≤ ((3 / Real.log 2 + 2) * x.log) ^ k := by
  have h₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hL : 1 ≤ x.log := cubeRootScale_one_le_log x
  have hDepth : (cubeRootDyadicDepth x : ℝ) < 3 * x.log / Real.log 2 + 1 :=
    Nat.ceil_lt_add_one (by positivity)
  have hDepth' : (cubeRootDyadicDepth x : ℝ) + 1 ≤ (3 / Real.log 2 + 2) * x.log := by
    rw [add_mul, div_mul_eq_mul_div]
    linarith only [hDepth, hL]
  rw [cubeRootDyadicBoxes, Fintype.card_piFinset_const, Finset.card_range, Nat.cast_pow, Nat.cast_add, Nat.cast_one]
  exact pow_le_pow_left₀ (by positivity) hDepth' _
/-- Multiply the real smooth dyadic cutoffs of the individual coordinates of the tuple. -/
def cubeRootDyadicWeight {k : ℕ} (r : Fin k → ℕ) (t : Fin k → ℝ) : ℝ :=
  ∏ i, (smoothDyadicBox (t i / (2 : ℝ) ^ r i)).re
/-- Product of the dyadic scales of the coordinates in a box. -/
def cubeRootBoxScale {k : ℕ} (r : Fin k → ℕ) : ℝ := ∏ i, (2 : ℝ) ^ r i
/-- The dyadic product weight is continuous in the tuple coordinates. -/
theorem continuous_cubeRootDyadicWeight {k : ℕ} (r : Fin k → ℕ) :
    Continuous (cubeRootDyadicWeight r) := by
  unfold cubeRootDyadicWeight
  exact continuous_finsetProd _ (fun i _ => by
    simp only [smoothDyadicBox, Complex.ofReal_re]
    fun_prop)
/-- A single real dyadic cutoff takes values between zero and one. -/
private theorem cubeRootDyadicFactor_mem_unit {u : ℝ} : (smoothDyadicBox u).re ∈ Set.Icc 0 1 := by
  simp only [smoothDyadicBox, Complex.ofReal_re]
  have h (u : ℝ) : Real.smoothTransition u ∈ Set.Icc 0 1 :=
    ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩
  refine ⟨?_, (sub_le_self _ (h _).1).trans (h _).2⟩
  by_cases hu : 0 ≤ u
  · exact sub_nonneg.mpr (Real.smoothTransition.monotone (by linarith only [hu]))
  · rw [Real.smoothTransition.zero_of_nonpos (by linarith only [le_of_not_ge hu] : 2 * u - 1 ≤ 0),
      Real.smoothTransition.zero_of_nonpos (by linarith only [le_of_not_ge hu] : u - 1 ≤ 0)]
    norm_num
/-- The product dyadic cutoff takes values between zero and one. -/
theorem cubeRootDyadicWeight_mem_unit {k : ℕ} (r : Fin k → ℕ) (t : Fin k → ℝ) :
    cubeRootDyadicWeight r t ∈ Set.Icc 0 1 := by
  exact ⟨Finset.prod_nonneg fun _ _ => cubeRootDyadicFactor_mem_unit.1,
    Finset.prod_le_one₀ (fun _ _ => cubeRootDyadicFactor_mem_unit.1)
      (fun _ _ => cubeRootDyadicFactor_mem_unit.2)⟩
/-- The box weights form a partition of unity over the admissible tuple domain. -/
theorem cubeRootDyadicWeight_partition (x : Scale) {k : ℕ} (t : Fin k → ℝ)
    (ht : ∀ i, 1 ≤ t i ∧ t i ≤ x.X * x.log ^ 2) :
    ∑ r ∈ cubeRootDyadicBoxes x k, cubeRootDyadicWeight r t = 1 := by
  apply Complex.ofReal_injective
  push_cast
  simp only [cubeRootDyadicWeight, cubeRootDyadicBoxes, Complex.ofReal_prod, smoothDyadicBox, Complex.ofReal_re]
  exact smoothDyadicBox_product_partition t (cubeRootDyadicDepth x)
    (fun i => ⟨(ht i).1, (ht i).2.trans (cubeRootDyadicDepth_covers x)⟩)
/-- A nonzero dyadic box weight puts each coordinate between half and twice its dyadic scale. -/
theorem cubeRootDyadicWeight_coordinate_range {k : ℕ} {r : Fin k → ℕ} {t : Fin k → ℝ}
    (h : cubeRootDyadicWeight r t ≠ 0) (i : Fin k) :
    (2 : ℝ) ^ r i / 2 ≤ t i ∧ t i ≤ 2 * (2 : ℝ) ^ r i := by
  have hMem : t i / (2 : ℝ) ^ r i ∈ Set.Icc (1 / 2 : ℝ) 2 := by
    by_contra hn
    have hZero := (Classical.choose_spec smoothDyadicBox_has_bounds).2.1 _ hn
    apply h
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by rw [hZero, Complex.zero_re])
  have hY : 0 < (2 : ℝ) ^ r i := by positivity
  exact ⟨by simpa only [div_eq_mul_inv, mul_comm, one_mul] using (le_div_iff₀ hY).mp hMem.1,
    (div_le_iff₀ hY).mp hMem.2⟩

/-- The product lies within a factor depending only on the number of coordinates of the box scale. -/
theorem cubeRootDyadicWeight_product_range {k : ℕ} {r : Fin k → ℕ} {t : Fin k → ℝ}
    (h : cubeRootDyadicWeight r t ≠ 0) :
    cubeRootBoxScale r ≤ (2 : ℝ) ^ k * (∏ i, t i) ∧
      (∏ i, t i) ≤ (2 : ℝ) ^ k * cubeRootBoxScale r := by
  have hpos (i : Fin k) : 0 ≤ t i :=
    (by positivity : 0 ≤ (2 : ℝ) ^ r i / 2).trans (cubeRootDyadicWeight_coordinate_range h i).1
  have hY (i : Fin k) : (2 : ℝ) ^ r i ≤ 2 * t i := by
    linarith only [(cubeRootDyadicWeight_coordinate_range h i).1]
  have ha := Finset.prod_le_prod₀ (s := (Finset.univ : Finset (Fin k)))
    (f := fun i => (2 : ℝ) ^ r i) (g := fun i => 2 * t i)
    (fun _ _ => by positivity) (fun i _ => hY i)
  have hb := Finset.prod_le_prod₀ (s := (Finset.univ : Finset (Fin k)))
    (f := t) (g := fun i => 2 * (2 : ℝ) ^ r i)
    (fun i _ => hpos i) (fun i _ => (cubeRootDyadicWeight_coordinate_range h i).2)
  simp only [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin] at ha hb
  exact ⟨ha, hb⟩

variable {c : CubeRootCase}

/-- The logarithmic tuple weight vanishes when the product of the
coordinates is at least X times the square of log(2X). -/
theorem cubeRootLogTupleWeight_eq_zero_of_product_ge (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} (t : Fin k → ℝ) (h : x.X * x.log ^ 2 ≤ ∏ i, t i) :
    cubeRootLogTupleWeight x p t = 0 := by
  have hU : 0 < x.X * x.log ^ 2 := by
    have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
    have hL : 0 < x.log := zero_lt_one.trans_le (cubeRootScale_one_le_log x)
    positivity
  have hDiv : 1 ≤ (∏ i, t i) / (x.X * x.log ^ 2) := (le_div_iff₀ hU).mpr (by simpa using h)
  have hW : roughProductWindow x (∏ i, t i) = 0 := by
    unfold roughProductWindow
    apply Real.smoothTransition.zero_of_nonpos
    rw [mul_div_assoc]
    linarith only [hDiv]
  simp [cubeRootLogTupleWeight, hW]
/-- Finite product of the rough prime index sets, before imposing a product constraint. -/
def cubeRootPrimeRect (x : Scale) (k : ℕ) : Finset (Fin k → ℕ) :=
  Fintype.piFinset (fun _ => roughPrimeIndices x)
/-- Real coordinates obtained by raising each indexed prime to its specified exponent. -/
def cubeRootAtomCoords {k : ℕ} (j a : Fin k → ℕ) (i : Fin k) : ℝ := ((a i ^ j i : ℕ) : ℝ)
/-- Contribution of one prime-power tuple to the logarithmic exponential sum, including its Euler weights and phase. -/
def cubeRootLogTupleValue (x : Scale) (p : CubeRootParameters c) {k : ℕ} (j a : Fin k → ℕ)
    (α : Circle) : ℂ :=
  ((cubeRootLogTupleWeight x p (cubeRootAtomCoords j a) *
    ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i) : ℝ) : ℂ) *
    frequency (∏ i, a i ^ j i : ℕ) α
/-- Every coordinate selected from the prime rectangle is prime. -/
private theorem cubeRootPrimeRect_prime {x : Scale} {k : ℕ} {a : Fin k → ℕ}
    (ha : a ∈ cubeRootPrimeRect x k) (i : Fin k) : (a i).Prime :=
  (Finset.mem_filter.mp (Fintype.mem_piFinset.mp ha i)).2
/-- The prime-power product of a tuple from the rectangle is positive. -/
private theorem cubeRootPrimeRect_product_pos {x : Scale} {k : ℕ} {a : Fin k → ℕ}
    (ha : a ∈ cubeRootPrimeRect x k) (j : Fin k → ℕ) : 0 < ∏ i, a i ^ j i :=
  Finset.prod_pos fun i _ => pow_pos (cubeRootPrimeRect_prime ha i).pos _
/-- A tuple above the product cutoff contributes zero to the logarithmic sum. -/
private theorem cubeRootLogTupleValue_eq_zero_of_product_ge (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} (j a : Fin k → ℕ) (α : Circle)
    (h : x.X * x.log ^ 2 ≤ ((∏ i, a i ^ j i : ℕ) : ℝ)) :
    cubeRootLogTupleValue x p j a α = 0 := by
  have ht : x.X * x.log ^ 2 ≤ ∏ i, cubeRootAtomCoords j a i := by simpa [cubeRootAtomCoords] using h
  simp [cubeRootLogTupleValue, cubeRootLogTupleWeight_eq_zero_of_product_ge x p _ ht]
/-- Expand the logarithmic exponential sum over tuple arities, exponent vectors and rectangular prime indices. -/
theorem cubeRootLogSum_eq_rectangular_sum (x : Scale) (p : CubeRootParameters c) (α : Circle) :
    cubeRootLogSum x p α =
      ∑ k ∈ Finset.Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
        ∑ a ∈ cubeRootPrimeRect x k, cubeRootLogTupleValue x p j a α := by
  have hU : 0 ≤ x.X * x.log ^ 2 := by
    have hX := x.two_le
    positivity
  unfold cubeRootLogSum
  simp_rw [cubeRootLogCoefficient_eq_tupleSum, Complex.ofReal_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _hk
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _hj
  simp only [roughAtomTuples, Finset.sum_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a ha
  let n₀ : ℕ := ∏ i, a i ^ j i
  have hn₀ : 0 < n₀ := cubeRootPrimeRect_product_pos ha j
  by_cases hmem : n₀ ∈ Finset.Icc 1 x.H0
  · rw [Finset.sum_eq_single_of_mem n₀ hmem]
    · simp only [show (∏ i, a i ^ j i) = n₀ from rfl, ite_true]
      rfl
    · intro n _hn hn
      rw [ite_eq_right hn.symm]
  · have hnHi : x.H0 < n₀ := lt_of_not_ge
      (fun hu => hmem (Finset.mem_Icc.mpr ⟨hn₀, hu⟩))
    have hgt : x.X * x.log ^ 2 < (n₀ : ℝ) := (Nat.floor_lt hU).mp hnHi
    rw [cubeRootLogTupleValue_eq_zero_of_product_ge x p j a α hgt.le]
    refine Finset.sum_eq_zero fun n hn => ?_
    have hNe : (∏ i, a i ^ j i) ≠ n := by
      intro hEq
      have hEq' : n₀ = n := hEq
      exact hmem (hEq'.symm ▸ hn)
    rw [ite_eq_right hNe]
/-- Contribution to the logarithmic signal of one exponent vector in one dyadic box. -/
def cubeRootLogBoxValue (x : Scale) (p : CubeRootParameters c) {k : ℕ} (j r : Fin k → ℕ)
    (α : Circle) : ℂ :=
  ∑ a ∈ cubeRootPrimeRect x k,
    cubeRootLogTupleValue x p j a α * (cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℂ)

/-- Use the same smooth dyadic partition for every genuine prime-power tuple of the comparison. -/
theorem cubeRootLogSignal_value_eq_dyadic_sum (x : Scale) (p : CubeRootParameters c) (α : Circle) :
    (cubeRootLogSignal p).value x α =
      ∑ k ∈ Finset.Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
        ∑ r ∈ cubeRootDyadicBoxes x k, cubeRootLogBoxValue x p j r α := by
  change cubeRootLogSum x p α = _
  rw [cubeRootLogSum_eq_rectangular_sum]
  apply Finset.sum_congr rfl
  intro k _hk
  apply Finset.sum_congr rfl
  intro j _hj
  unfold cubeRootLogBoxValue
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a ha
  let n : ℕ := ∏ i, a i ^ j i
  have hn₀ : 0 < n := cubeRootPrimeRect_product_pos ha j
  by_cases hN : (n : ℝ) ≤ x.X * x.log ^ 2
  · have hAtoms (i : Fin k) : 1 ≤ cubeRootAtomCoords j a i ∧
        cubeRootAtomCoords j a i ≤ x.X * x.log ^ 2 := by
      have hp := cubeRootPrimeRect_prime ha i
      have hdvd : a i ^ j i ∣ n := Finset.dvd_prod_of_mem _ (Finset.mem_univ i)
      change (1 : ℝ) ≤ ((a i ^ j i : ℕ) : ℝ) ∧ ((a i ^ j i : ℕ) : ℝ) ≤ x.X * x.log ^ 2
      have h₁ : (1 : ℕ) ≤ a i ^ j i := one_le_pow₀ hp.one_lt.le
      have h₂ : ((a i ^ j i : ℕ) : ℝ) ≤ (n : ℝ) := by exact_mod_cast Nat.le_of_dvd hn₀ hdvd
      exact ⟨by exact_mod_cast h₁, h₂.trans hN⟩
    rw [← Finset.mul_sum, ← Complex.ofReal_sum, cubeRootDyadicWeight_partition x _ hAtoms,
      Complex.ofReal_one, mul_one]
  · rw [cubeRootLogTupleValue_eq_zero_of_product_ge x p j a α (le_of_not_ge hN)]
    simp

/-- The logarithmic tuple weight is continuous on sets with positive coordinates. -/
theorem continuousOn_cubeRootLogTupleWeight_of_pos (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} {s : Set (Fin k → ℝ)} (hs : ∀ t ∈ s, ∀ i, 0 < t i) :
    ContinuousOn (cubeRootLogTupleWeight x p) s := by
  let n (t : Fin k → ℝ) := ∏ i, t i
  have hN : Continuous n := continuous_finsetProd _ (fun i _ => continuous_apply i)
  have hNPos (t : Fin k → ℝ) (ht : t ∈ s) : 0 < n t := Finset.prod_pos fun i _ => hs t ht i
  have hL : ContinuousOn (fun t => Real.log (n t)) s :=
    Real.continuousOn_log.comp hN.continuousOn (fun t ht => by simpa using (hNPos t ht).ne')
  have hScale (i : Fin k) : ContinuousOn (fun t : Fin k → ℝ => roughAtomScale x (t i)) s := by
    unfold roughAtomScale
    apply ContinuousOn.div_const
    exact Real.continuousOn_log.comp (continuous_apply i).continuousOn (fun t ht => by simpa using (hs t ht i).ne')
  have hBlock (T : Finset (Fin k)) :
      ContinuousOn (fun t : Fin k → ℝ => roughBlockScale (fun i => roughAtomScale x (t i)) T) s :=
    continuousOn_finsetSum _ (fun i _ => hScale i)
  have hg : Continuous (cubeRootBlockWindow p) := by unfold cubeRootBlockWindow; fun_prop
  have hψ : Continuous (groupedInterval p.gap p.lower p.upper) := by
    unfold groupedInterval groupedLowerCut
    fun_prop
  have hD : Continuous x.damping := by unfold Scale.damping; fun_prop
  have hW : Continuous (roughProductWindow x) := by unfold roughProductWindow; fun_prop
  have hCoeff : ContinuousOn (fun t : Fin k → ℝ =>
      roughPartitionMultiplier (fun i => roughAtomScale x (t i)) (cubeRootBlockWindow p)) s := by
    unfold roughPartitionMultiplier
    exact continuousOn_finsetSum _ (fun π _ => continuousOn_const.mul
      (continuousOn_finsetProd _ (fun T _ => hg.comp_continuousOn (hBlock T))))
  have hDelete : ContinuousOn (fun t : Fin k → ℝ =>
      cubeRootDeletionProduct p (fun i => roughAtomScale x (t i))) s := by
    unfold cubeRootDeletionProduct
    exact continuousOn_finsetProd _ (fun T _ => continuousOn_const.sub (hψ.comp_continuousOn (hBlock T)))
  exact (((hL.mul (hD.comp hN).continuousOn).mul (hW.comp hN).continuousOn).mul
    (hDelete.mul hCoeff)).div_const _
/-- A coordinate does not exceed the product of a tuple of real numbers all at least one. -/
private theorem coordinate_le_prod_of_one_le {k : ℕ} {t : Fin k → ℝ} (ht : ∀ i, 1 ≤ t i) (i : Fin k) :
    t i ≤ ∏ l, t l := by
  rw [← Finset.mul_prod_erase Finset.univ t (Finset.mem_univ i)]
  exact le_mul_of_one_le_right (zero_le_one.trans (ht i))
    (Finset.one_le_prod₀ fun l _ => ht l)
/-- Almost every nonzero weighted tuple lies inside the coordinate domain covered by the dyadic partition. -/
private theorem ae_cubeRootDyadicDomain_of_ne_zero {k : ℕ} {ν : Measure (Fin k → ℝ)}
    (x : Scale) (w : (Fin k → ℝ) → ℝ)
    (hν : ∀ᵐ t ∂ν, ∀ i, 1 ≤ t i)
    (hw : ∀ t, x.X * x.log ^ 2 < ∏ i, t i → w t = 0) :
    ∀ᵐ t ∂ν, w t ≠ 0 → ∀ i, 1 ≤ t i ∧ t i ≤ x.X * x.log ^ 2 := by
  filter_upwards [hν] with t ht hn i
  have hN : ∏ i, t i ≤ x.X * x.log ^ 2 := le_of_not_gt (fun h => hn (hw t h))
  exact ⟨ht i, (coordinate_le_prod_of_one_le ht i).trans hN⟩

/-- Partition a local reference integral using the same dyadic boxes as the discrete coefficient. -/
theorem integral_cubeRootTuple_eq_sum_dyadic {k : ℕ} (x : Scale) (ν : Measure (Fin k → ℝ))
    [IsFiniteMeasure ν] (w : (Fin k → ℝ) → ℝ) (β : ℝ)
    (hν : ∀ᵐ t ∂ν, ∀ i, 1 ≤ t i) (hW : Measurable w)
    (hCont : ContinuousOn w (Set.univ.pi fun _ : Fin k => Set.Icc 1 (x.X * x.log ^ 2)))
    (hZero : ∀ t, x.X * x.log ^ 2 < ∏ i, t i → w t = 0) :
    (∫ t : Fin k → ℝ, (w t : ℂ) * e (β * ∏ i, t i) ∂ν) =
      ∑ r ∈ cubeRootDyadicBoxes x k,
        ∫ t : Fin k → ℝ, ((w t * cubeRootDyadicWeight r t : ℝ) : ℂ) * e (β * ∏ i, t i) ∂ν := by
  let S := Set.univ.pi fun _ : Fin k => Set.Icc 1 (x.X * x.log ^ 2)
  let F (t : Fin k → ℝ) := (w t : ℂ) * e (β * ∏ i, t i)
  let G (r : Fin k → ℕ) (t : Fin k → ℝ) :=
    ((w t * cubeRootDyadicWeight r t : ℝ) : ℂ) * e (β * ∏ i, t i)
  have hF : Measurable F := by
    have hE : Continuous e := by unfold e; fun_prop
    exact (Complex.measurable_ofReal.comp hW).mul (hE.measurable.comp
      ((Finset.measurable_fun_prod _ fun i _ => measurable_pi_apply i).const_mul _))
  have hS : IsCompact S := isCompact_univ_pi fun _ => isCompact_Icc
  obtain ⟨C, hBound⟩ := hS.exists_bound_of_continuousOn hCont
  have hSupport := ae_cubeRootDyadicDomain_of_ne_zero x w hν hZero
  have hInt : Integrable F ν := by
    refine Integrable.of_bound hF.aestronglyMeasurable (max 0 C) ?_
    filter_upwards [hSupport] with t ht
    by_cases hw : w t = 0
    · simp [F, hw]
    · have htS : t ∈ S := fun i _ => ht hw i
      have hE (u : ℝ) : ‖e u‖ = 1 := by simp [e, Complex.norm_exp, Complex.mul_re]
      simpa only [F, norm_mul, hE, mul_one, Complex.norm_real] using
        (hBound t htS).trans (le_max_right _ _)
  have hG (r : Fin k → ℕ) : Integrable (G r) ν := by
    have hm : Measurable (fun t => (cubeRootDyadicWeight r t : ℂ)) :=
      Complex.measurable_ofReal.comp (continuous_cubeRootDyadicWeight r).measurable
    have hp : ∀ᵐ t ∂ν, ‖(cubeRootDyadicWeight r t : ℂ)‖ ≤ 1 :=
      Eventually.of_forall fun t => by
        rw [Complex.norm_of_nonneg (cubeRootDyadicWeight_mem_unit r t).1]
        exact (cubeRootDyadicWeight_mem_unit r t).2
    refine (hInt.mul_bdd hm.aestronglyMeasurable hp).congr (Eventually.of_forall fun t => ?_)
    dsimp only [F, G]
    push_cast
    ring
  change (∫ t, F t ∂ν) = ∑ r ∈ cubeRootDyadicBoxes x k, ∫ t, G r t ∂ν
  rw [← integral_finsetSum _ (fun r _ => hG r)]
  apply integral_congr_ae
  filter_upwards [hSupport] with t ht
  by_cases hn : w t = 0
  · simp [F, G, hn]
  have hEq (r : Fin k → ℕ) : G r t = F t * (cubeRootDyadicWeight r t : ℂ) := by
    dsimp only [G, F]
    push_cast
    ring
  simp_rw [hEq, ← Finset.mul_sum, ← Complex.ofReal_sum, cubeRootDyadicWeight_partition x t (ht hn),
    Complex.ofReal_one, mul_one]
/-- Split the weighted tuple reference into its finite family of dyadic box references. -/
theorem cubeRootWeightedTupleReference_eq_sum_dyadic (x : Scale) {k : ℕ} (cutoff : Fin k → ℝ)
    (j : Fin k → ℕ) (q : ℕ) (w : (Fin k → ℝ) → ℝ) (β : ℝ)
    (hCutoff : ∀ i, 1 < cutoff i) (hW : Measurable w)
    (hCont : ContinuousOn w (Set.univ.pi fun _ : Fin k => Set.Icc 1 (x.X * x.log ^ 2)))
    (hZero : ∀ t, x.X * x.log ^ 2 < ∏ i, t i → w t = 0) :
    cubeRootWeightedTupleReference x cutoff j w q β =
      ∑ r ∈ cubeRootDyadicBoxes x k,
        cubeRootWeightedTupleReference x cutoff j (fun t => w t * cubeRootDyadicWeight r t) q β := by
  unfold cubeRootWeightedTupleReference
  conv_rhs => rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun g _ => ?_
  rw [← Finset.mul_sum, Finset.sum_comm]
  congr 1
  refine Finset.sum_congr rfl fun J _ => ?_
  rw [← Finset.mul_sum]
  congr 1
  let ν := cubeRootTupleMixedCoordinate x q cutoff j g J
  let hFinite (i : Fin k) : IsFiniteMeasure (ν i) :=
    finite_cubeRootTupleMixedCoordinate x q cutoff j g J i (hCutoff i)
  have hAE : ∀ᵐ t : Fin k → ℝ ∂Measure.pi ν, ∀ i, 1 ≤ t i :=
    Filter.eventually_all.2 (fun i => Measure.tendsto_eval_ae_ae.eventually
      (ae_one_le_cubeRootTupleMixedCoordinate x q cutoff j g J i))
  exact integral_cubeRootTuple_eq_sum_dyadic x (Measure.pi ν) w β hAE hW hCont hZero
/-- Local major-arc reference of one logarithmic tuple box at modulus q and frequency offset β. -/
def cubeRootLogBoxReference (x : Scale) (p : CubeRootParameters c) {k : ℕ}
    (j r : Fin k → ℕ) (q : ℕ) (β : ℝ) : ℂ :=
  cubeRootWeightedTupleReference x (fun _ => x.X ^ p.roughExponent) j
    (fun t => cubeRootLogTupleWeight x p t * cubeRootDyadicWeight r t) q β
/-- Sum the dyadic box references over admissible arities and exponents to recover the logarithmic signal reference. -/
theorem cubeRootLogSignal_reference_eq_dyadic_sum (x : Scale) (p : CubeRootParameters c) (q : ℕ) (β : ℝ) :
    (cubeRootLogSignal p).reference x q β =
      ∑ k ∈ Finset.Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
        ∑ r ∈ cubeRootDyadicBoxes x k, cubeRootLogBoxReference x p j r q β := by
  have hX : 1 < x.X := (by norm_num : (1 : ℝ) < 2).trans_le x.two_le
  have hCutoff : 1 < x.X ^ p.roughExponent := Real.one_lt_rpow hX p.roughExponent_pos
  change cubeRootLogReference x p q β = _
  unfold cubeRootLogReference
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => ?_
  change cubeRootWeightedTupleReference x (fun _ => x.X ^ p.roughExponent) j
    (cubeRootLogTupleWeight x p) q β = _
  exact cubeRootWeightedTupleReference_eq_sum_dyadic x _ j q _ β (fun _ => hCutoff)
    (measurable_cubeRootLogTupleWeight x p k)
    (continuousOn_cubeRootLogTupleWeight_of_pos x p (fun t ht i =>
      zero_lt_one.trans_le (ht i (Set.mem_univ _)).1))
    (fun t ht => cubeRootLogTupleWeight_eq_zero_of_product_ge x p t ht.le)
/-- A nonzero logarithmic tuple contribution forces each of its prime bases above the rough cutoff. -/
private theorem cubeRootLogTupleValue_atom_above_cutoff (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} {j a : Fin k → ℕ} {α : Circle} (h : cubeRootLogTupleValue x p j a α ≠ 0)
    (i : Fin k) : x.X ^ p.roughExponent < (a i : ℝ) := by
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hy : 0 < x.X ^ p.roughExponent := Real.rpow_pos_of_pos hX _
  apply lt_of_not_ge
  intro ha
  apply h
  unfold cubeRootLogTupleValue
  rw [Finset.prod_eq_zero (Finset.mem_univ i) (cubeRootEulerPrimePowerWeight_eq_zero_of_le hy ha _),
    mul_zero, Complex.ofReal_zero, zero_mul]

/-- The prime-power frequencies in each box have independent coordinate ranges. -/
def cubeRootPrimeBoxIndices (x : Scale) (p : CubeRootParameters c) {k : ℕ}
    (j r : Fin k → ℕ) (i : Fin k) : Finset ℕ :=
  (roughPrimeIndices x).filter fun a =>
    x.X ^ p.roughExponent < (a : ℝ) ∧
      (2 : ℝ) ^ r i / 2 ≤ ((a ^ j i : ℕ) : ℝ) ∧ ((a ^ j i : ℕ) : ℝ) ≤ 2 * (2 : ℝ) ^ r i
/-- Restrict a logarithmic box sum to the prime index sets prescribed by the box. -/
theorem cubeRootLogBoxValue_eq_primeBox (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} (j r : Fin k → ℕ) (α : Circle) :
    cubeRootLogBoxValue x p j r α =
      ∑ a ∈ Fintype.piFinset (cubeRootPrimeBoxIndices x p j r),
        cubeRootLogTupleValue x p j a α * (cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℂ) := by
  unfold cubeRootLogBoxValue
  symm
  apply Finset.sum_subset
  · intro a ha
    exact Fintype.mem_piFinset.mpr fun i => (Finset.mem_filter.mp (Fintype.mem_piFinset.mp ha i)).1
  · intro a ha hn
    by_contra ht
    obtain ⟨hV, hD⟩ := mul_ne_zero_iff.mp ht
    have hWeight : cubeRootDyadicWeight r (cubeRootAtomCoords j a) ≠ 0 := Complex.ofReal_ne_zero.mp hD
    apply hn
    exact Fintype.mem_piFinset.mpr fun i => Finset.mem_filter.mpr ⟨Fintype.mem_piFinset.mp ha i,
      cubeRootLogTupleValue_atom_above_cutoff x p hV i, cubeRootDyadicWeight_coordinate_range hWeight i⟩

/-- Nonzero summands stay above the roughness cutoff and below the product truncation. -/
theorem cubeRootLogBoxTuple_scale_range (x : Scale) (p : CubeRootParameters c) {k : ℕ}
    {j r a : Fin k → ℕ} {α : Circle} (ha : a ∈ cubeRootPrimeRect x k)
    (hj : j ∈ roughExponents k groupedMaxAtoms)
    (h : cubeRootLogTupleValue x p j a α * (cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℂ) ≠ 0) :
    (∀ i, x.X ^ p.roughExponent / 2 < (2 : ℝ) ^ r i ∧ (2 : ℝ) ^ r i ≤ 2 * (x.X * x.log ^ 2)) ∧
      cubeRootBoxScale r ≤ (2 : ℝ) ^ k * (x.X * x.log ^ 2) := by
  obtain ⟨hV, hD⟩ := mul_ne_zero_iff.mp h
  have hWeight := Complex.ofReal_ne_zero.mp hD
  let n : ℕ := ∏ i, a i ^ j i
  have hn₀ : 0 < n := cubeRootPrimeRect_product_pos ha j
  have hn : (n : ℝ) ≤ x.X * x.log ^ 2 := le_of_not_gt fun h =>
    hV (cubeRootLogTupleValue_eq_zero_of_product_ge x p j a α h.le)
  have hProd : ∏ i, cubeRootAtomCoords j a i ≤ x.X * x.log ^ 2 := by simpa [cubeRootAtomCoords, n] using hn
  refine ⟨?_, (cubeRootDyadicWeight_product_range hWeight).1.trans
    (mul_le_mul_of_nonneg_left hProd (by positivity))⟩
  intro i
  have hi : 1 ≤ j i := (Finset.mem_Icc.mp (Fintype.mem_piFinset.mp (Finset.mem_filter.mp hj).1 i)).1
  have hA : (a i : ℝ) ≤ cubeRootAtomCoords j a i := by
    have hNat : a i ≤ a i ^ j i := by
      simpa only [pow_one] using pow_le_pow_right₀ (cubeRootPrimeRect_prime ha i).one_lt.le hi
    change (a i : ℝ) ≤ ((a i ^ j i : ℕ) : ℝ)
    exact_mod_cast hNat
  have hB : cubeRootAtomCoords j a i ≤ (n : ℝ) := by
    have hDiv : a i ^ j i ∣ n := Finset.dvd_prod_of_mem _ (Finset.mem_univ i)
    unfold cubeRootAtomCoords
    exact_mod_cast Nat.le_of_dvd hn₀ hDiv
  obtain ⟨hL, hU⟩ := cubeRootDyadicWeight_coordinate_range hWeight i
  have hRough := cubeRootLogTupleValue_atom_above_cutoff x p hV i
  exact ⟨by linarith only [hRough, hA, hU], by linarith only [hL, hB.trans hn]⟩
/-- Bound the number of gcd layers of arity k by the kth power of the divisor count of q. -/
theorem card_roughGcdLayers_le (q k : ℕ) : (roughGcdLayers q k).card ≤ q.divisors.card ^ k := by
  unfold roughGcdLayers
  refine (Finset.card_filter_le _ _).trans_eq ?_
  rw [Fintype.card_piFinset_const]

/-- On a nonunit layer, the bottom prime is determined by that coordinate's common divisor. -/
theorem bottom_prime_eq_minFac_of_dvd_power {a g j : ℕ} (ha : a.Prime)
    (hg : 1 < g) (h : g ∣ a ^ j) : a = g.minFac := by
  have hp : g.minFac.Prime := Nat.minFac_prime (by omega)
  have hDiv : g.minFac ∣ a ^ j := (Nat.minFac_dvd g).trans h
  exact (Nat.prime_dvd_prime_iff_eq hp ha).mp (hp.dvd_of_dvd_pow hDiv) |>.symm
/-- Extract the gcd of the first factor with q before computing the residual gcd of a product. -/
private theorem gcd_mul_eq_gcd_mul_residual (m n q : ℕ) (hq : 0 < q) :
    (m * n).gcd q = m.gcd q * n.gcd (q / m.gcd q) := by
  let d := m.gcd q
  have hM : d * (m / d) = m := (Nat.mul_comm _ _).trans (Nat.div_mul_cancel (Nat.gcd_dvd_left m q))
  have hQ : d * (q / d) = q := (Nat.mul_comm _ _).trans (Nat.div_mul_cancel (Nat.gcd_dvd_right m q))
  have hCo : (m / d).Coprime (q / d) := Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_right m hq)
  calc
    (m * n).gcd q = (d * (m / d * n)).gcd (d * (q / d)) := by rw [← Nat.mul_assoc, hM, hQ]
    _ = m.gcd q * n.gcd (q / m.gcd q) := by rw [Nat.gcd_mul_left, hCo.gcd_mul_left_cancel]

/-- Assign each coordinate its share of the gcd using the unused part of the modulus. -/
def roughGcdAllocation {k : ℕ} (q : ℕ) (b : Fin k → ℕ) (i : Fin k) : ℕ :=
  (b i).gcd (q / (roughGcdPrefix b i).gcd q)
/-- The product of the first n allocated gcds equals the gcd of the corresponding prefix product with q. -/
private theorem prod_roughGcdAllocation_prefix {k : ℕ} (q : ℕ) (b : Fin k → ℕ)
    (hq : 0 < q) (n : ℕ) (hn : n ≤ k) :
    (∏ i ∈ Finset.univ.filter (fun i : Fin k => i.val < n), roughGcdAllocation q b i) =
      (∏ i ∈ Finset.univ.filter (fun i : Fin k => i.val < n), b i).gcd q := by
  induction n with
  | zero => simp
  | succ n ih =>
      let i : Fin k := ⟨n, by omega⟩
      have hSet : (Finset.univ.filter fun l : Fin k => l.val < n + 1) =
          insert i (Finset.univ.filter fun l : Fin k => l.val < n) := by
        ext l
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Fin.ext_iff]
        change l.val < n + 1 ↔ l.val = n ∨ l.val < n
        omega
      have hNot : i ∉ (Finset.univ.filter fun l : Fin k => l.val < n) := by simp [i]
      rw [hSet, Finset.prod_insert hNot, Finset.prod_insert hNot, ih (by omega)]
      change (b i).gcd (q / (roughGcdPrefix b i).gcd q) * (roughGcdPrefix b i).gcd q =
        (b i * roughGcdPrefix b i).gcd q
      rw [Nat.mul_comm (b i), gcd_mul_eq_gcd_mul_residual _ _ _ hq, Nat.mul_comm]
/-- The gcd allocation of a prefix equals the gcd of that prefix product with q. -/
theorem roughGcdPrefix_allocation {k : ℕ} (q : ℕ) (b : Fin k → ℕ) (hq : 0 < q) (i : Fin k) :
    roughGcdPrefix (roughGcdAllocation q b) i = (roughGcdPrefix b i).gcd q :=
  prod_roughGcdAllocation_prefix q b hq i.val i.isLt.le
/-- Multiplying the allocated gcds gives the gcd of the full product with q. -/
theorem prod_roughGcdAllocation {k : ℕ} (q : ℕ) (b : Fin k → ℕ) (hq : 0 < q) :
    (∏ i, roughGcdAllocation q b i) = (∏ i, b i).gcd q := by
  simpa only [Finset.filter_true_of_mem (fun (i : Fin k) _ => i.isLt)]
    using prod_roughGcdAllocation_prefix q b hq k le_rfl
/-- At each coordinate the allocation equals the gcd with the modulus left by the preceding coordinates. -/
theorem gcd_residual_eq_roughGcdAllocation {k : ℕ} (q : ℕ) (b : Fin k → ℕ)
    (hq : 0 < q) (i : Fin k) :
    (b i).gcd (q / roughGcdPrefix (roughGcdAllocation q b) i) = roughGcdAllocation q b i := by
  rw [roughGcdPrefix_allocation q b hq i]
  rfl
/-- The successive gcd allocations of any tuple form an admissible layer. -/
theorem roughGcdAllocation_mem_layers {k : ℕ} (q : ℕ) (b : Fin k → ℕ) (hq : 0 < q) :
    roughGcdAllocation q b ∈ roughGcdLayers q k := by
  have hP : (∏ i, roughGcdAllocation q b i) ∣ q := by
    rw [prod_roughGcdAllocation q b hq]
    exact Nat.gcd_dvd_right _ _
  refine Finset.mem_filter.mpr ⟨Fintype.mem_piFinset.mpr fun i => ?_, hP⟩
  exact Nat.mem_divisors.mpr ⟨(Finset.dvd_prod_of_mem _ (Finset.mem_univ i)).trans hP, hq.ne'⟩
/-- Characterize a prescribed gcd allocation by the residual gcd condition at every coordinate. -/
theorem roughGcdAllocation_eq_iff {k : ℕ} (q : ℕ) (b g : Fin k → ℕ) (hq : 0 < q) :
    roughGcdAllocation q b = g ↔ ∀ i, (b i).gcd (q / roughGcdPrefix g i) = g i := by
  constructor
  · rintro rfl i
    exact gcd_residual_eq_roughGcdAllocation q b hq i
  · intro h
    funext i
    induction i using Fin.strong_induction_on with
    | h i ih =>
        rw [← h i, ← gcd_residual_eq_roughGcdAllocation q b hq i]
        congr 2
        exact Finset.prod_congr rfl (fun l hl => ih l (Finset.mem_filter.mp hl).2)
/-- Dividing out the allocated common factor leaves the product coprime to the reduced modulus. -/
theorem roughGcdLayer_reduced_coprime {k : ℕ} (q : ℕ) (b g : Fin k → ℕ) (hq : 0 < q)
    (hg : ∀ i, (b i).gcd (q / roughGcdPrefix g i) = g i) :
    ((∏ i, b i) / (∏ i, g i)).Coprime (q / (∏ i, g i)) := by
  rw [← (roughGcdAllocation_eq_iff q b g hq).mpr hg, prod_roughGcdAllocation q b hq]
  exact Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_right _ hq)
/-- Prime indices in a dyadic box satisfying the residual gcd condition of a given layer. -/
def cubeRootPrimeLayerIndices (x : Scale) (p : CubeRootParameters c) (q : ℕ)
    {k : ℕ} (j r g : Fin k → ℕ) (i : Fin k) : Finset ℕ :=
  (cubeRootPrimeBoxIndices x p j r i).filter fun a => (a ^ j i).gcd (q / roughGcdPrefix g i) = g i
/-- Split the logarithmic box value into the contributions of its disjoint gcd layers. -/
theorem cubeRootLogBoxValue_eq_sum_gcdLayers (x : Scale) (p : CubeRootParameters c)
    {q k : ℕ} (hq : 0 < q) (j r : Fin k → ℕ) (α : Circle) :
    cubeRootLogBoxValue x p j r α =
      ∑ g ∈ roughGcdLayers q k, ∑ a ∈ Fintype.piFinset (cubeRootPrimeLayerIndices x p q j r g),
        cubeRootLogTupleValue x p j a α * (cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℂ) := by
  let A := Fintype.piFinset (cubeRootPrimeBoxIndices x p j r)
  let g (a : Fin k → ℕ) := roughGcdAllocation q (fun i => a i ^ j i)
  let w (a : Fin k → ℕ) := cubeRootLogTupleValue x p j a α * (cubeRootDyadicWeight r (cubeRootAtomCoords j a) : ℂ)
  have hMap (a : Fin k → ℕ) (_ha : a ∈ A) : g a ∈ roughGcdLayers q k :=
    roughGcdAllocation_mem_layers q _ hq
  rw [cubeRootLogBoxValue_eq_primeBox]
  change (∑ a ∈ A, w a) = _
  rw [← Finset.sum_fiberwise_of_maps_to hMap w]
  apply Finset.sum_congr rfl
  intro l _hl
  apply Finset.sum_congr _ (fun _ _ => rfl)
  ext a
  simp only [A, g, Finset.mem_filter, Fintype.mem_piFinset, cubeRootPrimeLayerIndices,
    roughGcdAllocation_eq_iff q _ l hq, forall_and]
/-- A prime in a coordinate with nontrivial allocated gcd must be the least prime divisor of that gcd. -/
theorem cubeRootPrimeLayerIndices_eq_minFac (x : Scale) (p : CubeRootParameters c) {q k : ℕ}
    (hq : 0 < q) {j r g : Fin k → ℕ} (hg : g ∈ roughGcdLayers q k) {i : Fin k} {a : ℕ}
    (hi : g i ≠ 1) (ha : a ∈ cubeRootPrimeLayerIndices x p q j r g i) :
    a = (g i).minFac := by
  have hgDiv : g i ∣ q := (Nat.mem_divisors.mp (Fintype.mem_piFinset.mp (Finset.mem_filter.mp hg).1 i)).1
  have hgPos : 0 < g i := Nat.pos_of_dvd_of_pos hgDiv hq
  have haPrime : a.Prime := (Finset.mem_filter.mp (Finset.mem_filter.mp (Finset.mem_filter.mp ha).1).1).2
  have haDiv : g i ∣ a ^ j i := (Finset.mem_filter.mp ha).2 ▸ Nat.gcd_dvd_left _ _
  exact bottom_prime_eq_minFac_of_dvd_power haPrime (by omega) haDiv

/-- The scale of the free coordinates gains the product of all the fixed prime powers. -/
theorem cubeRootFreeBoxScale_mul_fixedPrimePowers_le (x : Scale) (p : CubeRootParameters c)
    {q k : ℕ} (hq : 0 < q) {j r g a : Fin k → ℕ} (hg : g ∈ roughGcdLayers q k)
    (ha : a ∈ Fintype.piFinset (cubeRootPrimeLayerIndices x p q j r g)) :
    (∏ i ∈ Finset.univ.filter (fun i => g i = 1), (2 : ℝ) ^ r i) *
        (∏ i ∈ Finset.univ.filter (fun i => g i ≠ 1), (((g i).minFac ^ j i : ℕ) : ℝ)) ≤
      (2 : ℝ) ^ k * cubeRootBoxScale r := by
  classical
  let R (i : Fin k) := (2 : ℝ) ^ r i
  let f (i : Fin k) := if g i = 1 then R i else (((g i).minFac ^ j i : ℕ) : ℝ)
  have hFactor (i : Fin k) : f i ≤ 2 * R i := by
    by_cases hi : g i = 1
    · simp only [f, ite_eq_left hi]
      exact le_mul_of_one_le_left (by positivity) (by norm_num)
    · rw [show f i = (((g i).minFac ^ j i : ℕ) : ℝ) from ite_eq_right hi,
        ← cubeRootPrimeLayerIndices_eq_minFac x p hq hg hi (Fintype.mem_piFinset.mp ha i)]
      exact (Finset.mem_filter.mp (Finset.mem_filter.mp (Fintype.mem_piFinset.mp ha i)).1).2.2.2
  have h := Finset.prod_le_prod₀ (s := (Finset.univ : Finset (Fin k))) (f := f) (g := fun i => 2 * R i)
    (fun i _ => by dsimp [f]; split <;> positivity) (fun i _ => hFactor i)
  rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin] at h
  rw [← Finset.prod_filter_mul_prod_filter_not Finset.univ (fun i => g i = 1) f] at h
  have hFree : (∏ i ∈ Finset.univ.filter (fun i => g i = 1), f i) =
      ∏ i ∈ Finset.univ.filter (fun i => g i = 1), R i :=
    Finset.prod_congr rfl (fun i hi => ite_eq_left (Finset.mem_filter.mp hi).2)
  have hFixed : (∏ i ∈ Finset.univ.filter (fun i => g i ≠ 1), f i) =
      ∏ i ∈ Finset.univ.filter (fun i => g i ≠ 1), (((g i).minFac ^ j i : ℕ) : ℝ) :=
    Finset.prod_congr rfl (fun i hi => ite_eq_right (Finset.mem_filter.mp hi).2)
  simpa only [hFree, hFixed, R, cubeRootBoxScale] using h

/-- The hybrid reference before multiplying by the reduced Gauss coefficient. -/
def cubeRootLogBoxLayerReference (x : Scale) (p : CubeRootParameters c) {k : ℕ}
    (j r g : Fin k → ℕ) (q : ℕ) (β : ℝ) : ℂ :=
  ∑ J ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅, (-1 : ℂ) ^ (J.card + 1) *
    ∫ t : Fin k → ℝ, ((cubeRootLogTupleWeight x p t * cubeRootDyadicWeight r t : ℝ) : ℂ) *
      e (β * ∏ i, t i) ∂Measure.pi (cubeRootTupleMixedCoordinate x q
        (fun _ => x.X ^ p.roughExponent) j g J)
/-- Recover the box reference by summing the layer references with their principal Gauss factors. -/
theorem cubeRootLogBoxReference_eq_sum_gcdLayers (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} (j r : Fin k → ℕ) (q : ℕ) (β : ℝ) :
    cubeRootLogBoxReference x p j r q β =
      ∑ g ∈ roughGcdLayers q k, gaussPrincipal (q / ∏ i, g i) *
        cubeRootLogBoxLayerReference x p j r g q β := rfl

/-- The exact character twist of one dyadic gcd layer, at its reduced modulus. -/
def cubeRootLogBoxLayerTwist (x : Scale) (p : CubeRootParameters c) (q : ℕ)
    {k : ℕ} (j r g : Fin k → ℕ) (χ : DirichletCharacter ℂ (q / ∏ i, g i)) (β : ℝ) : ℂ :=
  ∑ b ∈ Fintype.piFinset (cubeRootPrimeLayerIndices x p q j r g),
    ((cubeRootLogTupleWeight x p (cubeRootAtomCoords j b) *
      (∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (b i) (j i)) *
      cubeRootDyadicWeight r (cubeRootAtomCoords j b) : ℝ) : ℂ) *
      e (β * ((∏ i, b i ^ j i : ℕ) : ℝ)) * χ (((∏ i, b i ^ j i) / ∏ i, g i : ℕ) : ZMod (q / ∏ i, g i))
/-- Express the error from one logarithmic box layer as a Gauss expansion on the reduced modulus. -/
theorem cubeRootLogBoxLayerError_eq_gauss (x : Scale) (p : CubeRootParameters c) {q k a : ℕ}
    (hq : 0 < q) (ha : a.Coprime q) (j r g : Fin k → ℕ) (hg : g ∈ roughGcdLayers q k)
    [NeZero (q / ∏ i, g i)] (β : ℝ) :
    (∑ b ∈ Fintype.piFinset (cubeRootPrimeLayerIndices x p q j r g),
      cubeRootLogTupleValue x p j b (arcPoint q a β) * (cubeRootDyadicWeight r (cubeRootAtomCoords j b) : ℂ)) -
        gaussPrincipal (q / ∏ i, g i) * cubeRootLogBoxLayerReference x p j r g q β =
      gaussArcExpansion (q := q / ∏ i, g i) (fun χ => cubeRootLogBoxLayerTwist x p q j r g χ β -
        if χ = 1 then cubeRootLogBoxLayerReference x p j r g q β else 0) a := by
  classical
  let A := Fintype.piFinset (cubeRootPrimeLayerIndices x p q j r g)
  let n (b : Fin k → ℕ) := ∏ i, b i ^ j i
  let w (b : Fin k → ℕ) := ((cubeRootLogTupleWeight x p (cubeRootAtomCoords j b) *
    (∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (b i) (j i)) *
    cubeRootDyadicWeight r (cubeRootAtomCoords j b) : ℝ) : ℂ)
  have hD := (Finset.mem_filter.mp hg).2
  have hG (b : Fin k → ℕ) (hb : b ∈ A) : (n b).gcd q = ∏ i, g i := by
    rw [← prod_roughGcdAllocation q (fun i => b i ^ j i) hq]
    rw [(roughGcdAllocation_eq_iff q _ g hq).mpr
      (fun i => (Finset.mem_filter.mp (Fintype.mem_piFinset.mp hb i)).2)]
  have hWeighted :
      (∑ b ∈ A, cubeRootLogTupleValue x p j b (arcPoint q a β) *
        (cubeRootDyadicWeight r (cubeRootAtomCoords j b) : ℂ)) =
      ∑ b ∈ A, w b * frequency (n b) (arcPoint q a β) := by
    apply Finset.sum_congr rfl
    intro b _hb
    simp only [cubeRootLogTupleValue, w, n, Complex.ofReal_mul]
    ring
  change _ = gaussArcExpansion (fun χ => cubeRootLogBoxLayerTwist x p q j r g χ β -
    if χ = 1 then cubeRootLogBoxLayerReference x p j r g q β else 0) a
  rw [← gaussArcExpansion_sub_reference _ _ (ha.coprime_dvd_right (Nat.div_dvd_of_dvd hD)),
    hWeighted]
  rw [← gaussArcExpansion_eq_sum_frequency_gcd A w n hq hD ha hG β]
  rfl
/-- The quotient of a positive modulus by the gcd allocated to its layer is positive. -/
theorem roughGcdLayer_residual_pos {k q : ℕ} (hq : 0 < q) {g : Fin k → ℕ}
    (hg : g ∈ roughGcdLayers q k) : 0 < q / ∏ i, g i := by
  have hDiv := (Finset.mem_filter.mp hg).2
  exact Nat.div_pos (Nat.le_of_dvd hq hDiv) (Nat.pos_of_dvd_of_pos hDiv hq)
/-- Determine the product of all fixed prime powers in the layer from the least primes of their allocated gcds. -/
private theorem cubeRootPrimeLayer_fixed_product (x : Scale) (p : CubeRootParameters c)
    {q k : ℕ} (hq : 0 < q) {j r g b : Fin k → ℕ} (hg : g ∈ roughGcdLayers q k)
    (hb : b ∈ Fintype.piFinset (cubeRootPrimeLayerIndices x p q j r g)) :
    let V := Finset.univ.filter (fun i => g i ≠ 1)
    (∏ i ∈ V, b i ^ j i) = (∏ i ∈ V, (g i).minFac ^ j i) ∧
      (∏ i, g i) ∣ ∏ i ∈ V, b i ^ j i := by
  classical
  let U : Finset (Fin k) := Finset.univ.filter (fun i => g i = 1)
  let V : Finset (Fin k) := Finset.univ.filter (fun i => g i ≠ 1)
  let n (i : Fin k) := b i ^ j i
  have hFixed : (∏ i ∈ V, n i) = ∏ i ∈ V, (g i).minFac ^ j i := by
    apply Finset.prod_congr rfl
    intro i hi
    have hi' : g i ≠ 1 := (Finset.mem_filter.mp hi).2
    exact congrArg (fun a : ℕ => a ^ j i)
      (cubeRootPrimeLayerIndices_eq_minFac x p hq hg hi' (Fintype.mem_piFinset.mp hb i))
  have hDiv : (∏ i, g i) ∣ ∏ i ∈ V, n i := by
    have h₁ : (∏ i ∈ U, g i) = 1 := Finset.prod_eq_one (fun i hi => (Finset.mem_filter.mp hi).2)
    have h₂ := Finset.prod_filter_mul_prod_filter_not Finset.univ (fun i => g i = 1) g
    change (∏ i ∈ U, g i) * (∏ i ∈ V, g i) = ∏ i, g i at h₂
    rw [h₁, one_mul] at h₂
    rw [← h₂]
    apply Finset.prod_dvd_prod_of_dvd
    intro i _hi
    have hA := (Finset.mem_filter.mp (Fintype.mem_piFinset.mp hb i)).2
    exact hA ▸ Nat.gcd_dvd_left _ _
  exact ⟨hFixed, hDiv⟩

/-- The reduced frequency is the product of the free atoms and a fixed factor of the layer. -/
theorem cubeRootPrimeLayer_reduced_frequency (x : Scale) (p : CubeRootParameters c)
    {q k : ℕ} (hq : 0 < q) {j r g b : Fin k → ℕ} (hg : g ∈ roughGcdLayers q k)
    (hb : b ∈ Fintype.piFinset (cubeRootPrimeLayerIndices x p q j r g)) :
    (∏ i, b i ^ j i) / (∏ i, g i) =
      ((∏ i ∈ Finset.univ.filter (fun i => g i ≠ 1), (g i).minFac ^ j i) / (∏ i, g i)) *
        (∏ i ∈ Finset.univ.filter (fun i => g i = 1), b i ^ j i) := by
  let U : Finset (Fin k) := Finset.univ.filter (fun i => g i = 1)
  let V : Finset (Fin k) := Finset.univ.filter (fun i => g i ≠ 1)
  let n (i : Fin k) := b i ^ j i
  obtain ⟨hFixed, hDiv⟩ := cubeRootPrimeLayer_fixed_product x p hq hg hb
  have hN := Finset.prod_filter_mul_prod_filter_not Finset.univ (fun i => g i = 1) n
  change (∏ i ∈ U, n i) * (∏ i ∈ V, n i) = ∏ i, n i at hN
  change (∏ i, n i) / (∏ i, g i) = _ * (∏ i ∈ U, n i)
  rw [← hN, Nat.mul_div_assoc _ hDiv, hFixed, Nat.mul_comm]

/-- The scale of the free coordinates is divided by at least the gcd of the layer. -/
theorem cubeRootFreeBoxScale_le_div_layerProduct (x : Scale) (p : CubeRootParameters c)
    {q k : ℕ} (hq : 0 < q) {j r g a : Fin k → ℕ} (hg : g ∈ roughGcdLayers q k)
    (ha : a ∈ Fintype.piFinset (cubeRootPrimeLayerIndices x p q j r g)) :
    (∏ i ∈ Finset.univ.filter (fun i => g i = 1), (2 : ℝ) ^ r i) ≤
      (2 : ℝ) ^ k * cubeRootBoxScale r / ((∏ i, g i : ℕ) : ℝ) := by
  let D : ℕ := ∏ i, g i
  let V : Finset (Fin k) := Finset.univ.filter (fun i => g i ≠ 1)
  have hDiv : D ∣ q := (Finset.mem_filter.mp hg).2
  have hPos : 0 < D := Nat.pos_of_dvd_of_pos hDiv hq
  obtain ⟨hEq, hDivFixed⟩ := cubeRootPrimeLayer_fixed_product x p hq hg ha
  have hProd : D ∣ ∏ i ∈ V, (g i).minFac ^ j i := by
    rw [← hEq]
    exact hDivFixed
  have hFixed : 0 < ∏ i ∈ V, (g i).minFac ^ j i :=
    Finset.prod_pos fun i _ => pow_pos (Nat.minFac_pos (g i)) _
  have hD : (D : ℝ) ≤ ∏ i ∈ V, (((g i).minFac ^ j i : ℕ) : ℝ) := by
    exact_mod_cast Nat.le_of_dvd hFixed hProd
  have hD₀ : (0 : ℝ) < D := Nat.cast_pos.mpr hPos
  apply (le_div_iff₀ hD₀).mpr
  exact (mul_le_mul_of_nonneg_left hD (Finset.prod_nonneg (fun _ _ => by positivity))).trans
    (cubeRootFreeBoxScale_mul_fixedPrimePowers_le x p hq hg ha)

/-- The reduced character depends multiplicatively on the fixed and free coordinates. -/
theorem cubeRootPrimeLayer_character_factor (x : Scale) (p : CubeRootParameters c)
    {q k : ℕ} (hq : 0 < q) {j r g b : Fin k → ℕ} (hg : g ∈ roughGcdLayers q k)
    (hb : b ∈ Fintype.piFinset (cubeRootPrimeLayerIndices x p q j r g))
    (χ : DirichletCharacter ℂ (q / ∏ i, g i)) :
    χ (((∏ i, b i ^ j i) / ∏ i, g i : ℕ) : ZMod (q / ∏ i, g i)) =
      χ ((((∏ i ∈ Finset.univ.filter (fun i => g i ≠ 1), (g i).minFac ^ j i) /
        ∏ i, g i : ℕ) : ZMod (q / ∏ i, g i))) *
      ∏ i ∈ Finset.univ.filter (fun i => g i = 1), χ (((b i ^ j i : ℕ) : ZMod (q / ∏ i, g i))) := by
  rw [cubeRootPrimeLayer_reduced_frequency x p hq hg hb, Nat.cast_mul, map_mul, Nat.cast_prod, map_prod]

/-- The original box error is the sum of the discrete and mixed-reference differences on matching layers. -/
theorem cubeRootLogBox_arcError_eq_sum_gcdLayers (x : Scale) (p : CubeRootParameters c)
    {q k : ℕ} (hq : 0 < q) (j r : Fin k → ℕ) (a : ℕ) (β : ℝ) :
    arcError (cubeRootLogBoxValue x p j r) (cubeRootLogBoxReference x p j r) q a β =
      ∑ g ∈ roughGcdLayers q k,
        ((∑ b ∈ Fintype.piFinset (cubeRootPrimeLayerIndices x p q j r g),
          cubeRootLogTupleValue x p j b (arcPoint q a β) * (cubeRootDyadicWeight r (cubeRootAtomCoords j b) : ℂ)) -
          gaussPrincipal (q / ∏ i, g i) * cubeRootLogBoxLayerReference x p j r g q β) := by
  rw [arcError, cubeRootLogBoxValue_eq_sum_gcdLayers x p hq,
    cubeRootLogBoxReference_eq_sum_gcdLayers, Finset.sum_sub_distrib]

/-- Restricting ordinary primes to a unit layer deletes only primes dividing the original modulus. -/
theorem norm_sum_prime_sub_unit_filter_le {q r : ℕ} (hq : q ≠ 0) (hr : r ∣ q)
    (S : Finset ℕ) (w : ℕ → ℂ) {B : ℝ} (hB : 0 ≤ B)
    (hPrime : ∀ a ∈ S, a.Prime) (hWeight : ∀ a ∈ S, ‖w a‖ ≤ B) :
    ‖(∑ a ∈ S, w a) - ∑ a ∈ S.filter (fun a => a.Coprime r), w a‖ ≤ (q.divisors.card : ℝ) * B := by
  let D := S.filter fun a => ¬ a.Coprime r
  have hSub : D ⊆ q.divisors := by
    intro a ha
    obtain ⟨haS, haN⟩ := Finset.mem_filter.mp ha
    have hDiv : a ∣ r := Classical.not_not.mp (fun h => haN ((hPrime a haS).coprime_iff_not_dvd.mpr h))
    exact Nat.mem_divisors.mpr ⟨hDiv.trans hr, hq⟩
  have hEq : (∑ a ∈ S, w a) - (∑ a ∈ S.filter (fun a => a.Coprime r), w a) =
      ∑ a ∈ D, w a := by
    rw [← Finset.sum_filter_add_sum_filter_not S (fun a => a.Coprime r) w]
    abel
  rw [hEq]
  calc
    _ ≤ ∑ a ∈ D, ‖w a‖ := norm_sum_le _ _
    _ ≤ ∑ _a ∈ D, B := Finset.sum_le_sum fun a ha => hWeight a (Finset.mem_filter.mp ha).1
    _ = (D.card : ℝ) * B := by rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Finset.card_le_card hSub)) hB

end LeanGoldbach
