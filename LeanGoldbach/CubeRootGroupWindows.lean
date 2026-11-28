/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCertifiedMarks
import LeanGoldbach.CubeRootGroupPatterns

/-! Smooth direct windows for the group-gap cuts of the rational certificate. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

/-- All labelings of all central dilates of a normalized set of exponent tuples. -/
private def cubeRootCentralOrbit {m : ℕ} (K : Set (Fin m → ℝ)) : Set (Fin m → ℝ) :=
  ⋃ ρ : Equiv.Perm (Fin m), (fun v : ℝ × (Fin m → ℝ) => (v.1 • v.2) ∘ ρ) ''
    (Set.Icc (1/2) (3/2) ×ˢ K)
/-- The bounded dilation and permutation orbit of a compact central set is compact. -/
private theorem cubeRootCentralOrbit_compact {m : ℕ} {K : Set (Fin m → ℝ)} (hK : IsCompact K) :
    IsCompact (cubeRootCentralOrbit K) := by
  apply isCompact_iUnion
  intro ρ
  apply (isCompact_Icc.prod hK).image
  exact continuous_pi (fun i => continuous_fst.mul ((continuous_apply (ρ i)).comp continuous_snd))
/-- A permitted dilation followed by a permutation lies in the central orbit. -/
private theorem cubeRootCentralOrbit_mem {m : ℕ} {K : Set (Fin m → ℝ)} {θ : Fin m → ℝ} (hθ : θ ∈ K)
    (ρ : Equiv.Perm (Fin m)) {s : ℝ} (hs : |s-1| ≤ 1/2) : (s • θ) ∘ ρ ∈ cubeRootCentralOrbit K := by
  obtain ⟨hl, hu⟩ := abs_le.mp hs
  exact Set.mem_iUnion.mpr ⟨ρ, ⟨(s, θ), ⟨⟨by linarith only [hl], by linarith only [hu]⟩, hθ⟩, rfl⟩⟩
/-- The two central dilation-permutation orbits remain disjoint under the stated separation hypotheses. -/
private theorem cubeRootCentralOrbit_disjoint {m : ℕ} {K B : Set (Fin m → ℝ)} (hKB : Disjoint K B)
    (hK : ∀ θ ∈ K, Monotone θ ∧ ∑ i, θ i = 1) (hB : ∀ θ ∈ B, Monotone θ ∧ ∑ i, θ i = 1) :
    Disjoint (cubeRootCentralOrbit K) (cubeRootCentralOrbit B) := by
  refine Set.disjoint_left.mpr ?_
  intro x hx hy
  obtain ⟨ρ, ⟨s, θ⟩, ⟨hs, hθ⟩, rfl⟩ := Set.mem_iUnion.mp hx
  obtain ⟨σ, ⟨t, φ⟩, ⟨ht, hφ⟩, he⟩ := Set.mem_iUnion.mp hy
  change (t • φ) ∘ σ = (s • θ) ∘ ρ at he
  have hSum (u : ℝ) (f : Fin m → ℝ) (e : Equiv.Perm (Fin m)) (hf : ∑ i, f i = 1) :
      (∑ i, ((u • f) ∘ e) i) = u := by
    change (∑ i, (u • f) (e i)) = u
    rw [Equiv.sum_comp e (u • f)]
    simp only [Pi.smul_apply, smul_eq_mul, ← mul_sum, hf, mul_one]
  have hst : t = s := (hSum t φ σ (hB φ hφ).2).symm.trans
    ((congrArg (fun f : Fin m → ℝ => ∑ i, f i) he).trans (hSum s θ ρ (hK θ hθ).2))
  subst t
  have hs₀ : s ≠ 0 := by linarith only [hs.1]
  have hPerm : φ ∘ σ = θ ∘ ρ := by
    funext i
    exact mul_left_cancel₀ hs₀ (congrFun he i)
  have hEq : φ = θ := by
    let e := ρ.symm.trans σ
    have hUndo : φ ∘ e = θ := by
      funext i
      simpa [e, Function.comp_def] using congrFun hPerm (ρ.symm i)
    have hSort := Tuple.unique_monotone (σ := Equiv.refl (Fin m)) (τ := e)
      (show Monotone (φ ∘ Equiv.refl _) from (hB φ hφ).1) (hUndo ▸ (hK θ hθ).1)
    exact hSort.trans hUndo
  exact Set.disjoint_left.mp hKB hθ (hEq ▸ hφ)

