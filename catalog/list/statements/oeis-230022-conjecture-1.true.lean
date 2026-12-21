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

/-! Eureka open problem `oeis-230022-conjecture-1`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/230022.lean` at 5f895c05f41b, theorem `conjecture_1`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Distinct prime counts in intervals of equal length

For $0 \le k < n$, count the primes in $(kn,(k+1)n]$. The term $a(n)$ is the number of
distinct counts. For instance, the counts $2,1,1$ for $n = 3$ give $a(3) = 2$.

*References:*
- [A230022](https://oeis.org/A230022)
- [A000720](https://oeis.org/A000720)
- Z.-W. Sun, [Problems on combinatorial properties of primes](https://arxiv.org/abs/1402.6641),
  Conjecture 2.10 for part (i).
-/

section

namespace OeisA230022

/-- The set of values of $\pi((k+1)n)-\pi(kn)$ for $0 \le k < n$. -/
def primeCounts (n : ℕ) : Finset ℕ :=
  (Finset.range n).image fun k =>
    Nat.primeCounting ((k + 1) * n) - Nat.primeCounting (k * n)

/-- The number of distinct counts, including zero if any interval contains no prime. -/
def a (n : ℕ) : ℕ := (primeCounts n).card

/--
"Conjecture: (i) a(n) is at least sqrt(n-1) for each n > 0, and equality holds only when
n is 2 or 26."

We square both sides of $a(n) \ge \sqrt{n-1}$, which are nonnegative.
-/
theorem _root_.eureka_oeis_230022_conjecture_1 (n : ℕ) (hn : 0 < n) :
    n - 1 ≤ a n ^ 2 ∧ (a n ^ 2 = n - 1 → n = 2 ∨ n = 26) := by
  sorry
