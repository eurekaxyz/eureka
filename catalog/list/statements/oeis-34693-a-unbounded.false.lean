/-
Copyright 2025 The Formal Conjectures Authors.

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

/-! Eureka open problem `oeis-34693-a-unbounded`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/34693.lean` at 5f895c05f41b, theorem `a_unbounded`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Smallest number $k$ such that $kn + 1$ is prime

*References:*
- [A34693](https://oeis.org/A34693)
-/

section

namespace OeisA34693

open Filter

/-- Smallest number $k$ such that $kn + 1$ is prime. -/
noncomputable def a (n : ℕ) : ℕ := Nat.nth (fun k ↦ (k * n + 1).Prime) 0

/-- The negation of `eureka_oeis_34693_a_unbounded`: settling the problem the other way. -/
theorem _root_.eureka_oeis_34693_a_unbounded_false :
    ¬ (¬BddAbove (Set.range fun n ↦ a n / (Real.log n * Real.log (Real.log n)))) := by
  sorry