/-- An ordered compact core can be selected smoothly in absolute exponent
coordinates, uniformly under permutation and central rescaling. -/
theorem exists_cubeRootSubregionBump {c : CubeRootCase} (p : CubeRootParameters c) {m : ℕ}
    (short : Finset (Finset (Fin m))) {K U : Set (Fin m → ℝ)} (hK : IsCompact K)
    (hBase : K ⊆ cubeRootClosedRegion p short) (hU : IsOpen U) (hInside : K ⊆ U) :
    ∃ w : (Fin m → ℝ) → ℝ, ContDiff ℝ ∞ w ∧ (∀ a, w a ∈ Set.Icc 0 1) ∧
      (∀ θ ∈ K, ∀ (ρ : Equiv.Perm (Fin m)) (s : ℝ), |s-1| ≤ 1/2 → w ((s • θ) ∘ ρ) = 1) ∧
      (∀ θ ∈ cubeRootClosedRegion p short, ∀ (ρ : Equiv.Perm (Fin m)) (s : ℝ),
        |s-1| ≤ 1/2 → w ((s • θ) ∘ ρ) ≠ 0 → θ ∈ U) := by
  let bad := cubeRootClosedRegion p short \ U
  have hBad : IsCompact bad := (isCompact_cubeRootClosedRegion p short).diff hU
  have hDisj : Disjoint (cubeRootCentralOrbit K) (cubeRootCentralOrbit bad) :=
    cubeRootCentralOrbit_disjoint (Set.disjoint_left.mpr fun a ha hb => hb.2 (hInside ha))
      (fun θ hθ => ⟨(hBase hθ).2.1, (hBase hθ).2.2.1⟩)
      (fun θ hθ => ⟨hθ.1.2.1, hθ.1.2.2.1⟩)
  obtain ⟨w, hw, hRange, hSupport, hOne⟩ := exists_contDiff_support_eq_eq_one_iff
    (cubeRootCentralOrbit_compact hBad).isClosed.isOpen_compl (cubeRootCentralOrbit_compact hK).isClosed
    (Set.disjoint_left.mp hDisj : cubeRootCentralOrbit K ⊆ (cubeRootCentralOrbit bad)ᶜ)
  refine ⟨w, hw, fun a => hRange ⟨a, rfl⟩, fun θ hθ ρ s hs => (hOne _).mp (cubeRootCentralOrbit_mem hθ ρ hs), ?_⟩
  intro θ hθ ρ s hs hw₀
  by_contra h
  have hSupp : (s • θ) ∘ ρ ∈ Function.support w := hw₀
  rw [hSupport] at hSupp
  exact hSupp (cubeRootCentralOrbit_mem (K := bad) ⟨hθ, h⟩ ρ hs)

/-- The group cuts prescribe lower bounds on signed consecutive gaps. -/
def cubeRootGroupGap {k : ℕ} (w : ℝ) (ends : Finset (Fin k)) (θ : Fin (k + 1) → ℝ) (a : Fin k) : ℝ :=
  if a ∈ ends then θ a.succ - θ a.castSucc - w else w - (θ a.succ - θ a.castSucc)
/-- The signed gap defining membership at a group boundary varies continuously. -/
private theorem continuous_cubeRootGroupGap {k : ℕ} (w : ℝ) (ends : Finset (Fin k)) (a : Fin k) :
    Continuous (fun θ => cubeRootGroupGap w ends θ a) := by
  unfold cubeRootGroupGap
  split_ifs <;> fun_prop
