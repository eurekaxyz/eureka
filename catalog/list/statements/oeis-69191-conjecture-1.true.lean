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

/-! Eureka open problem `oeis-69191-conjecture-1`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/69191.lean` at 5f895c05f41b, theorem `conjecture_1`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Determinant of prime sum indicator matrix

Determinant of the $n \times n$ matrix with $(i,j)$-entry ($1 \le i, j \le n$) equal to $1$
if $i + j$ is prime, and $0$ otherwise.

*References:*
- [A069191](https://oeis.org/A069191)
-/

section

namespace OeisA69191

open Matrix

/-- The $n \times n$ matrix $M(n)$ with $(i,j)$-entry ($1 \le i, j \le n$) equal to $1$
if $i + j$ is prime, and $0$ otherwise. -/
def primeMatrix (R : Type*) [Zero R] [One R] (n : ℕ) : Matrix (Fin n) (Fin n) R :=
  fun i j => if Nat.Prime (i.val + j.val + 2) then 1 else 0

/-- Determinant of the $n \times n$ matrix with $(i,j)$-entry ($1 \le i, j \le n$) equal to $1$
if $i + j$ is prime, and $0$ otherwise. -/
def a (n : ℕ) : ℤ :=
  (primeMatrix ℤ n).det

/--
Conjecture: Let $M(n)$ be the $n \times n$ matrix with $(i,j)$-entry equal to $1$ or $0$ according as
$i + j$ is prime or not. For each $n = 24, 25, \dots$, the characteristic polynomial of $M(n)$ is
irreducible over the field of rational numbers.
- _Zhi-Wei Sun_, Aug 25 2013
-/
theorem _root_.eureka_oeis_69191_conjecture_1 (n : ℕ) (hn : 24 ≤ n) :
    Irreducible (primeMatrix ℚ n).charpoly := by
  sorry
