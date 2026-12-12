import Target

private def rueppel (m : ℕ) : ℤ :=
  if ∃ k : Fin (m + 1), m + 1 = 2 ^ k.val then 1 else 0

private def complementHankel (n : ℕ) : ℤ :=
  (Matrix.of (fun i j : Fin (n + 1) => 1 - rueppel (i.val + j.val))).det

private theorem complementHankel_two : complementHankel 2 = -1 := by decide

private theorem complementHankel_three : complementHankel 3 = 0 := by decide

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hnonneg : (0 : ℤ) ≤ |complementHankel 3| - |complementHankel 2| := (h 2).1
  norm_num [complementHankel_two, complementHankel_three] at hnonneg
