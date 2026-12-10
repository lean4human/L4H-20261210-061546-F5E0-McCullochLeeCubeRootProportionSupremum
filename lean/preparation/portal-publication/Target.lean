import Mathlib

/-- The least upper bound of the cube-root proportions in finite nonsolvable groups. -/
def wishpool_target_prop : Prop :=
  IsLUB
    {r : ℝ | ∃ (G : Type) (groupG : Group G),
      letI := groupG
      Finite G ∧ ¬ Group.IsSolvable G ∧
        r = (Nat.card {g : G // g ^ (3 : ℕ) = 1} : ℝ) / (Nat.card G : ℝ)}
    (7 / 20 : ℝ)
