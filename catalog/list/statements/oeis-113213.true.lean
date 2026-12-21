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

/-! Eureka open problem `oeis-113213`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/113213.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Smallest number $m$ such that $2^n - m$ and $2^n + m$ are primes


*References:*
- [A113213](https://oeis.org/A113213)
-/

section

namespace OeisA113213

open Nat

/--
a n is the smallest number m such that $2^n - m$ and $2^n + m$ are primes.
Computed by checking elements from $0$ to $2^n$, as any larger $m$ would make
$2^n - m = 0$ which is not prime.
-/
def a (n : ℕ) : ℕ :=
  let s := (List.range (2^n + 1)).filter (fun m => (2^n - m).Prime ∧ (2^n + m).Prime)
  s.headD 0

/--
Conjecture: $a(n) = O(n^3)$.

The source defines $a(n)$ as the least $m$ with $2^n - m$ and $2^n + m$ prime, so it
implicitly asserts that such an $m$ exists. Since `a n = 0` when no such $m$ exists, the
existence of a prime pair is stated explicitly for all sufficiently large $n$.
-/
theorem _root_.eureka_oeis_113213 :
    (∀ᶠ n : ℕ in Filter.atTop, ∃ m, (2 ^ n - m).Prime ∧ (2 ^ n + m).Prime) ∧
    (fun n : ℕ => (a n : ℝ)) =O[Filter.atTop] (fun n : ℕ => (n ^ 3 : ℝ)) := by
  sorry
