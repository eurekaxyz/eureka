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

/-! Eureka open problem `oeis-214497`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/214497.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Twin primes of the form $(3^n - k) 2^n \pm 1$

For $n > 0$, $a(n)$ is the smallest nonnegative integer $k$ such that $(3^n - k) 2^n - 1$ and
$(3^n - k) 2^n + 1$ form a twin prime pair.

*References:*
- [A214497](https://oeis.org/A214497)
-/

section

namespace OeisA214497

/-- Smallest $k \ge 0$ such that $(3^n - k) 2^n - 1$ and $(3^n - k) 2^n + 1$
are both prime, or `none` if no such $k$ exists. -/
def a (n : ℕ) : Option ℕ :=
  (List.range (3 ^ n)).find? fun k =>
    Nat.Prime ((3 ^ n - k) * 2 ^ n - 1) && Nat.Prime ((3 ^ n - k) * 2 ^ n + 1)

/--
Conjecture: There is always one such $k$ for each $n > 0$ such that
$(3^n - k) 2^n - 1$ and $(3^n - k) 2^n + 1$ are a twin prime pair.
-/
theorem _root_.eureka_oeis_214497 (n : ℕ) (hn : 0 < n) :
    (a n).isSome := by
  sorry
