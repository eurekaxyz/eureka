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

/-! Eureka open problem `erdos-471`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/471.lean` at 5f895c05f41b, theorem `erdos_471.variants.ulam_seed`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 471

*References:*
- [erdosproblems.com/471](https://www.erdosproblems.com/471)
- [ErGr80] Erdős, P. and Graham, R., *Old and new problems and results in combinatorial
  number theory*. Monographies de L'Enseignement Mathematique (1980), p. 94.
-/

section

namespace Erdos471

/-- Retain Q and adjoin prime sums of three pairwise distinct members of Q. -/
def step (Q : Finset ℕ) : Finset ℕ :=
  Q ∪ ((((Q.product Q).product Q).filter fun t =>
    t.1.1 ≠ t.1.2 ∧ t.1.1 ≠ t.2 ∧ t.1.2 ≠ t.2 ∧
      Nat.Prime (t.1.1 + t.1.2 + t.2)).image fun t => t.1.1 + t.1.2 + t.2)

/-- The index starts at zero, exactly as in the source. -/
def stage (Q : Finset ℕ) : ℕ → Finset ℕ
  | 0 => Q
  | i + 1 => step (stage Q i)

/-- The negation of `eureka_erdos_471`: settling the problem the other way. -/
theorem _root_.eureka_erdos_471_false :
    ¬ (∀ B : ℕ, ∃ i : ℕ, B < (stage {3, 5, 7, 11} i).card) := by
  sorry
