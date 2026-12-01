import Lean

set_option autoImplicit false

namespace MixedTrees

inductive Tree where
  | empty
  | node (left right : Tree)

inductive Kind where
  | zero
  | one
  | two
  deriving DecidableEq

def present : Tree → Bool
  | .empty => false
  | .node _ _ => true

def kind : Tree → Kind
  | .empty => .zero
  | .node left right =>
    if present right then .two else if kind left = .zero then .zero else .one

def size : Tree → Nat
  | .empty => 0
  | .node left right => size left + size right + 1

def rightEdges : Tree → Nat
  | .empty => 0
  | .node left right => rightEdges left + rightEdges right + (present right).toNat

def switch : Kind → Kind → Bool
  | .one, .two | .two, .one => true
  | _, _ => false

def transform : Tree → Tree
  | .empty => .empty
  | .node left right =>
    if switch (kind left) (kind right) then .node (transform right) (transform left)
    else .node (transform left) (transform right)

def allow (reverse : Bool) (left right : Kind) : Bool :=
  if reverse then !(left == .two && right != .zero)
  else !(left != .zero && right == .two)

def avoids (reverse : Bool) : Tree → Bool
  | .empty => true
  | .node left right =>
    avoids reverse left && avoids reverse right && allow reverse (kind left) (kind right)

theorem kindPresent (tree : Tree) (nonzero : kind tree ≠ .zero) :
    present tree = true := by
  cases tree with
  | empty => exact False.elim (nonzero rfl)
  | node => rfl

theorem switchSymmetric (left right : Kind) :
    switch left right = switch right left := by
  cases left <;> cases right <;> rfl

theorem switchPresent (left right : Tree) (swapped : switch (kind left) (kind right) = true) :
    present left = true ∧ present right = true := by
  have zeroLeft (r : Kind) : switch .zero r = false := by
    cases r <;> rfl
  constructor
  · apply kindPresent
    intro zero
    rw [zero, zeroLeft] at swapped
    contradiction
  · apply kindPresent
    intro zero
    rw [switchSymmetric, zero, zeroLeft] at swapped
    contradiction

theorem presentTransform (tree : Tree) : present (transform tree) = present tree := by
  cases tree with
  | empty => rfl
  | node left right =>
    unfold transform
    split <;> rfl

theorem kindTransform (tree : Tree) : kind (transform tree) = kind tree := by
  induction tree with
  | empty => rfl
  | node left right hl hr =>
    unfold transform
    split
    · rename_i swapped
      have h := switchPresent left right swapped
      simp [kind, presentTransform, h.1, h.2]
    · simp [kind, presentTransform, hl]

theorem sizeTransform (tree : Tree) : size (transform tree) = size tree := by
  induction tree with
  | empty => rfl
  | node left right hl hr =>
    unfold transform
    split <;> simp [size, hl, hr, Nat.add_comm]

theorem rightEdgesTransform (tree : Tree) : rightEdges (transform tree) = rightEdges tree := by
  induction tree with
  | empty => rfl
  | node left right hl hr =>
    unfold transform
    split
    · rename_i swapped
      have h := switchPresent left right swapped
      simp [rightEdges, presentTransform, hl, hr, h.1, h.2, Nat.add_comm]
    · simp [rightEdges, presentTransform, hl, hr]

theorem transformInvolution (tree : Tree) : transform (transform tree) = tree := by
  induction tree with
  | empty => rfl
  | node left right hl hr =>
    conv => lhs; arg 1; unfold transform
    split
    · rename_i swapped
      have swapped' : switch (kind right) (kind left) = true :=
        (switchSymmetric (kind right) (kind left)).trans swapped
      rw [transform, kindTransform, kindTransform, if_pos swapped', hl, hr]
    · rename_i fixed
      rw [transform, kindTransform, kindTransform, if_neg fixed, hl, hr]

theorem allowSwitch (reverse : Bool) (left right : Kind) :
    (if switch left right then allow (!reverse) right left
      else allow (!reverse) left right) = allow reverse left right := by
  cases reverse <;> cases left <;> cases right <;> rfl

theorem avoidsTransform (reverse : Bool) (tree : Tree) :
    avoids (!reverse) (transform tree) = avoids reverse tree := by
  induction tree with
  | empty => rfl
  | node left right hl hr =>
    unfold transform
    have localRule := allowSwitch reverse (kind left) (kind right)
    split
    · rename_i swapped
      rw [if_pos swapped] at localRule
      simp only [avoids, hl, hr, kindTransform, localRule]
      rw [Bool.and_comm (avoids reverse right) (avoids reverse left)]
    · rename_i fixed
      rw [if_neg fixed] at localRule
      simp only [avoids, hl, hr, kindTransform, localRule]

end MixedTrees

#print axioms MixedTrees.avoidsTransform
#print axioms MixedTrees.rightEdgesTransform
#print axioms MixedTrees.sizeTransform
#print axioms MixedTrees.transformInvolution
