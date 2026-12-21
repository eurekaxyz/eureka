/-
Copyright 2025 The Formal Conjectures Authors.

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

/-! Eureka open problem `wiki-primesandperfectsquares`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/PrimesAndPerfectSquares.lean` at 5f895c05f41b, theorem `infinite_prime_sq_add_one`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Primes and perfect squares

*Reference:* [Wikipedia](https://en.wikipedia.org/wiki/Landau%27s_problems#Near-square_primes)
-/

section


namespace PrimesAndPerfectSquares

/-- The negation of `eureka_wiki_primesandperfectsquares`: settling the problem the other way. -/
theorem _root_.eureka_wiki_primesandperfectsquares_false :
    ¬ ({n : ℕ | Prime (n^2 + 1)}.Infinite) := by
  sorry
