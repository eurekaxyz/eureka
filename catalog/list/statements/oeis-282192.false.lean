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

/-! Eureka open problem `oeis-282192`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/282192.lean` at 5f895c05f41b, theorem `prime_squarefree_semiprime_sums`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Sums of a prime and a squarefree semiprime

The sequence counts representations of $n$ as a prime plus a product of two distinct primes.
The prime summand may also be one of the factors, as in $8=2+2\cdot3$.

*References:*
- [A282192](https://oeis.org/A282192)
- [A006881](https://oeis.org/A006881)
-/

section

namespace OeisA282192

/-- Count each representation once by its prime summand $p \le n$. -/
def a (n : ℕ) : ℕ :=
  ((Finset.range (n + 1)).filter fun p =>
    p.Prime ∧ (n - p).IsSemiprime ∧ Squarefree (n - p)).card

/-- The negation of `eureka_oeis_282192`: settling the problem the other way. -/
theorem _root_.eureka_oeis_282192_false :
    ¬ (∀ n : ℕ, 30 < n → 0 < a n) := by
  sorry
