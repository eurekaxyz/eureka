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

/-! Eureka open problem `oeis-261307`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/261307.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Prime values in recurrence $a(n+1) = |a(n) - \gcd(a(n), 7n+6)|$

The sequence is defined by $a(1) = 1$ and $a(n+1) = |a(n) - \gcd(a(n), 7n+6)|$ for $n \ge 1$.

*References:*
- [A261307](https://oeis.org/A261307)
-/

section

namespace OeisA261307

/--
The sequence $a(n)$ defined by $a(1) = 1$ and $a(n+1) = |a(n) - \gcd(a(n), 7n+6)|$.
For $n = 0$, $a(0)$ is set to $0$.
-/
def a : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n + 2 =>
    let prev := a (n + 1)
    Int.natAbs ((prev : ℤ) - (Nat.gcd prev (7 * (n + 1) + 6) : ℤ))

/--
It is conjectured that for all $n > 2$, $a(n) = 0$ implies that $7n+6 = a(n+1)$ is prime,
cf. A186259.
-/
theorem _root_.eureka_oeis_261307 (n : ℕ) (hn : 2 < n) (ha : a n = 0) :
    Nat.Prime (7 * n + 6) := by
  sorry
