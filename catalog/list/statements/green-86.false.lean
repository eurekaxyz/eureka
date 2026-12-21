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

/-! Eureka open problem `green-86`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/GreensOpenProblems/86.lean` at 5f895c05f41b, theorem `green_86`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ben Green's Open Problem 86

*References:*
- [Gr24] [Green, Ben. "100 open problems." (2024).](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.86)
- [KRS00] Konyagin, S. V., Ruzsa, I. Z. and Schlag, W., *On uniformly distributed dilates of
  finite integer sequences*. J. Number Theory 82 (2000), 165--187.
  [doi:10.1006/jnth.1999.2420](https://doi.org/10.1006/jnth.1999.2420)
- [Mo94] Montgomery, H. L., *Ten lectures on the interface between analytic number theory and
  harmonic analysis*. CBMS Regional Conference Series in Mathematics 84, American Mathematical
  Society (1994).
-/

section

open scoped Finset

namespace Green86

/--
`numInInterval A θ t` is the number of $a \in A$ such that $\theta a \pmod 1$ lies in the
interval $[t, t + 1/n)$ of $\mathbb{R}/\mathbb{Z}$, where $n = |A|$.
-/
noncomputable def numInInterval (A : Finset ℤ) (θ t : ℝ) : ℕ :=
  #{a ∈ A | Int.fract (θ * ((a : ℤ) : ℝ) - t) < 1 / (#A : ℝ)}

/-- The negation of `eureka_green_86`: settling the problem the other way. -/
theorem _root_.eureka_green_86_false :
    ¬ (∀ c : ℝ, 0 < c → ∃ n₀ : ℕ, ∀ A : Finset ℤ, n₀ ≤ #A →
      ∃ θ : ℝ, ∀ t : ℝ, (numInInterval A θ t : ℝ) ≤ (#A : ℝ) ^ c) := by
  sorry