/-- Closed pattern cell with margin η in each of the prescribed signed group-gap inequalities. -/
def cubeRootGroupCell {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    (short : Finset (Finset (Fin (k + 1)))) (ends : Finset (Fin k)) (η : ℝ) : Set (Fin (k+1) → ℝ) :=
  cubeRootClosedRegion p short ∩ {θ | ∀ a, η ≤ cubeRootGroupGap p.width ends θ a}
/-- The pattern cell with group-gap margins is compact. -/
theorem isCompact_cubeRootGroupCell {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    (short : Finset (Finset (Fin (k + 1)))) (ends : Finset (Fin k)) (η : ℝ) :
    IsCompact (cubeRootGroupCell p short ends η) := by
  apply (isCompact_cubeRootClosedRegion p short).inter_right
  rw [Set.ofPred_forall]
  exact isClosed_iInter fun a => isClosed_le continuous_const (continuous_cubeRootGroupGap _ _ a)
/-- Constructs a smooth bounded plateau covering the separated group core under dilations and permutations. -/
theorem exists_cubeRootGroupBump {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    (short : Finset (Finset (Fin (k + 1)))) (ends : Finset (Fin k)) {η : ℝ} (hη : 0 < η) :
    ∃ w : (Fin (k+1) → ℝ) → ℝ, ContDiff ℝ ∞ w ∧ (∀ a, w a ∈ Set.Icc 0 1) ∧
      (∀ θ ∈ cubeRootGroupCell p short ends η, ∀ (ρ : Equiv.Perm (Fin (k+1))) (s : ℝ),
        |s-1| ≤ 1/2 → w ((s • θ) ∘ ρ) = 1) ∧
      (∀ θ ∈ cubeRootClosedRegion p short, ∀ (ρ : Equiv.Perm (Fin (k+1))) (s : ℝ),
        |s-1| ≤ 1/2 → w ((s • θ) ∘ ρ) ≠ 0 → ∀ a, 0 < cubeRootGroupGap p.width ends θ a) := by
  let U := {θ | ∀ a, 0 < cubeRootGroupGap p.width ends θ a}
  have hU : IsOpen U := by
    dsimp only [U]
    rw [Set.ofPred_forall]
    exact isOpen_iInter_of_finite fun a => isOpen_lt continuous_const (continuous_cubeRootGroupGap _ _ a)
  exact exists_cubeRootSubregionBump p short (isCompact_cubeRootGroupCell p short ends η)
    Set.inter_subset_left hU (fun _ hθ i => hη.trans_le (hθ.2 i))

namespace CubeRoot31MarkRow

/-- Cut after precisely the last index of each group other than the final group. -/
def groupEnds (r : CubeRoot31MarkRow) (k : ℕ) : Finset (Fin k) :=
  univ.filter (fun a => a.val + 1 ∈ r.groupSizes.scanl (· + ·) 0)

/-- Labelled rows impose no gap cut. Grouped rows impose their prescribed cuts,
with an optional shrinkage η for the interior plateau. -/
def cell (r : CubeRoot31MarkRow) (k : ℕ) (p : CubeRootParameters .saving31Over200) (η : ℝ) :=
  if r.groupSizes = [] then cubeRootClosedRegion p (r.pattern (k+1))
  else cubeRootGroupCell p (r.pattern (k+1)) (r.groupEnds k) η
/-- The closed cell of a single table row is compact. -/
theorem cell_compact (r : CubeRoot31MarkRow) (k : ℕ) (p : CubeRootParameters .saving31Over200) (η : ℝ) :
    IsCompact (r.cell k p η) := by
  unfold cell
  split_ifs
  · exact isCompact_cubeRootClosedRegion p _
  · exact isCompact_cubeRootGroupCell p _ _ _
/-- The cell of a row lies in the closed region for its encoded pattern. -/
theorem cell_subset (r : CubeRoot31MarkRow) (k : ℕ) (p : CubeRootParameters .saving31Over200) (η : ℝ) :
    r.cell k p η ⊆ cubeRootClosedRegion p (r.pattern (k+1)) := by
  unfold cell
  split_ifs
  · exact Set.Subset.rfl
  · exact Set.inter_subset_left

/-- Choose a smooth cutoff equal to one on the row core whose nonzero values on the closed pattern region require the row's weak gap conditions. -/
theorem exists_bump (r : CubeRoot31MarkRow) (k : ℕ) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) :
    ∃ b : (Fin (k+1) → ℝ) → ℝ, ContDiff ℝ ∞ b ∧ (∀ a, b a ∈ Set.Icc 0 1) ∧
      (∀ θ ∈ r.cell k p η, ∀ (ρ : Equiv.Perm (Fin (k+1))) (s : ℝ), |s-1| ≤ 1/2 → b ((s • θ) ∘ ρ) = 1) ∧
      (∀ θ ∈ cubeRootClosedRegion p (r.pattern (k+1)), ∀ (ρ : Equiv.Perm (Fin (k+1))) (s : ℝ),
        |s-1| ≤ 1/2 → b ((s • θ) ∘ ρ) ≠ 0 → θ ∈ r.cell k p 0) := by
  unfold cell
  split_ifs with hg
  · exact ⟨fun _ => 1, contDiff_const, fun _ => ⟨zero_le_one, le_rfl⟩, fun _ _ _ _ _ => rfl,
      fun _ hθ _ _ _ _ => hθ⟩
  obtain ⟨b, hb, hRange, hCore, hInside⟩ := exists_cubeRootGroupBump p (r.pattern (k+1)) (r.groupEnds k) hη
  exact ⟨b, hb, hRange, hCore, fun θ hθ ρ s hs hPos => ⟨hθ, fun a => (hInside θ hθ ρ s hs hPos a).le⟩⟩
/-- Row-specific direct window combining the ordered pattern window and the group's smooth plateau at the matching arity. -/
def directWindow (r : CubeRoot31MarkRow) (k : ℕ) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) (m : ℕ) (j : Fin m → ℕ) (θ : Fin m → ℝ) : ℝ :=
  if h : m = k+1 then cubeRootOrderedRegionWindow p (r.pattern (k+1)) m j θ *
    (r.exists_bump k p hη).choose (θ ∘ Fin.cast h.symm) else 0
/-- The direct row window lies between zero and the parent ordered pattern window. -/
theorem directWindow_bounds (r : CubeRoot31MarkRow) (k : ℕ) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) (m : ℕ) (j : Fin m → ℕ) (θ : Fin m → ℝ) :
    r.directWindow k p hη m j θ ∈ Set.Icc 0 (cubeRootOrderedRegionWindow p (r.pattern (k+1)) m j θ) := by
  have hW := cubeRootOrderedRegionWindow_nonneg p (r.pattern (k+1)) m j θ
  unfold directWindow
  split_ifs with h
  · have hR := (r.exists_bump k p hη).choose_spec.2.1 (θ ∘ Fin.cast h.symm)
    exact ⟨mul_nonneg hW hR.1, mul_le_of_le_one_right hW hR.2⟩
  · exact ⟨le_rfl, hW⟩
