/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCellLinearBounds
import LeanGoldbach.CubeRootGroupFloorDensity

/-! Translate the ordered simplex by certified lower bounds for the first
coordinate and the successive gaps. Separate coordinate bounds improve
the harmonic denominator without affecting the ordering after translation. -/

noncomputable section
open Finset MeasureTheory

namespace LeanGoldbach
/-- A coordinate index, a proposed rational lower bound and a cell dual that certifies it. -/
structure CubeRootFloorWitness (d : ℕ) where
  index : Fin (d+1)
  lower : ℚ
  dual : CubeRootCellDual d
/-- A table row with dual witnesses for lower bounds on adjacent steps and individual coordinates. -/
structure CubeRootShiftedFloorCertificate (m : ℕ) where
  row : CubeRoot31MarkRow
  steps : List (CubeRootFloorWitness (m+1))
  coordinates : List (CubeRootFloorWitness (m+1))

namespace CubeRootShiftedFloorCertificate

variable {m : ℕ}
/-- The coordinate labels of a shifted-floor certificate with m+2 atoms. -/ abbrev Label (m : ℕ) := Fin (m+2)
/-- The rational indicator vector of a coordinate label. -/
private def unit (i j : Label m) : ℚ := if i = j then 1 else 0
/-- The linear objective whose negative is a coordinate or an adjacent increment. -/
private def target (step : Bool) (i : Label m) : Label m → ℚ :=
  Fin.cases (fun j => -unit 0 j)
    (fun a j => (if step then unit a.castSucc j else 0) - unit a.succ j) i
/-- Evaluates the first coordinate, an adjacent increment or an individual coordinate according to the index and step flag. -/
private def eval (step : Bool) (θ : Label m → ℝ) (i : Label m) : ℝ :=
  Fin.cases (θ 0) (fun a => θ a.succ - (if step then θ a.castSucc else 0)) i
/-- Pairing the target with the coordinate tuple gives the negative of the witness quantity. -/
private theorem target_sum (step : Bool) (θ : Label m → ℝ) (i : Label m) :
    ∑ j, ((target step i j : ℚ) : ℝ)*θ j = -eval step θ i := by
  have h (a : Label m) : ∑ j, ((unit a j : ℚ) : ℝ) * θ j = θ a := by simp [unit, apply_ite (fun q : ℚ => (q : ℝ)), ite_mul]
  refine Fin.cases ?_ (fun a => ?_) i
  · simpa [target, eval] using congrArg Neg.neg (h 0)
  · cases step <;> simp [target, eval, sub_mul, sum_sub_distrib, h]
/-- Checks the cell dual and its upper bound against the proposed coordinate or increment floor. -/
private def checkWitness (r : CubeRoot31MarkRow) (step : Bool) (w : CubeRootFloorWitness (m+1)) : Bool :=
  w.dual.check r (target step w.index) && decide (w.lower ≤ -w.dual.bound r)
/-- A checked witness bounds its coordinate or increment from below throughout the closed row cell. -/
private theorem witness_le {r : CubeRoot31MarkRow} {step : Bool} (w : CubeRootFloorWitness (m+1))
    (h : checkWitness r step w = true) (p : CubeRootParameters .saving31Over200)
    {θ : Label m → ℝ} (hθ : θ ∈ r.cell (m+1) p 0) : (w.lower : ℝ) ≤ eval step θ w.index := by
  simp only [checkWitness, Bool.and_eq_true, decide_eq_true_eq] at h
  have hD := w.dual.sound r _ h.1 p hθ
  rw [target_sum] at hD
  have hB : (w.lower : ℝ) ≤ -(w.dual.bound r : ℝ) := by exact_mod_cast h.2
  linarith only [hD, hB]
/-- The default increment floor, positive at the first coordinate and at group breaks. -/
private def baseStep (r : CubeRoot31MarkRow) (i : Label m) : ℚ :=
  Fin.cases (7/200) (fun a => if a ∈ r.groupEnds (m+1) then 7/200 else 0) i
