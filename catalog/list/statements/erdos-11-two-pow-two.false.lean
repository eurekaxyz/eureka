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

/-! Eureka open problem `erdos-11-two-pow-two`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/11.lean` at 5f895c05f41b, theorem `erdos_11.variants.two_pow_two`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 11

*Reference:* [erdosproblems.com/11](https://www.erdosproblems.com/11)
-/

section

open Filter

namespace Erdos11

/-- The negation of `eureka_erdos_11_two_pow_two`: settling the problem the other way. -/
theorem _root_.eureka_erdos_11_two_pow_two_false :
    ¬ (∀ (n : ℕ) (hn : Odd n) (hn' : 1 < n), ∃ k l m : ℕ , Squarefree k ∧ n = k + 2^l + 2^m) := by
  sorry
