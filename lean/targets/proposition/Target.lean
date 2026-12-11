import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (N : ℕ) (positiveN : 0 < N) (m : ℕ), 0 < m →
    ∀ (ν γ : ℂ), ν ≠ 0 → γ ≠ 2 → γ ≠ -2 →
    ∀ (p q : Fin N → ℝ), Function.Injective q →
      let anchor : Fin N := ⟨0, positiveN⟩
      let sign (x : ℝ) : ℂ := if 0 < x then 1 else if x < 0 then -1 else 0
      let hamiltonian (r : ℕ) (mom pos : Fin N → ℝ) : ℂ :=
        let d (a b : Fin N) : ℂ := ν * ((pos a : ℂ) - (pos b : ℂ)) / 2
        let R : Matrix (Fin N) (Fin N) ℂ := fun a b =>
          (mom b : ℂ) * (Complex.cosh (d a b) + (γ / 2) * Complex.sinh (d a b))
        let B : Matrix (Fin N) (Fin N) ℂ := fun a b =>
          (mom b : ℂ) * (sign (pos a - pos b) + 1) * Complex.sinh (d a b)
        Matrix.trace (R * B ^ (r - 1))
      let dp (r : ℕ) (a : Fin N) : ℂ :=
        deriv (fun t : ℝ => hamiltonian r (Function.update p a t) q) (p a)
      let dq (r : ℕ) (a : Fin N) : ℂ :=
        deriv (fun t : ℝ => hamiltonian r p (Function.update q a t)) (q a)
      let s (a b : Fin N) : ℂ := sign (q a - q b)
      let e (a b : Fin N) : ℂ := ν * (↑(abs (q a - q b)) : ℂ)
      let Q (a b : Fin N) : ℂ :=
        (γ - 2) * Complex.exp (e a b) - (γ + 2) * Complex.exp (-e a b) + 4
      let S (a b : Fin N) : ℂ :=
        (γ - 2) * Complex.exp (e a b) + (γ + 2) * Complex.exp (-e a b)
      let pp (a k : Fin N) : ℂ :=
        (ν / 4) * s a k * (p a : ℂ) * (p k : ℂ) * (Q a k - 4)
      let qp (a b k : Fin N) : ℂ :=
        -((p k : ℂ) / 4) * (S a k - S b k)
      let qq (a b i j : Fin N) : ℂ :=
        -(1 / (4 * ν)) * (s a i * Q a i - s b i * Q b i - s a j * Q a j + s b j * Q b j)
      (∀ k : Fin N, dq (m + 1) k =
        Finset.univ.sum (fun a : Fin N => dp m a * pp a k + dq m a * qp a anchor k)) ∧
      (∀ i j : Fin N, dp (m + 1) j - dp (m + 1) i =
        Finset.univ.sum (fun a : Fin N => dp m a * (-qp i j a) + dq m a * qq a anchor i j))
