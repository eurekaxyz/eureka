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

/-! Eureka open problem `oeis-383244`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/383244.lean` at 5f895c05f41b, theorem `infinitely_many_gap_product_primes`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Primes from consecutive-prime gap products

For consecutive primes $q<r$, consider $qr(r-q)+1$. OEIS A383244 lists the prime values,
ordered by the index of $q$. The predicate $A$ records membership in this list. The list begins
$7,31,71,647,4003,6883,3527,\ldots$ and is not increasing in value.

*References:*
- [OEIS A383244](https://oeis.org/A383244)
- [OEIS A383242](https://oeis.org/A383242)
-/

section

namespace OeisA383244

/-- Two primes are consecutive when no prime lies strictly between them. -/
def ConsecutivePrimes (q r : ℕ) : Prop :=
  q.Prime ∧ r.Prime ∧ q < r ∧ ∀ t ∈ Finset.Ioo q r, ¬ t.Prime

instance (q r : ℕ) : Decidable (ConsecutivePrimes q r) := by
  unfold ConsecutivePrimes
  infer_instance

/-- Membership in the prime values $qr(r-q)+1$ for consecutive primes $q<r$. -/
def A (p : ℕ) : Prop :=
  p.Prime ∧ ∃ q r, ConsecutivePrimes q r ∧ p = q * r * (r - q) + 1

/-- The negation of `eureka_oeis_383244`: settling the problem the other way. -/
theorem _root_.eureka_oeis_383244_false :
    ¬ ({p : ℕ | A p}.Infinite) := by
  sorry
