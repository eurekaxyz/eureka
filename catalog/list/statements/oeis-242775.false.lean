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

/-! Eureka open problem `oeis-242775`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/242775.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Smallest $k \ge 1$ such that the concatenation of $k$ threes and $\text{prime}(n)$ is prime

Let $b_k = 3 \dots 3$ consist of $k \ge 1$ threes in base $10$. The sequence $a(n)$ is the smallest
$k \ge 1$ such that the decimal concatenation of $b_k$ and $\text{prime}(n)$ is prime, or
$a(n) = 0$ if no such prime exists.

*References:*
- [A242775](https://oeis.org/A242775)
-/

section

namespace OeisA242775

/-- The number formed by concatenating $k$ threes with $p$ in base $10$. -/
def concatThrees (k p : ℕ) : ℕ :=
  ((10 ^ k - 1) / 3) * (10 ^ max 1 (Nat.digits 10 p).length) + p

/-- Smallest $k \ge 1$ such that the concatenation of $k$ threes and $\text{prime}(n)$ is prime,
or $0$ if no such prime exists. -/
noncomputable def a (n : ℕ) : ℕ :=
  if n = 0 then 0
  else sInf {k : ℕ | 0 < k ∧ Nat.Prime (concatThrees k (Nat.nth Nat.Prime (n - 1)))}

/-- The negation of `eureka_oeis_242775`: settling the problem the other way. -/
theorem _root_.eureka_oeis_242775_false :
    ¬ (∀ (n : ℕ) (hn : 4 ≤ n), 0 < a n) := by
  sorry
