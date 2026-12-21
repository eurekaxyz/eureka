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

/-! Eureka open problem `erdos-693`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/693.lean` at 5f895c05f41b, theorem `erdos_693`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 693

*References:*
- [erdosproblems.com/693](https://www.erdosproblems.com/693)
- [Er79e] Erdős, Paul, *Some unconventional problems in number theory*.
  Astérisque **61** (1979), 73–82.
  https://www.numdam.org/article/AST_1979__61__73_0.pdf

See also [Erdős problem 446](https://www.erdosproblems.com/446).
-/

section

namespace Erdos693

open Filter

/-- The finite set $A \subseteq [n,n^k]$ from Erdős problem 693. -/
def divisorWindowSet (k n : ℕ) : Finset ℕ :=
  (Finset.Icc n (n ^ k)).filter fun x ↦
    ((Finset.Ioo n (2 * n)).filter fun d ↦ d ∣ x).Nonempty

/-- $x$ and $y$ are consecutive elements of a finite set of natural numbers. -/
def ConsecutiveIn (A : Finset ℕ) (x y : ℕ) : Prop :=
  x ∈ A ∧ y ∈ A ∧ x < y ∧
    ∀ z, z ∈ A → x < z → z < y → False

/-- The maximum gap in the finite set $A$ is at most $B$. -/
def MaxGapAtMost (A : Finset ℕ) (B : ℝ) : Prop :=
  ∀ x y, ConsecutiveIn A x y → (y - x : ℝ) ≤ B

/-- The negation of `eureka_erdos_693`: settling the problem the other way. -/
theorem _root_.eureka_erdos_693_false :
    ¬ (∃ C : ℕ, ∀ k ≥ 2, ∀ᶠ n in atTop,
    MaxGapAtMost (divisorWindowSet k n) ((Real.log (n : ℝ)) ^ C)) := by
  sorry
