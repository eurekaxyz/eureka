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

/-! Eureka open problem `oeis-401848`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/401848.lean` at 5f895c05f41b, theorem `orbit_reaches_two`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Iterating a map based on distinct prime factors

Let $\omega(x)$ be the number of distinct prime divisors of $x$. The sequence
[A401848](https://oeis.org/A401848) starts at $30$ and iterates
$f(x) = x^{\omega(x)-1}+1$. A positive power of a prime maps to $2$, which is fixed.

*References:*
- [A401848](https://oeis.org/A401848)
- [A001221](https://oeis.org/A001221)
- [A246655](https://oeis.org/A246655)
-/

section

namespace OeisA401848

/-- One step of the iteration. For $x \ge 2$ the exponent is nonnegative. -/
def step (x : ℕ) : ℕ := x ^ (x.primeFactors.card - 1) + 1

/-- The orbit of $30$ starts at index one. We set $a(0) = 0$ outside the OEIS range. -/
def a : ℕ → ℕ
  | 0 => 0
  | n + 1 => step^[n] 30

/-- The negation of `eureka_oeis_401848`: settling the problem the other way. -/
theorem _root_.eureka_oeis_401848_false :
    ¬ (∀ (k : ℕ) (hk : 2 ≤ k), ∃ m : ℕ, step^[m] k = 2) := by
  sorry
