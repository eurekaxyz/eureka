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

/-! Eureka open problem `oeis-55487`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/55487.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Least $m$ such that $\phi(m) = n!$

The smallest positive integer $m$ whose Euler totient equals $n!$.

*References:*
- [A055487](https://oeis.org/A055487)-/

section

namespace OeisA55487

/-- Least $m$ such that $\phi(m) = n!$. -/
noncomputable def a (n : ℕ) : ℕ :=
  sInf {m : ℕ | 0 < m ∧ m.totient = n.factorial}

/-- Factorial primes: $n$ such that $n! + 1$ is prime (A002981). -/
def isFactorialPrime (n : ℕ) : Prop :=
  Nat.Prime (n.factorial + 1)

/-- The least prime $p > \sqrt{n!}$ such that $(p - 1) \mid n!$
    and $q = \frac{n!}{p - 1} + 1$ is prime. -/

noncomputable def p (n : ℕ) : ℕ :=
  sInf {p : ℕ | Nat.Prime p ∧ Nat.sqrt n.factorial < p ∧ (p - 1) ∣ n.factorial ∧
    Nat.Prime (n.factorial / (p - 1) + 1)}

/-- The complementary prime factor $q = \frac{n!}{p - 1} + 1$. -/
noncomputable def q (n : ℕ) : ℕ :=
  n.factorial / (p n - 1) + 1

/--
Conjecture: unless $n! + 1$ is prime (i.e., $n \in \text{A002981}$), $a(n) = p q$ where $p$ is the
least prime $> \sqrt{n!}$ such that $(p - 1) \mid n!$ and $q = \frac{n!}{p - 1} + 1$ is prime.
- M. F. Hasler, Oct 04 2009

The conclusion $(p(n)).\text{Prime}$ asserts that such a prime $p$ exists: if no prime satisfies
the search conditions then `p n` is `sInf ∅ = 0`, which is not prime.
-/
theorem _root_.eureka_oeis_55487 (n : ℕ) (hn : 1 ≤ n) (h_not_prime : ¬ isFactorialPrime n) :
    (p n).Prime ∧ a n = p n * q n := by
  sorry
