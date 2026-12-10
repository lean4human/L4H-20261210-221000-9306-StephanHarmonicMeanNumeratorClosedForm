import Mathlib

def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℕ,
    a 1 = 2 →
    a 2 = 3 →
    (∀ n : ℕ, a (n + 3) =
      ((2 * (a (n + 2) : ℚ) * (a (n + 1) : ℚ)) /
        ((a (n + 1) : ℚ) + (a (n + 2) : ℚ))).num.toNat) →
    ∀ m : ℕ, 1 ≤ m →
      a (3 * m) = 12 * 8 ^ (m - 1) ∧
      a (3 * m + 1) = 3 * 8 ^ m ∧
      a (3 * m + 2) = 2 * 8 ^ m
