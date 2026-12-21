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

/-! Eureka open problem `oeis-228624-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/228624.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Determinant of square/cube sum matrix

Determinant of the $n \times n$ matrix with $(i,j)$-entry ($i, j = 1, \dots, n$) equal to $1$ or
$0$ according as $i + j$ is a square or not.

*References:*
- [A228624](https://oeis.org/A228624)
-/

section

namespace OeisA228624

open Matrix

/-- Determinant of the $n \times n$ matrix with $(i,j)$-entry ($i, j = 1, \dots, n$) equal to $1$
or $0$ according as $i + j$ is a square or not. -/
def a (n : ℕ) : ℤ :=
  let M : Matrix (Fin n) (Fin n) ℤ := fun i j =>
    let sum_one_based : ℕ := i.val + j.val + 2
    if (Nat.sqrt sum_one_based) ^ 2 = sum_one_based then 1 else 0
  M.det

/-- Determinant of the $n \times n$ matrix with $(i,j)$-entry ($i, j = 1, \dots, n$) equal to $1$
or $0$ according as $i + j$ is a perfect cube or not. -/
def b (n : ℕ) : ℤ :=
  let M : Matrix (Fin n) (Fin n) ℤ := fun i j =>
    let sum_one_based : ℕ := i.val + j.val + 2
    if ∃ m ≤ sum_one_based, m ^ 3 = sum_one_based then 1 else 0
  M.det

/--
Conjecture: Let $A(n)$ be the $n \times n$ determinant
with $(i,j)$-entry equal to $1$ or $0$ according as $i + j$ is a cube or not. Then $A(n)$ is
nonzero for any $n > 176$.
- _Zhi-Wei Sun_
-/
theorem _root_.eureka_oeis_228624_conjecture_2 (n : ℕ) (hn : n > 176) :
    b n ≠ 0 := by
  sorry
