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

/-! Eureka open problem `oeis-216265`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/216265.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of primes between $n^3 - n$ and $n^3$

For $n \ge 1$, $a(n)$ is the number of primes $p$ satisfying $n^3 - n < p \le n^3$,
given by $\pi(n^3) - \pi(n^3 - n)$.

*References:*
- [A216265](https://oeis.org/A216265)
-/

section

namespace OeisA216265

/-- Number of primes between $n^3 - n$ and $n^3$. -/
def a (n : ℕ) : ℕ :=
  Nat.primeCounting (n ^ 3) - Nat.primeCounting (n ^ 3 - n)

/-- The negation of `eureka_oeis_216265`: settling the problem the other way. -/
theorem _root_.eureka_oeis_216265_false :
    ¬ (∀ (n : ℕ) (hn : 13 < n), 0 < a n) := by
  sorry
