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

/-! Eureka open problem `kourovka-14-44`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/14_44.lean` at 5f895c05f41b, theorem `kourovka_14_44`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 14.44

by L. S. Kazarin, J. Sangroniz

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v51), Problem 14.44.

- [Ga70] P. X. Gallagher, *The number of conjugacy classes in a finite group*,
  Math. Z., 118 (1970), 175–179.
- [Re08] C. Reid, *A problem in the Kourovka notebook concerning the number of conjugacy classes
  of a finite group*, [arXiv:0810.5494](https://arxiv.org/abs/0810.5494).
-/

section

open scoped Pointwise

namespace Kourovka.«14.44»

/-- The negation of `eureka_kourovka_14_44`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_14_44_false :
    ¬ (∀ (G : Type) (_ : Group G), Finite G → ∀ A B : Subgroup G,
      (A : Set G) * (B : Set G) = Set.univ → (Nat.card A).Coprime (Nat.card B) →
      Nat.card (ConjClasses G) ≤ Nat.card (ConjClasses A) * Nat.card (ConjClasses B)) := by
  sorry
