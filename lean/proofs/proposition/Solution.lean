-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Recurrence.Invariants.StephanHarmonicMeanNumeratorClosedForm

open D5.S1.Recurrence.Invariants.StephanHarmonicMeanNumeratorClosedForm

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro seq hfirst hsecond hrec
  have same : ∀ n : ℕ, seq (n + 1) = a (n + 1) ∧ seq (n + 2) = a (n + 2) := by
    intro n
    induction n with
    | zero =>
        constructor
        · simpa [a] using hfirst
        · simpa [a] using hsecond
    | succ n ih =>
        rcases ih with ⟨h1, h2⟩
        have h3 : seq (n + 3) = a (n + 3) := by
          rw [hrec n, a, h1, h2]
        exact ⟨h2, h3⟩
  have samePositive (n : ℕ) (hn : 1 ≤ n) : seq n = a n := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    simpa only [Nat.add_comm 1 k] using (same k).1
  intro m hm
  rw [samePositive (3 * m) (by omega),
    samePositive (3 * m + 1) (by omega),
    samePositive (3 * m + 2) (by omega)]
  exact stephan_a107928 m hm
