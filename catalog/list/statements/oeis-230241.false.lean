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

/-! Eureka open problem `oeis-230241`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/230241.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Partitions $n = p + q$ with $p$, $3p - 10$, and $(p - 1)q - 1$ prime

Number of ways to write $n = p + q$ with $p$, $3p - 10$ and $(p-1)q - 1$ all prime, where $q$ is a
positive integer.

*References:*
- [A230241](https://oeis.org/A230241)
-/

section

namespace OeisA230241

/-- Number of ways to write $n = p + q$ with $p$, $3p - 10$ and $(p-1)q - 1$ all prime, where $q$
is a positive integer. -/
def a (n : ℕ) : ℕ :=
  ∑ p ∈ Finset.Ico 1 n,
    if p.Prime ∧ (3 * p - 10).Prime ∧ ((p - 1) * (n - p) - 1).Prime then 1 else 0

/-- The negation of `eureka_oeis_230241`: settling the problem the other way. -/
theorem _root_.eureka_oeis_230241_false :
    ¬ (∀ (n : ℕ) (hn : n > 5), a n > 0) := by
  sorry
