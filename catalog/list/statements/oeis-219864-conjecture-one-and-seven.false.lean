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

/-! Eureka open problem `oeis-219864-conjecture-one-and-seven`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/219864.lean` at 5f895c05f41b, theorem `conjecture.variants.one_and_seven`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Writing $n = p + q$ with $p$ and $2pq + 1$ prime

$a(n)$ is the number of ways to write $n = p + q$ with $p$ and $2pq + 1$ both prime.
Here $q$ need not be prime.

*References:*
- [A219864](https://oeis.org/A219864)
- Zhi-Wei Sun, *Conjectures involving primes and quadratic forms*,
  [arXiv:1211.1588](https://arxiv.org/abs/1211.1588)
-/

section

namespace OeisA219864

open Filter

/-- The number of ways to write $n = p + q$ with $p$ and $2pq + 1$ both prime.
Here $p$ ranges over the primes $p \le n$, and $q = n - p$. -/
def a (n : ℕ) : ℕ :=
  ((Finset.range (n + 1)).filter fun p => p.Prime ∧ (2 * p * (n - p) + 1).Prime).card

/-- The negation of `eureka_oeis_219864_conjecture_one_and_seven`: settling the problem the other way. -/
theorem _root_.eureka_oeis_219864_conjecture_one_and_seven_false :
    ¬ (∀ (n : ℕ) (hn : 4190 < n), ∃ p q : ℕ, p.Prime ∧ p + q = n ∧ (2 * p * q + 1).Prime ∧ (2 * p * q + 7).Prime) := by
  sorry
