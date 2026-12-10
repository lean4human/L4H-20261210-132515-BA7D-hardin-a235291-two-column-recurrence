import Mathlib

/-- Indexed arrays of height n + 1 with two columns and entries from 0 through 3. -/
abbrev HardinA235291Grid (n : ℕ) := Fin (n + 1) × Fin 2 → Fin 4

/-- Every contiguous two-by-two block has absolute diagonal sum difference 3. -/
def HardinA235291Legal {n : ℕ} (g : HardinA235291Grid n) : Prop :=
  ∀ (r : Fin n) (c : Fin 1),
    Int.natAbs (((g (r.castSucc, c.castSucc)).val : ℤ) +
      ((g (r.succ, c.succ)).val : ℤ) -
      (((g (r.castSucc, c.succ)).val : ℤ) + ((g (r.succ, c.castSucc)).val : ℤ))) = 3

/-- The number of indexed legal arrays. -/
noncomputable def hardinA235291Count (n : ℕ) : ℕ :=
  Nat.card {g : HardinA235291Grid n // HardinA235291Legal g}

/-- The first recurrence window uses the positive indices 1, 3, and 5. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 5 ≤ n →
    (hardinA235291Count n : ℤ) =
      14 * (hardinA235291Count (n - 2) : ℤ) -
        48 * (hardinA235291Count (n - 4) : ℤ)
