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

/-! Eureka open problem `oeis-233549-conjecture-3`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/233549.lean` at 5f895c05f41b, theorem `conjecture_3`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of ways to write $n = p + q$ ($q > 0$) with $p$ and $(\phi(p)\phi(q))^4 + 1$ prime

Let $\phi$ denote Euler's totient function. The sequence $a(n)$ counts the representations
$n = p + q$ ($q > 0$) where $p$ and $(\phi(p)\phi(q))^4 + 1$ are both prime.

*References:*
- [A233549](https://oeis.org/A233549)
-/

section

namespace OeisA233549

/--
Number of ways to write $n = p + q$ ($q > 0$) with $p$ prime and
$(\phi(p)\phi(q))^4 + 1$ prime, where $\phi$ is Euler's totient function.
-/
def a (n : ℕ) : ℕ :=
  Finset.card <| Finset.filter (fun p : ℕ =>
    p.Prime ∧
    let q := n - p
    Nat.Prime ((p.totient * q.totient) ^ 4 + 1)
  ) (Finset.range n)

/--
Conjecture (iii): If $n > 3$ is different from $9$ and $16$, then there is a prime $p < n$
with $((p+1)\phi(n-p))^2 + 1$ prime.
-/
theorem _root_.eureka_oeis_233549_conjecture_3 (n : ℕ) (hn : 3 < n) (hne9 : n ≠ 9) (hne16 : n ≠ 16) :
    ∃ p < n, p.Prime ∧ Nat.Prime (((p + 1) * (n - p).totient) ^ 2 + 1) := by
  sorry
