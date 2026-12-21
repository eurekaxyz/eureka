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

/-! Eureka open problem `oeis-401368`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/401368.lean` at 5f895c05f41b, theorem `twin_cousin_sum`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Sums of a twin prime and a cousin prime

The sequence counts ordered pairs $(p,q)$ of primes with $p+q=2n$ such that $p$ has a
prime at distance $2$ and $q$ has a prime at distance $4$. Either neighbor may be on
either side. For instance, $6=3+3$ uses $5$ and $7$ as the two neighbors.

*References:*
- [A401368](https://oeis.org/A401368)
- [A001097](https://oeis.org/A001097)
- [A023200](https://oeis.org/A023200)
- [A046132](https://oeis.org/A046132)
-/

section

namespace OeisA401368

/-- The prime $p$ has a prime at distance $d$. When $p < d$, the lower candidate
truncates to $0$, which is nonprime. -/
def HasPrimeNeighbor (p d : ℕ) : Prop :=
  p.Prime ∧ ((p - d).Prime ∨ (p + d).Prime)

instance (p d : ℕ) : Decidable (HasPrimeNeighbor p d) :=
  inferInstanceAs (Decidable (p.Prime ∧ ((p - d).Prime ∨ (p + d).Prime)))

/-- The possible twin prime summands $p$ for which $2n-p$ is a cousin prime. -/
def twinSummands (n : ℕ) : Finset ℕ :=
  (Finset.range (2 * n)).filter fun p =>
    HasPrimeNeighbor p 2 ∧ HasPrimeNeighbor (2 * n - p) 4

/-- The number of representations of $2n$, counted by their first summand. -/
def a (n : ℕ) : ℕ := (twinSummands n).card

/--
"Conjecture: a(n) > 0 for all n > 2, i.e., every even number greater than 4 is the sum
of a twin prime and a cousin prime."
-/
theorem _root_.eureka_oeis_401368 (n : ℕ) (hn : 2 < n) :
    0 < a n := by
  sorry
