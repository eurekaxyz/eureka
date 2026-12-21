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

/-! Eureka open problem `erdos-288-exists-k-gt-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/288.lean` at 5f895c05f41b, theorem `erdos_288.variants.exists_k_gt_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 288

*Reference:* [erdosproblems.com/288](https://www.erdosproblems.com/288)
-/

section

namespace Erdos288

/-- Ordered families of $k$ nonempty intervals whose reciprocal sums add to
a positive integer. This uses exactly the predicate of the $k$-interval variant. -/
def integralFamilies (k : ℕ) : Set (Fin k → ℕ+ × ℕ+) :=
  {I | ∀ j, (I j).1 ≤ (I j).2 ∧
    ∃ n : ℕ+, (∑ j : Fin k, ∑ m ∈ Set.Icc (I j).1 (I j).2, (m⁻¹ : ℚ)) = n}

/--
Is there some $k > 2$ for which only finitely many ordered families of $k$ intervals
satisfy this condition? By `exists_gt_two_iff_three`, this is equivalent to the case $k=3$.
-/
theorem _root_.eureka_erdos_288_exists_k_gt_2 :
    ∃ k > 2, (integralFamilies k).Finite := by
  sorry
