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

/-! Eureka open problem `kourovka-15-51`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/15_51.lean` at 5f895c05f41b, theorem `kourovka_15_51`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 15.51

by V. D. Mazurov

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 15.51.
-/

section

namespace Kourovka.«15.51»

open scoped commutatorElement

/-- The negation of `eureka_kourovka_15_51`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_15_51_false :
    ¬ (∀ (G : Type) (_ : Group G), IsMulTorsion G → (∀ x y : G, ⁅x, y⁆ ^ 5 = 1) →
      IsPGroup 5 (commutator G)) := by
  sorry