/-- The direct row window is smooth in the coordinate vector. -/
theorem contDiff_directWindow (r : CubeRoot31MarkRow) (k : ℕ) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) (m : ℕ) (j : Fin m → ℕ) : ContDiff ℝ ∞ (r.directWindow k p hη m j) := by
  unfold directWindow
  split_ifs with h
  · exact (contDiff_cubeRootOrderedRegionWindow p _ m j).mul
      ((r.exists_bump k p hη).choose_spec.1.comp
        (contDiff_pi.mpr fun i => contDiff_apply ℝ _ (Fin.cast h.symm i)))
  · exact contDiff_const
/-- On the scaled and permuted group core the direct window equals the full ordered pattern window. -/
theorem directWindow_on_core (r : CubeRoot31MarkRow) (k : ℕ) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) {θ : Fin (k+1) → ℝ} (hθ : θ ∈ r.cell k p η)
    (ρ : Equiv.Perm (Fin (k+1))) (j : Fin (k+1) → ℕ) {s : ℝ} (hs : |s-1| ≤ 1/2) :
    r.directWindow k p hη (k+1) j ((s • θ) ∘ ρ) =
      cubeRootOrderedRegionWindow p (r.pattern (k+1)) (k+1) j ((s • θ) ∘ ρ) := by
  simp [directWindow, (r.exists_bump k p hη).choose_spec.2.2.1 θ hθ ρ s hs]