/-- The base step is a lower bound for the corresponding increment on the closed cell. -/
private theorem baseStep_le (r : CubeRoot31MarkRow) (p : CubeRootParameters .saving31Over200)
    {θ : Label m → ℝ} (hθ : θ ∈ r.cell (m+1) p 0) (i : Label m) :
    (baseStep r i : ℝ) ≤ eval true θ i := by
  have hW : p.width = 7/200 := by norm_num [CubeRootParameters.width, CubeRootParameters.upper,
    CubeRootParameters.lower, CubeRootCase.endpoint]
  refine Fin.cases ?_ (fun a => ?_) i
  · simpa [baseStep, eval, hW] using ((r.cell_subset _ p 0 hθ).1 0).1
  · have hs := (CubeRootCellConstraint.gapLower a).holds r p hθ
    simp only [CubeRootCellConstraint.coefficient, Int.cast_sub, sub_mul, sum_sub_distrib] at hs
    have he (i : Label m) : ∑ j, ((if i = j then 1 else 0 : ℤ) : ℝ)*θ j = θ i := by
      simp [Int.cast_ite, ite_mul]
    change (∑ j, ((if a.castSucc = j then 1 else 0 : ℤ) : ℝ)*θ j) -
      (∑ j, ((if a.succ = j then 1 else 0 : ℤ) : ℝ)*θ j) ≤ _ at hs
    rw [he, he] at hs
    by_cases hc : a ∈ r.groupEnds (m+1) <;>
      simp [baseStep, eval, CubeRootCellConstraint.rhsUnits, hc] at hs ⊢ <;> linarith only [hs]
/-- Raises a base floor using the first witness with the requested label. -/
private def improve (ws : List (CubeRootFloorWitness (m+1))) (i : Label m) (base : ℚ) : ℚ :=
  match ws.find? (fun w => w.index == i) with
  | some w => max base w.lower
  | none => base
/-- A valid list of witnesses preserves the lower-bound property when it improves a base floor. -/
private theorem improve_le {r : CubeRoot31MarkRow} {step : Bool} {ws : List (CubeRootFloorWitness (m+1))}
    (h : ws.all (checkWitness r step) = true) (i : Label m) (p : CubeRootParameters .saving31Over200)
    {θ : Label m → ℝ} (hθ : θ ∈ r.cell (m+1) p 0) {b : ℚ} (hb : (b : ℝ) ≤ eval step θ i) :
    (improve ws i b : ℝ) ≤ eval step θ i := by
  unfold improve
  split
  next w hw =>
    have hbit := List.find?_some (p := fun v : CubeRootFloorWitness (m+1) => v.index == i) hw
    have he : w.index = i := beq_iff_eq.mp hbit
    exact_mod_cast max_le hb (he ▸ witness_le w (List.all_eq_true.mp h _ (List.mem_of_find?_eq_some hw)) p hθ)
  next => exact hb
/-- Improving a floor always retains at least its base value. -/
private theorem base_le_improve (ws : List (CubeRootFloorWitness (m+1))) (i : Label m) (b : ℚ) :
    b ≤ improve ws i b := by unfold improve; split <;> simp
/-- The lower bound for one increment after the row's step witnesses have been applied. -/
private def increment (s : CubeRootShiftedFloorCertificate m) (i : Label m) : ℚ :=
  improve s.steps i (baseStep s.row i)
/-- The cumulative increment floor up to a given coordinate. -/
private def floor (s : CubeRootShiftedFloorCertificate m) (i : Label m) : ℚ :=
  ∑ j ∈ Iic i, s.increment j
/-- The coordinate floor used in the harmonic denominator after applying the coordinate witnesses. -/
private def denominator (s : CubeRootShiftedFloorCertificate m) (i : Label m) : ℚ :=
  improve s.coordinates i (s.floor i)
/-- A rational upper bound using the remaining simplex mass and the product of reciprocal coordinate floors. -/
def volumeBound (s : CubeRootShiftedFloorCertificate m) : ℚ :=
  (∏ i, (s.denominator i)⁻¹) * (max 0 (1-∑ i, s.floor i) ^ (m+1) /
    (((m+1).factorial : ℚ) * (m+2).factorial))
/-- Checks both witness lists, positivity of the denominators and the resulting direct-density charge. -/
def valid (s : CubeRootShiftedFloorCertificate m) : Bool :=
  s.steps.all (checkWitness s.row true) && s.coordinates.all (checkWitness s.row false) &&
    (List.finRange (m+2)).all (fun i => decide (0 < s.denominator i)) &&
    decide (|(s.row.coefficient : ℚ)| * s.volumeBound ≤ (s.row.directUnits : ℚ) / 10^12)
/-- The next cumulative floor equals the preceding floor plus the next certified increment. -/
private theorem floor_succ (s : CubeRootShiftedFloorCertificate m) (j : Fin (m+1)) :
    s.floor j.succ = s.floor j.castSucc + s.increment j.succ := by
  have h : Iic j.succ = insert j.succ (Iic j.castSucc) := by
    ext a
    simp only [mem_Iic, mem_insert]
    change a.val ≤ j.val+1 ↔ _ ∨ a.val ≤ j.val
    rw [Fin.ext_iff]
    change a.val ≤ j.val+1 ↔ a.val = j.val+1 ∨ a.val ≤ j.val
    omega
  simp [floor, h, j.castSucc_lt_succ.not_ge, add_comm]
