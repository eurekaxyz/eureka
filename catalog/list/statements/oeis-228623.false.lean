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

/-! Eureka open problem `oeis-228623`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/228623.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Determinant of prime sum/difference matrix

Determinant of the $n \times n$ matrix with $(i,j)$-entry ($i, j = 0, \dots, n - 1$) equal to $1$
or $0$ according as $n + i - j$ and $n - i + j$ are both prime or not.

*References:*
- [A228623](https://oeis.org/A228623)
-/

section

namespace OeisA228623

open Matrix

/-- Determinant of the $n \times n$ matrix with $(i,j)$-entry ($i, j = 0, \dots, n - 1$) equal to
$1$ or $0$ according as $n + i - j$ and $n - i + j$ are both prime or not. -/
def a (n : ℕ) : ℤ :=
  let M : Matrix (Fin n) (Fin n) ℤ := fun i j =>
    let p₁ := n + i.val - j.val
    let p₂ := n + j.val - i.val
    if p₁.Prime ∧ p₂.Prime then 1 else 0
  M.det

/-- The negation of `eureka_oeis_228623`: settling the problem the other way. -/
theorem _root_.eureka_oeis_228623_false :
    ¬ (∀ (n : ℕ) (hn : n > 120) (hodd : Odd n), a n ≠ 0) := by
  sorry
