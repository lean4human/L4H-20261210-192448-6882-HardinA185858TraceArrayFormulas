import Mathlib

def hardinA185858_blockTrace (n : ℕ) (B : Matrix (Fin (n + 2)) (Fin 3) (Fin 2))
    (i : Fin n) : ℕ :=
  Matrix.trace
    (Matrix.submatrix (fun r c => (B r c).val)
      (fun r : Fin 3 => (⟨i.val + r.val, by omega⟩ : Fin (n + 2))) id)

def hardinA185858_Valid (n : ℕ) (B : Matrix (Fin (n + 2)) (Fin 3) (Fin 2)) : Prop :=
  ∀ (i j : Fin n), j.val = i.val + 1 → hardinA185858_blockTrace n B i ≠ hardinA185858_blockTrace n B j

noncomputable def hardinA185858_count (n : ℕ) : ℕ :=
  Nat.card {B : Matrix (Fin (n + 2)) (Fin 3) (Fin 2) // hardinA185858_Valid n B}

noncomputable def hardinA185858_a (n : ℕ) : ℚ := (hardinA185858_count n : ℚ) / 128

noncomputable def hardinA185858_generatingSeries : PowerSeries ℚ :=
  PowerSeries.mk (fun n => if n = 0 then 0 else hardinA185858_a n)

def wishpool_target_prop : Prop :=
  hardinA185858_generatingSeries =
    (2 * PowerSeries.X * (2 + 3 * PowerSeries.X)) *
      (1 - 4 * PowerSeries.X - 9 * PowerSeries.X ^ 2)⁻¹ ∧
  ∀ (n : ℕ), 1 ≤ n →
    (hardinA185858_a n : ℝ) =
      (((2 - Real.sqrt 13) ^ n * (-4 + Real.sqrt 13) +
        (2 + Real.sqrt 13) ^ n * (4 + Real.sqrt 13)) / (3 * Real.sqrt 13))
