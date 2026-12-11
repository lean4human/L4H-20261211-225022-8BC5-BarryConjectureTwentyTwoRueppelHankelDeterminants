import Mathlib

def wishpool_target_prop : Prop :=
  let r : ℕ → ℤ := fun m =>
    if ∃ k : Fin (m + 1), m + 1 = 2 ^ k.val then 1 else 0
  let hankel : (ℕ → ℤ) → ℕ → ℤ := fun a n =>
    (Matrix.of (fun i j : Fin (n + 1) => a (i.val + j.val))).det
  let H : ℕ → ℤ := hankel (fun m => 1 - r m)
  let h : ℕ → ℤ := hankel (fun m => r (m + 1) - r m)
  ∀ n : ℕ,
    let radicand : ℤ := |H (n + 1)| - |H n|
    0 ≤ radicand ∧ (↑(|h n|) : ℝ) = Real.sqrt (radicand : ℝ)
