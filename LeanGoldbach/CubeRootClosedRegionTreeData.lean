/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootClosedRegionCertificate

/-! A compact representation of the larger closed-region certificates. -/

namespace LeanGoldbach.ClosedRegionDecisionTree

/-- A certificate encoded by placing each split after its two subtrees. -/
inductive Entry
  | impossible (terms : List (ℕ × ℕ))
  | leaf (bits : ℕ)
  | split (key : ℕ)
/-- Process one postorder entry by pushing a leaf or combining the two child trees on the stack. -/
private def pushEntry : List ClosedRegionDecisionTree → Entry → List ClosedRegionDecisionTree
  | stack, .impossible terms => .impossible terms :: stack
  | stack, .leaf bits => .leaf bits :: stack
  | right :: left :: stack, .split key => .split key left right :: stack
  | _, .split _ => []
/-- Decode a chunked postorder traversal. Stack underflow clears the stack, and a final stack other than one tree gives an impossible leaf with an empty witness. -/
def ofPostorder (chunks : List (List Entry)) : ClosedRegionDecisionTree :=
  match chunks.foldl (fun stack chunk => chunk.foldl pushEntry stack) [] with
  | [tree] => tree
  | _ => .impossible []

end LeanGoldbach.ClosedRegionDecisionTree
