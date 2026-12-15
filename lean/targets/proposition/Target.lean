import Mathlib

def erdos18Represents (n k t : ℕ) : Prop :=
  ∃ D : Finset ℕ, D ⊆ n.divisors ∧ D.card ≤ k ∧ D.sum id = t

def erdos18Covers (n k : ℕ) : Prop :=
  ∀ t : ℕ, 0 < t → t < n → erdos18Represents n k t

noncomputable def erdos18H (n : ℕ) : ℕ :=
  sInf {k : ℕ | erdos18Covers n k}

def erdos18Practical (n : ℕ) : Prop :=
  0 < n ∧ ∃ k : ℕ, erdos18Covers n k

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 1 ≤ c ∧
    ∀ N : ℕ, ∃ m : ℕ, N < m ∧ erdos18Practical m ∧
      (erdos18H m : ℝ) < (Real.log (Real.log (m : ℝ))) ^ c
