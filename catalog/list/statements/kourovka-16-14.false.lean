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

/-! Eureka open problem `kourovka-16-14`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/16_14.lean` at 5f895c05f41b, theorem `kourovka_16_14`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 16.14

by Ya. G. Berkovich

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 16.14.
-/

section

namespace Kourovka.«16.14»

/-- The negation of `eureka_kourovka_16_14`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_16_14_false :
    ¬ (∀ (G : Type) (_ : Group G) (_ : Finite G), IsPGroup 2 G →
      (∀ x : G, x ^ 2 = 1 → x ∈ Subgroup.center G) →
      Group.rank (G ⧸ Subgroup.normalClosure (Set.range fun g : G ↦ g ^ 2)) ≤
        2 * Group.rank (Subgroup.center G)) := by
  sorry
