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

/-! Eureka open problem `oeis-237348-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/237348.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ordered ways to write $n = k + m$ with $p_k + 4$ and $p_{p_m} + 4$ both prime

Let $p_j$ denote the $j$-th prime number. The sequence $a(n)$ counts the number of ordered ways to
write $n = k + m$ with $k > 0$ and $m > 0$ such that $p_k + 4$ and $p_{p_m} + 4$ are both prime.

*References:*
- [A237348](https://oeis.org/A237348)
-/

section

namespace OeisA237348

/-- $a(n)$ is the number of ordered ways to write $n = k + m$ with $k > 0$ and $m > 0$ such that
$p_k + 4$ and $p_{p_m} + 4$ are both prime. -/
noncomputable def a (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.Ico 1 n,
    if (Nat.nth Nat.Prime (k - 1) + 4).Prime ∧
       (Nat.nth Nat.Prime (Nat.nth Nat.Prime (n - k - 1) - 1) + 4).Prime then 1 else 0

/--
In particular, we may take $(N(1), N(2), \dots, N(10)) = (2, 11, 4, 15, 31, 4, 2, 77, 4, 7)$
in the conjecture.
-/
theorem _root_.eureka_oeis_237348_conjecture_2 (d : Fin 10) (n : ℕ) (hn : ![2, 11, 4, 15, 31, 4, 2, 77, 4, 7] d < n) :
    ∃ k m : ℕ, 0 < k ∧ 0 < m ∧ n = k + m ∧
      (Nat.nth Nat.Prime (k - 1) + 2 * (d.val + 1)).Prime ∧
      (Nat.nth Nat.Prime (Nat.nth Nat.Prime (m - 1) - 1) + 2 * (d.val + 1)).Prime := by
  sorry
