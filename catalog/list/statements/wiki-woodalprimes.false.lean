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

/-! Eureka open problem `wiki-woodalprimes`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/WoodalPrimes.lean` at 5f895c05f41b, theorem `infinitely_many_woodall_primes`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-! # Woodall Primes

References:
* [Wikipedia/Woodall Number](https://en.wikipedia.org/wiki/Woodall_number#Woodall_primes)
* [A2234](https://oeis.org/A2234)

-/

section

namespace WoodallPrimes

/-- The negation of `eureka_wiki_woodalprimes`: settling the problem the other way. -/
theorem _root_.eureka_wiki_woodalprimes_false :
    ¬ ({k : ℕ | 1 < k ∧ (k * 2 ^ k - 1).Prime}.Infinite) := by
  sorry
