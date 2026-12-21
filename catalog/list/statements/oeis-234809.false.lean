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

/-! Eureka open problem `oeis-234809`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/234809.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of integers $0 < k < n$ such that $p = k + \phi(n - k)$ and $2(n - p) + 1$ are both prime

Let $\phi$ denote Euler's totient function. The sequence $a(n)$ counts the integers $0 < k < n$
such that $p = k + \phi(n - k)$ and $2(n - p) + 1$ are both prime.

*References:*
- [A234809](https://oeis.org/A234809)
-/

section

namespace OeisA234809

/--
Number of integers $0 < k < n$ such that $p = k + \phi(n - k)$
and $2(n - p) + 1$ are both prime, where $\phi$ is Euler's totient function.
-/
def a (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.Ico 1 n,
    let p := k + (n - k).totient
    if p.Prime ∧ Nat.Prime (2 * (n - p) + 1) then 1 else 0

/-- The negation of `eureka_oeis_234809`: settling the problem the other way. -/
theorem _root_.eureka_oeis_234809_false :
    ¬ (∀ (n : ℕ) (hn : 2 < n), 0 < a n) := by
  sorry
