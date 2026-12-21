/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/

import Mathlib

set_option autoImplicit false

/-! Eureka open problem `erdos-878`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/878.lean` at 5f895c05f41b, theorem `erdos_878.parts.vi`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 878

*References:*
- [erdosproblems.com/878](https://www.erdosproblems.com/878)
- [Er84e] Erdős, P., _On two unconventional number theoretic functions and on some
  related problems_. (1984), 113--121.
- [Ki26] Kitamura, K., _Erdős Problem #878 in Lean_,
  [GitHub repository](https://github.com/KitaKen1/erdos-878-lean/tree/d4a8eecf0606b3eee7342c2040a31c8c30eb5d76) (2026).
-/

section

open Filter Asymptotics
open scoped Topology Real

namespace Erdos878

/-- The function $f(n)=\sum_{p\mid n}p^{\lfloor\log_p n\rfloor}$. -/
noncomputable def f (n : ℕ) : ℕ :=
  ∑ p ∈ n.primeFactors, p ^ Nat.log p n

open scoped Classical in
/-- The function $F(n)$ from Erdős Problem 878, with nontrivial terms $a_i \ge 2$. -/
noncomputable def F (n : ℕ) : ℕ :=
  ((Finset.Icc 2 n).powerset.filter fun A ↦
    A ⊆ Finset.Icc 2 n ∧
      (A : Set ℕ).Pairwise (fun a b ↦ Nat.Coprime a b) ∧
      ∀ a ∈ A, ∀ p, p.Prime → p ∣ a → p ∣ n).sup fun A ↦ ∑ a ∈ A, a

/-- The maximum of an arithmetic function on $\{0,\ldots,x\}$. -/
noncomputable def maxUpTo (g : ℕ → ℕ) (x : ℕ) : ℕ :=
  (Finset.range (x + 1)).sup g

/-- The function $H(x)=\sum_{1\le n<x}f(n)/n$. -/
noncomputable def H (x : ℕ) : ℝ :=
  ∑ n ∈ Finset.Ico 1 x, (f n : ℝ) / n

/-- The threshold for the largest prime in the cofactor decomposition. -/
noncomputable def cofactorThreshold (x : ℕ) : ℝ :=
  Real.exp (Real.log (x : ℝ) ^ (2 / 3 : ℝ))

/-- The maximum number of distinct prime factors allowed in the cofactor. -/
noncomputable def omegaCutoff (x : ℕ) : ℕ :=
  ⌊Real.log (x : ℝ) ^ (1 / 20 : ℝ)⌋₊

/-- The fixed prime factors of the cofactor and the one variable base. -/
abbrev CofactorIndex (m : ℕ) := Option {p : ℕ // p ∈ m.primeFactors}

/-- The real bases used to test candidate summands. -/
noncomputable def cofactorBase (m : ℕ) (u : ℝ) : CofactorIndex m → ℝ
  | none => u
  | some p => p.val

/-- The exponents needed by every summand no greater than `x`. -/
abbrev CofactorExponents (x m : ℕ) := CofactorIndex m → Fin (Nat.log 2 x + 1)

/-- A candidate product of the fixed bases and the variable base. -/
noncomputable def cofactorValue (x m : ℕ) (u : ℝ) (a : CofactorExponents x m) : ℝ :=
  ∏ i, cofactorBase m u i ^ (a i).val

/-- The largest permitted exponent for base `b` at the real endpoint `N`. -/
noncomputable def realPrimeExponent (x : ℕ) (b N : ℝ) : ℕ :=
  ((Finset.range (Nat.log 2 x + 1)).filter fun k ↦ b ^ k ≤ N).sup id

/-- A real value `u` passes the cofactor comparison when no mixed product improves its support. -/
noncomputable def cofactorGood (x m : ℕ) (u : ℝ) : Prop :=
  ∀ a : CofactorExponents x m, 2 ≤ cofactorValue x m u a →
    cofactorValue x m u a ≤ (m : ℝ) * u →
    cofactorValue x m u a ≤
      ∑ i, if (a i).val = 0 then 0 else
        cofactorBase m u i ^ realPrimeExponent x (cofactorBase m u i) ((m : ℝ) * u)

/-- The least allowed real value of the variable prime. -/
noncomputable def cofactorLower (m : ℕ) (Y : ℝ) : ℝ :=
  max Y ((m.primeFactors.sup id : ℕ) : ℝ)

/-- Cofactors which meet the size and prime-factor cutoffs. -/
noncomputable def cofactorIndices (x K : ℕ) (Y : ℝ) : Finset ℕ :=
  (Finset.Ico 1 x).filter fun m ↦ m.primeFactors.card ≤ K ∧ Y < (x : ℝ) / m

open MeasureTheory in
/-- The logarithmic integral over the part of the interval passing the cofactor test. -/
noncomputable def cofactorIntegral (x m : ℕ) (l r : ℝ) : ℝ :=
  ∫ u in {u | u ∈ Set.Ioo l r ∧ cofactorGood x m u}, (Real.log u)⁻¹

/-- The finite sum of logarithmic integrals in the answer to part (iv). -/
noncomputable def cofactorAnswer (x : ℕ) : ℝ :=
  ∑ m ∈ cofactorIndices x (omegaCutoff x) (cofactorThreshold x),
    cofactorIntegral x m (cofactorLower m (cofactorThreshold x)) ((x : ℝ) / m)

/-- The explicit sum of logarithmic integrals for the equality count. -/
noncomputable def erdos_878.parts.iv.answer : ℕ → ℝ := cofactorAnswer

/-- The truncated prime sum in the asymptotic formula for part (v). -/
noncomputable def erdos_878.parts.v.answer (x : ℕ) : ℝ :=
  (x : ℝ) * ∑ p ∈ (Finset.range (⌊(Real.log (x : ℝ)) ^ 2⌋₊ + 1)).filter Nat.Prime,
    letI r := Real.log x - (Nat.log p x : ℝ) * Real.log p
    Real.exp (-r) / p * (r + Real.log p / ((p : ℝ) - 1))

/-- The negation of `eureka_erdos_878`: settling the problem the other way. -/
theorem _root_.eureka_erdos_878_false :
    ¬ (H =O[atTop] fun x : ℕ ↦
        (x : ℝ) * Real.log (Real.log (Real.log (Real.log (x : ℝ))))) := by
  sorry
