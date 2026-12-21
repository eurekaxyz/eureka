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

/-! Eureka open problem `oeis-237657`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/237657.lean` at 5f895c05f41b, theorem `conjecture_1`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Simultaneous primality of $\pi(m)$ and $\pi(m^2)$

Let $\pi(x)$ count the primes at most $x$. For $n \ge 1$, the sequence counts integers
$m$ in $(n,2n)$ for which both $\pi(m)$ and $\pi(m^2)$ are prime. The integer $m$ may
be composite.

*References:*
- [A237657](https://oeis.org/A237657)
- [A000720](https://oeis.org/A000720)
- Z.-W. Sun, [Problems on combinatorial properties of primes](https://arxiv.org/abs/1402.6641),
  Conjecture 2.15(i).
-/

section

namespace OeisA237657

/-- The integers $n < m < 2n$ at which both prime counts are prime. -/
def witnesses (n : ℕ) : Finset ℕ :=
  (Finset.Ioo n (2 * n)).filter fun m =>
    (Nat.primeCounting m).Prime ∧ (Nat.primeCounting (m ^ 2)).Prime

/-- The number of such integers $m$. -/
def a (n : ℕ) : ℕ := (witnesses n).card

/-- The negation of `eureka_oeis_237657`: settling the problem the other way. -/
theorem _root_.eureka_oeis_237657_false :
    ¬ (∀ (n : ℕ) (hn : 8 < n), 0 < a n) := by
  sorry
