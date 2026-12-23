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

/-! Eureka open problem `oeis-219842-conjecture-general`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/219842.lean` at e1e1fae55a4e, theorem `conjecture.variants.general`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Writing $n = x + y$ with $2xy + 1$ prime

$a(n)$ is the number of ways to write $n = x + y$ with $0 < x \le y$ such that $2xy + 1$ is prime.

*References:*
- [A219842](https://oeis.org/A219842)
-/

section

namespace OeisA219842

open Filter

/-- The number of ways to write $n = x + y$ with $0 < x \le y$ and $2xy + 1$ prime.
Since $x \le y$ and $x + y = n$, the summand $x$ ranges over $1, \dots, \lfloor n/2 \rfloor$
and $y = n - x$. -/
def a (n : ℕ) : ℕ :=
  ((Finset.Icc 1 (n / 2)).filter fun x => (2 * x * (n - x) + 1).Prime).card

/--
For each positive odd integer $m$, every sufficiently large integer $n$ can be written as $x + y$
with $x, y > 0$ such that $2xy + m$ and $2xy - m$ are both prime.
- Zhi-Wei Sun
-/
theorem _root_.eureka_oeis_219842_conjecture_general (m : ℕ) (hm : Odd m) :
    ∀ᶠ n in atTop, ∃ x y : ℕ, 0 < x ∧ 0 < y ∧ x + y = n ∧
      (2 * x * y + m).Prime ∧ (2 * x * y - m).Prime := by
  sorry
