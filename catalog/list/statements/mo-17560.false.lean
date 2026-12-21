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

/-! Eureka open problem `mo-17560`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Mathoverflow/17560.lean` at 5f895c05f41b, theorem `mathoverflow_17560`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-! # Mathoverflow 17560


*Reference:* [mathoverflow/17560](https://mathoverflow.net/questions/17560)
asked by user [Alon-Amit](https://mathoverflow.net/users/25/alon-amit)
-/

section

namespace Mathoverflow17560

/-- The negation of `eureka_mo_17560`: settling the problem the other way. -/
theorem _root_.eureka_mo_17560_false :
    ¬ (∀ {x : ℝ} (hx : ∃ m : ℕ, (2 : ℝ) ^ x = m) (hx' : ∃ m : ℕ, (3 : ℝ) ^ x = m), ∃ m : ℕ, x = m) := by
  sorry