/-- A valid shifted-floor certificate bounds its row's direct-window density by the stored charge on the central scale. -/
theorem windowDensity_le_units (s : CubeRootShiftedFloorCertificate m) (hm : m+2 ≤ groupedMaxAtoms)
    (hr : s.row ∈ cubeRoot31MarkRows (m+2)) (h : s.valid = true)
    (x : Scale) (p : CubeRootParameters .saving31Over200) (hCells : CubeRoot31ClosedCellsCover p)
    (part : RoughLogPart) {η : ℝ} (hη : 0 < η) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (s.row.directWindow (m+1) p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((s.row.directUnits : ℝ) / 10^12) := by
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hStep, hDen⟩, hPos⟩, hCost⟩ := h
  have hLower (i : Label m) : 0 < s.denominator i := of_decide_eq_true (List.all_eq_true.mp hPos i (List.mem_finRange _))
  have hPosV : 0 ≤ s.volumeBound := by
    unfold volumeBound
    exact mul_nonneg (prod_nonneg fun i _ => inv_nonneg.mpr (hLower i).le) (by positivity)
  apply s.row.windowDensity_le_units_of_harmonic hm hr x p hCells part hη hu hScale hPosV _ hCost
  by_cases hc : (s.row.cell (m+1) p 0).Nonempty
  swap
  · simp only [Set.not_nonempty_iff_eq_empty.mp hc, Set.image_empty, setIntegral_empty]
    exact_mod_cast hPosV
  have hShift {θ : Label m → ℝ} (hθ : θ ∈ s.row.cell (m+1) p 0) (i : Label m) :
      (s.increment i : ℝ) ≤ eval true θ i :=
    improve_le hStep i p hθ (baseStep_le s.row p hθ i)
  have hOrder {θ : Label m → ℝ} (hθ : θ ∈ s.row.cell (m+1) p 0) :
      Monotone (fun i => θ i - (s.floor i : ℝ)) := by
    apply Fin.monotone_iff_le_succ.mpr
    intro j
    have hg := hShift hθ j.succ
    simp only [eval, Fin.cases_succ, ite_true] at hg
    simp only [floor_succ, Rat.cast_add]
    linarith only [hg]
  have hf {θ : Label m → ℝ} (hθ : θ ∈ s.row.cell (m+1) p 0) (i : Label m) : (s.floor i : ℝ) ≤ θ i := by
    have h0 := hShift hθ 0
    have ho := hOrder hθ (Fin.zero_le i)
    have hiic : Iic (0 : Label m) = {0} := by
      ext j
      simp only [mem_Iic, mem_singleton]
      exact ⟨fun hj => le_antisymm hj (Fin.zero_le j), fun hj => hj.le⟩
    have hf0 : s.floor 0 = s.increment 0 := by simp [floor, hiic]
    change θ 0 - (s.floor 0 : ℝ) ≤ _ at ho
    rw [hf0] at ho
    change (s.increment 0 : ℝ) ≤ θ 0 at h0
    linarith only [h0, ho]
  have hD {θ : Label m → ℝ} (hθ : θ ∈ s.row.cell (m+1) p 0) (i : Label m) : (s.denominator i : ℝ) ≤ θ i := by
    have he : eval false θ i = θ i := by refine Fin.cases rfl (fun j => ?_) i; simp [eval]
    rw [← he]
    exact improve_le hDen i p hθ (he.symm ▸ hf hθ i)
  obtain ⟨θ, hθ⟩ := hc
  have hSum := (sum_le_sum fun i _ => hf hθ i).trans_eq (s.row.cell_subset _ p 0 hθ).2.2.1
  have hVol := cubeRootGroupedDirect_harmonic_le (s.row.cell_compact (m+1) p 0)
    (fun i => (s.floor i : ℝ)) (fun i => (s.denominator i : ℝ)) (fun i => by exact_mod_cast hLower i)
    (fun i => by exact_mod_cast base_le_improve s.coordinates i (s.floor i))
    (fun _ hθ => hD hθ) (fun _ hθ => hOrder hθ) (fun _ hθ => (s.row.cell_subset _ p 0 hθ).2.2.1)
    (sub_nonneg.mpr hSum)
  simp_rw [cubeRootSimplexHarmonic_eq]
  refine hVol.trans_eq ?_
  symm
  unfold volumeBound
  push_cast
  rw [max_eq_right (sub_nonneg.mpr hSum)]

end CubeRootShiftedFloorCertificate
end LeanGoldbach
