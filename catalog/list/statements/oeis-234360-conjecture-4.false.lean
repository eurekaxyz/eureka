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

/-! Eureka open problem `oeis-234360-conjecture-4`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/234360.lean` at 5f895c05f41b, theorem `conjecture_4`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of integers $0 < k < n$ such that $(k + 1)^{\phi(n - k)} + k$ is prime

For $n \ge 1$, $a(n)$ counts the integers $0 < k < n$ for which $(k + 1)^{\phi(n - k)} + k$ is
prime, where $\phi$ is Euler's totient function.

*References:*
- [A234360](https://oeis.org/A234360)
- T. Adamczewski, "OEIS Open: How many conjectures can language models turn into theorems?",
  [arXiv:2608.11941](https://arxiv.org/abs/2608.11941) [cs.AI], 2026.
-/

section

namespace OeisA234360

/--
Number of integers $0 < k < n$ such that $(k + 1)^{\phi(n - k)} + k$ is prime,
where $\phi$ is Euler's totient function.
-/
def a (n : ℕ) : ℕ :=
  (Finset.filter (fun k =>
    Nat.Prime ((k + 1) ^ (n - k).totient + k)
  ) (Finset.Ico 1 n)).card

/-- The negation of `eureka_oeis_234360_conjecture_4`: settling the problem the other way. -/
theorem _root_.eureka_oeis_234360_conjecture_4_false :
    ¬ (∀ (n : ℕ) (hn : 3 < n), ∃ k, 0 < k ∧ k < n ∧
      ∃ p : ℕ, p.Prime ∧ (p + 1) ^ 2 = k ^ 2 * (k + 1) ^ (n - k).totient) := by
  sorry
