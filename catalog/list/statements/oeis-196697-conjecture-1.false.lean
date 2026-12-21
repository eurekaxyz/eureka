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

/-! Eureka open problem `oeis-196697-conjecture-1`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/196697.lean` at 5f895c05f41b, theorem `conjecture_1`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of primes of the form $2^n \pm 2^k \pm 1$ with $0 \le k < n$

The sequence $a(n)$ counts the number of distinct primes of the form $2^n \pm 2^k \pm 1$ for
$0 \le k < n$.

*References:*
- [A196697](https://oeis.org/A196697)
-/

section

namespace OeisA196697

/--
Number of distinct primes of the form $2^n \pm 2^k \pm 1$ with $0 \le k < n$.
-/
def a (n : ℕ) : ℕ :=
  let candidates : Finset ℕ :=
    (Finset.range n).biUnion fun k =>
      {2 ^ n + 2 ^ k + 1, 2 ^ n + 2 ^ k - 1, 2 ^ n - 2 ^ k + 1, 2 ^ n - 2 ^ k - 1}
  (candidates.filter Nat.Prime).card

/-- The negation of `eureka_oeis_196697_conjecture_1`: settling the problem the other way. -/
theorem _root_.eureka_oeis_196697_conjecture_1_false :
    ¬ (∀ (n : ℕ) (hn : 1 ≤ n), 0 < a n) := by
  sorry
