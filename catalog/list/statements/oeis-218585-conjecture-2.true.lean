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

/-! Eureka open problem `oeis-218585-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/218585.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Partitions $n = x + y$ with $x^2 + xy + y^2$ prime

For $n \ge 1$, $a(n)$ is the number of ways to write $n$ as $x + y$ with $0 < x \le y$ such that
$x^2 + xy + y^2$ is prime.

*References:*
- [A218585](https://oeis.org/A218585)
- E. Hecke, "Eine neue Art von Zetafunktionen und ihre Beziehungen zur Verteilung der Primzahlen.
  Zweite Mitteilung", Math. Z. **6** (1920), 11–51.
-/

section

namespace OeisA218585

/-- Number of ways to write $n = x + y$ with $0 < x \le y$ and $x^2 + xy + y^2$ prime. -/
def a (n : ℕ) : ℕ :=
  ∑ x ∈ Finset.Icc 1 (n / 2),
    let y := n - x
    if Nat.Prime (x ^ 2 + x * y + y ^ 2) then 1 else 0

/-- For a prime $p \equiv 1 \pmod 3$, `xp p` is the unique integer $x > 0$ such that
$p = x^2 + xy + y^2$ with $x > y > 0$ (or $0$ if no such representation exists). -/
def xp (p : ℕ) : ℕ :=
  ((List.range p).find? fun x =>
    (List.range x).any fun y => 0 < y && x ^ 2 + x * y + y ^ 2 == p).getD 0

/-- For a prime $p \equiv 1 \pmod 3$, `yp p` is the unique integer $y > 0$ such that
$p = x^2 + xy + y^2$ with $x > y > 0$ (or $0$ if no such representation exists). -/
def yp (p : ℕ) : ℕ :=
  ((List.range p).find? fun y =>
    0 < y && (List.Ico (y + 1) p).any fun x => x ^ 2 + x * y + y ^ 2 == p).getD 0

/--
Conjecture: The number of primes of the form $nx + (n - x)^2$
with $0 < x < n / 3$ is positive for $n > 12$.
- _Zak Seidov_, Sep 25 2013
-/
theorem _root_.eureka_oeis_218585_conjecture_2 (n : ℕ) (hn : 12 < n) :
    ∃ x : ℕ, 0 < x ∧ 3 * x < n ∧ Nat.Prime (n * x + (n - x) ^ 2) := by
  sorry
