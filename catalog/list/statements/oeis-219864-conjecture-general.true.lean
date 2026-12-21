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

/-! Eureka open problem `oeis-219864-conjecture-general`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/219864.lean` at 5f895c05f41b, theorem `conjecture.variants.general`: the other theorems of the file and the project's own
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

/--
For each odd integer $m$ with $m \not\equiv 5 \pmod 6$, every sufficiently large integer $n$ can be
written as $p + q$ with $q > 0$ such that $p$ and $2pq + m$ are both prime.
- Zhi-Wei Sun
-/
theorem _root_.eureka_oeis_219864_conjecture_general (m : ℤ) (hm : Odd m) (hm6 : m % 6 ≠ 5) :
    ∀ᶠ n in atTop, ∃ p q : ℕ, p.Prime ∧ 0 < q ∧ p + q = n ∧ Prime (2 * p * q + m : ℤ) := by
  sorry
