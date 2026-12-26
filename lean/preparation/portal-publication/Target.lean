import Mathlib.Data.Nat.Prime.Nth
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Set.Finite.Basic

noncomputable def gibsonProduct (k : ℕ) : ℕ :=
  ∏ i ∈ Finset.range k, Nat.nth Nat.Prime i

def wishpool_target_prop : Prop :=
  Set.Infinite {q : ℕ | Nat.Prime q ∧
    ∃ k : ℕ, 1 ≤ k ∧ gibsonProduct k = q + Nat.nth Nat.Prime k}
