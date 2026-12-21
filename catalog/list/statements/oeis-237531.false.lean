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

/-! Eureka open problem `oeis-237531`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/237531.lean` at 5f895c05f41b, theorem `totient_between_twin_primes`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Totients between twin primes

For $n \ge 1$, count the integers $0 < k < n/2$ for which the totient of $k(n-k)$
lies halfway between two primes. The equal split is excluded.

*References:*
- [A237531](https://oeis.org/A237531)
- [A000010](https://oeis.org/A000010)
-/

section

namespace OeisA237531

/-- Count the smaller parts $k$ through $\lfloor(n-1)/2\rfloor$ with $\varphi(k(n-k))\pm1$
both prime. The empty interval gives $a(0)=0$. -/
def a (n : ℕ) : ℕ :=
  ((Finset.Icc 1 ((n - 1) / 2)).filter fun k =>
    let t := (k * (n - k)).totient
    (t - 1).Prime ∧ (t + 1).Prime).card

/-- The negation of `eureka_oeis_237531`: settling the problem the other way. -/
theorem _root_.eureka_oeis_237531_false :
    ¬ (∀ n : ℕ, 5 < n → 0 < a n) := by
  sorry
