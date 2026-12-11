import Mathlib

def wishpool_target_prop : Prop :=
  let pisanoPeriod (m : ℕ) : ℕ :=
    sInf {k : ℕ | 0 < k ∧ ∀ n : ℕ, Nat.fib (n + k) % m = Nat.fib n % m}
  ∃ p : ℕ, Nat.Prime p ∧ pisanoPeriod p = pisanoPeriod (p ^ 2)
