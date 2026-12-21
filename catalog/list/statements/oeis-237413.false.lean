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

/-! Eureka open problem `oeis-237413`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/237413.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ways to write $n = k + m$ with $p_k^2 - 2$, $p_m^2 - 2$, and $p_{p_m}^2 - 2$ all prime

Let $p_j$ denote the $j$-th prime number. The sequence $a(n)$ counts the number of ways to write
$n = k + m$ with $k > 0$ and $m > 0$ such that $p_k^2 - 2$, $p_m^2 - 2$, and $p_{p_m}^2 - 2$ are all
prime.

*References:*
- [A237413](https://oeis.org/A237413)
-/

section

namespace OeisA237413

/-- $a(n)$ is the number of ways to write $n = k + m$ with $k > 0$ and $m > 0$ such that
$p_k^2 - 2$, $p_m^2 - 2$, and $p_{p_m}^2 - 2$ are all prime. -/
noncomputable def a (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.Ico 1 n,
    if (Nat.nth Nat.Prime (k - 1) ^ 2 - 2).Prime ∧
       (Nat.nth Nat.Prime (n - k - 1) ^ 2 - 2).Prime ∧
       (Nat.nth Nat.Prime (Nat.nth Nat.Prime (n - k - 1) - 1) ^ 2 - 2).Prime then 1 else 0

/-- The negation of `eureka_oeis_237413`: settling the problem the other way. -/
theorem _root_.eureka_oeis_237413_false :
    ¬ (∀ (n : ℕ) (hn : 1 < n), 0 < a n) := by
  sorry
