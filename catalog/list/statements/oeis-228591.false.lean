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

/-! Eureka open problem `oeis-228591`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/228591.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Determinant of odd composite sum indicator matrix

Determinant of the $n \times n$ $(0,1)$-matrix with $(i,j)$-entry ($1 \le i, j \le n$) equal to $1$
if and only if $i + j$ is $2$ or an odd composite number.

*References:*
- [A228591](https://oeis.org/A228591)
-/

section

namespace OeisA228591

open Matrix

/-- Determinant of the $n \times n$ $(0,1)$-matrix with $(i,j)$-entry ($1 \le i, j \le n$) equal
to $1$ if and only if $i + j$ is $2$ or an odd composite number. -/
def a (n : ℕ) : ℤ :=
  let M : Matrix (Fin n) (Fin n) ℤ := fun i j =>
    let k := i.val + j.val + 2
    if k = 2 ∨ (k % 2 = 1 ∧ ¬ k.Prime) then 1 else 0
  M.det

/-- The negation of `eureka_oeis_228591`: settling the problem the other way. -/
theorem _root_.eureka_oeis_228591_false :
    ¬ (∀ (n : ℕ) (hn : n > 15), a n ≠ 0) := by
  sorry
