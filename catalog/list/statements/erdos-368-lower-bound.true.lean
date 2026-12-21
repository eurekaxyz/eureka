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

/-! Eureka open problem `erdos-368-lower-bound`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/368.lean` at 5f895c05f41b, theorem `erdos_368.lower_bound`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 368

*References:*
- [erdosproblems.com/368](https://www.erdosproblems.com/368)
- [Er76d] Erdős, P., Problems and results on number theoretic properties of consecutive
  integers and related questions. Proceedings of the Fifth Manitoba Conference on Numerical
  Mathematics (1976), 25–44.
- [Po18] Pólya, Georg, Zur arithmetischen Untersuchung der Polynome.
  Math. Z. (1918), 143–148.
- [Sc67b] Schinzel, A., On two theorems of Gelfond and some of their applications.
  Acta Arith. (1967/68), 177–236.
-/

section

namespace Erdos368

open Filter

/-- The largest prime factor of $n(n+1)$. -/
def F (n : ℕ) : ℕ := (n * (n + 1)).maxPrimeFac

/--
How large is the largest prime factor of $n(n+1)$?
The truth is probably $F(n)\gg (\log n)^2$ for all $n$.
-/
theorem _root_.eureka_erdos_368_lower_bound :
    ∃ c : ℝ, 0 < c ∧ ∀ n : ℕ, 1 ≤ n → c * Real.log n ^ 2 ≤ (F n : ℝ) := by
  sorry
