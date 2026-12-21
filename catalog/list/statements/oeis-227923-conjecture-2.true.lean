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

/-! Eureka open problem `oeis-227923-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/227923.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Representations using Sophie Germain primes and twin prime pairs

Number of ways to write $n = x + y$ ($x, y > 0$) such that $6x - 1$ is a Sophie Germain prime
and $\{6y - 1, 6y + 1\}$ is a twin prime pair.

*References:*
- [A227923](https://oeis.org/A227923)
-/

section

namespace OeisA227923

/-- Number of ways to write $n = x + y$ ($x, y > 0$) such that $6x - 1$ is a Sophie Germain prime
and $\{6y - 1, 6y + 1\}$ is a twin prime pair. -/
def a (n : ℕ) : ℕ :=
  (Finset.Ico 1 n).filter (fun x : ℕ =>
    let y := n - x
    (6 * x - 1).Prime ∧ (12 * x - 1).Prime ∧ (6 * y - 1).Prime ∧ (6 * y + 1).Prime
  ) |>.card

/--
Conjecture (i), second part: Any integer $n > 4$ not equal to $13$ can be written as $x + y$
with $x$ and $y$ distinct and greater than $1$ such that $6x - 1$ is a Sophie Germain prime
and $\{6y - 1, 6y + 1\}$ is a twin prime pair.
-/
theorem _root_.eureka_oeis_227923_conjecture_2 (n : ℕ) (hn : n > 4) (h13 : n ≠ 13) :
    ∃ x y : ℕ, 1 < x ∧ 1 < y ∧ x ≠ y ∧ x + y = n ∧
      (6 * x - 1).Prime ∧ (12 * x - 1).Prime ∧
      (6 * y - 1).Prime ∧ (6 * y + 1).Prime := by
  sorry
