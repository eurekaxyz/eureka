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

/-! Eureka open problem `oeis-91591`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/91591.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of pairs of twin primes between $n^2$ and $(n+1)^2$

$a(n)$ is the number of pairs of twin primes between $n^2$ and $(n+1)^2$.
This counts the number of primes $p$ such that $p$ and $p+2$ are both prime,
and the entire twin prime pair $(p, p+2)$ lies strictly between $n^2$ and $(n+1)^2$.
That is, $n^2 < p$ and $p + 2 < (n+1)^2$.

*References:*
- [A091591](https://oeis.org/A091591)-/

section

namespace OeisA91591

/-- Number of pairs of twin primes $(p, p+2)$ strictly between $n^2$ and $(n+1)^2$. -/
def a (n : ℕ) : ℕ :=
  (((Finset.Ioo (n ^ 2) ((n + 1) ^ 2)).filter
    fun p => p.Prime ∧ (p + 2).Prime ∧ p + 2 < (n + 1) ^ 2)).card

/--
It is conjectured that $a(n)>0$ for all $n>122$.
Proving this would also prove Legendre's conjecture that there is a prime
between $n^2$ and $(n+1)^2$. - _T. D. Noe_, Feb 28 2007-/
theorem _root_.eureka_oeis_91591 :
    ∀ n : ℕ, n > 122 → a n > 0 := by
  sorry
