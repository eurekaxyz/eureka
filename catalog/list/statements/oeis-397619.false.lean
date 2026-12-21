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

/-! Eureka open problem `oeis-397619`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/397619.lean` at 5f895c05f41b, theorem `prime_adjacent_products_add_one`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Permutations with every adjacent product one less than a prime

The sequence counts permutations $p$ of $1,\ldots,n$ for which $p_i p_{i+1}+1$ is prime
whenever $1 \le i < n$. Distinct reversals count separately. The empty permutation contributes
one at $n = 0$.

*References:*
- [A397619](https://oeis.org/A397619)
-/

section

namespace OeisA397619

/-- The number of permutations satisfying the prime condition on consecutive entries. -/
def a (n : ℕ) : ℕ :=
  (List.range' 1 n).permutations'.countP fun p =>
    decide (p.IsChain fun x y => (x * y + 1).Prime)

/-- The negation of `eureka_oeis_397619`: settling the problem the other way. -/
theorem _root_.eureka_oeis_397619_false :
    ¬ (∀ (n : ℕ), 0 < a n) := by
  sorry
