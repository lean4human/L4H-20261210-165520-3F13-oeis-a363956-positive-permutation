-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.Arith.OmegaGreedyPermutation

open D5.S3.Arith.OmegaGreedyPermutation

private theorem state_eq (n : ℕ) : a363956State n = state n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [a363956State, state, ih]
    rfl

private theorem seq_eq (n : ℕ) : a363956Seq n = seq n := by
  unfold a363956Seq seq a363956Tail b
  rw [state_eq]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  simp only [seq_eq]
  exact ⟨fun n _ => sequence_positive n,
    fun _ _ hi hj he => sequence_injective hi hj he,
    a363956_surjective⟩
