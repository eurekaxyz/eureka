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

/-! Eureka open problem `oeis-248123`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/248123.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Least $m > 0$ coprime to $n$ such that $mn \mid C(m+n)$

The sequence $a(n)$ is the least positive integer $m$ such that $\gcd(m, n) = 1$ and
$m \cdot n \mid C(m+n)$, where $C(k) = \frac{1}{k+1} \binom{2k}{k}$ is the $k$-th Catalan number.

*References:*
- [A248123](https://oeis.org/A248123)
-/

section

namespace OeisA248123

open Nat Set

/-- Least integer $m > 0$ such that $\gcd(m, n) = 1$ and $m \cdot n \mid C(m+n)$, where $C(k)$ is
the $k$-th Catalan number. Returns $0$ if no such $m$ exists. -/
noncomputable def a (n : ℕ) : ℕ :=
  sInf { m : ℕ | 0 < m ∧ Nat.gcd m n = 1 ∧ (m * n) ∣ catalan (m + n) }

/-- Conjecture: $a(n)$ exists for all $n > 0$.
Since $a(n)$ is defined as the infimum of a set of positive integers, existence is equivalent
to $0 < a(n)$. -/
theorem _root_.eureka_oeis_248123 (n : ℕ) (hn : 0 < n) :
    0 < a n := by
  sorry