/-- A tuple selected by the direct window under the given conditions belongs to the row's closed cell. -/
theorem directWindow_selects (r : CubeRoot31MarkRow) (k : ℕ) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) {θ : Fin (k+1) → ℝ} (hθ : θ ∈ cubeRootClosedRegion p (r.pattern (k+1)))
    (ρ : Equiv.Perm (Fin (k+1))) (j : Fin (k+1) → ℕ) {s : ℝ} (hs : |s-1| ≤ 1/2)
    (hw : 0 < r.directWindow k p hη (k+1) j ((s • θ) ∘ ρ)) : θ ∈ r.cell k p 0 := by
  apply (r.exists_bump k p hη).choose_spec.2.2.2 θ hθ ρ s hs
  intro hZero
  simp [directWindow, hZero] at hw

end CubeRoot31MarkRow

/-- The specific smooth direct window of each ordinary numerical row is
covered by the projected mark of the same row, with arbitrarily small extra
harmonic cost on the closed projection. -/
theorem eventually_cubeRoot31_selectedRow_covers {k : ℕ} (hk : k+1 < 29) {r : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows (k+1)) (hm : r.markBits ≠ 0) (p : CubeRootParameters .saving31Over200)
    {η ε : ℝ} (hη : 0 < η) (hε : 0 < ε) {V : Set (Fin (r.marks (k+1)).card → ℝ)} (hV : IsOpen V)
    (hInside : cubeRootMarkProjection (r.marks (k+1)) '' r.cell k p 0 ⊆ V) :
    ∃ w : (Fin (r.marks (k+1)).card → ℝ) → ℝ, ContDiff ℝ ∞ w ∧ (∀ a, w a ∈ Set.Icc 0 1) ∧
      (∀ a, w a ≠ 0 → a ∈ V ∧ (∑ i, a i) < 1 - p.lower) ∧
      (∫ a, w a * ∏ i, (a i)⁻¹) ≤ (∫ a in cubeRootMarkProjection (r.marks (k+1)) '' r.cell k p 0, ∏ i, (a i)⁻¹) + ε ∧
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
        (n : ℝ) ≤ 2 * x.X → Squarefree n → ∀ part : RoughLogPart,
        cubeRootWindowCoefficient x p part (r.directWindow k p hη) n ≤ cubeRootMarkedCoefficient x p p.compensationRoughExponent
          (cubeRootProjectedMarkWeight (fun a => part.multiplier (cubeRootPatternMultiplier (r.pattern (k+1)) : ℝ) * w a)) n :=
  eventually_cubeRoot31MarkRow_covers (k := ⟨k+1, hk⟩) hr hm p (r.cell_compact k p 0) (r.cell_subset k p 0)
    (r.directWindow k p hη) (fun m j θ => (r.directWindow_bounds k p hη m j θ).1)
    (fun m j θ => (r.directWindow_bounds k p hη m j θ).2) (by norm_num : (0:ℝ) < 1/2)
    (fun _ hθ ρ j _ hs h => r.directWindow_selects k p hη hθ ρ j hs h) hV hInside hε

end LeanGoldbach
