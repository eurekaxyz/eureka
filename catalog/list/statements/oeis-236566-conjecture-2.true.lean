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

/-! Eureka open problem `oeis-236566-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/236566.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ordered ways to write $2n = p + q$ with $p, q$ and $p_{p+2} + 2$ all prime

Let $p_k$ denote the $k$-th prime number. The sequence $a(n)$ counts the number of ordered ways to
write $2n = p + q$ with $p, q$, and $p_{p+2} + 2$ all prime.

*References:*
- [A236566](https://oeis.org/A236566)
-/

section

namespace OeisA236566

/-- $a(n)$ is the number of ordered ways to write $2n = p + q$ with $p, q$ and
$\operatorname{prime}(p + 2) + 2$ all prime. -/
noncomputable def a (n : ℕ) : ℕ :=
  ∑ p ∈ Finset.range (2 * n),
    if p.Prime ∧ (2 * n - p).Prime ∧ (Nat.nth Nat.Prime (p + 1) + 2).Prime then 1 else 0

/--
Conjecture: (ii) If $n > 30$, then $2n + 1$ can be written as $2p + q$ with $p$, $q$ and
$\operatorname{prime}(p + 2) + 2$ all prime.
-/
theorem _root_.eureka_oeis_236566_conjecture_2 (n : ℕ) (hn : 30 < n) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ (Nat.nth Nat.Prime (p + 1) + 2).Prime ∧
      2 * n + 1 = 2 * p + q := by
  sorry
