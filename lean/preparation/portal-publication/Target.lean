import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.Data.Nat.Totient

open scoped BigOperators

/-- A non-deficient natural number whose positive proper divisors are deficient. -/
def q34PrimitiveNonDeficient (n : ℕ) : Prop :=
  2 * n ≤ ArithmeticFunction.sigma 1 n ∧
    ∀ d ∈ n.divisors, d < n → ArithmeticFunction.sigma 1 d < 2 * d

/-- McCormack and Zelinsky, equation (12). -/
noncomputable def q34WeightA (S : Finset ℕ) (n : ℕ) : ℝ :=
  ∑ d ∈ S, (d : ℝ) / (2 * n) * Real.log (Nat.totient d)

/-- McCormack and Zelinsky, equation (14). -/
noncomputable def q34WeightC (S : Finset ℕ) (n : ℕ) : ℝ :=
  Real.log (∑ d ∈ S, (Nat.totient (n / d) : ℝ) / (2 * d))

/-- McCormack and Zelinsky, arXiv:2312.11661v4, Question 34. -/
def wishpool_target_prop : Prop :=
  ∃ n : ℕ, Odd n ∧ q34PrimitiveNonDeficient n ∧
    ∃ S : Finset ℕ, S ⊆ n.divisors ∧ 1 ∈ S ∧
      (∑ d ∈ S, d) = 2 * n ∧ q34WeightC S n < q34WeightA S n
