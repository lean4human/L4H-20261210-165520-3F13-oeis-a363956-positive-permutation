-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.Arith.OmegaGreedyPermutation

open D5.S3.Arith.OmegaGreedyPermutation

theorem wishpool_solution : wishpool_target_prop := by
  change
    (∀ n : ℕ, 0 < n → 0 < seq n) ∧
    (∀ i j : ℕ, 0 < i → 0 < j → seq i = seq j → i = j) ∧
    (∀ m : ℕ, 0 < m → ∃ n : ℕ, 0 < n ∧ seq n = m)
  exact ⟨fun n _ => sequence_positive n,
    fun _ _ hi hj he => sequence_injective hi hj he,
    a363956_surjective⟩
