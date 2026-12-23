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

/-! Eureka open problem `kourovka-7-56-parts-i`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/7_56.lean` at e1e1fae55a4e, theorem `kourovka_7_56.parts.i`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 7.56

by N. S. Chernikov

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 7.56.
-/

section

namespace Kourovka.«7.56»

/--
(B. Amberg). Does a group satisfy the minimum condition on subgroups if it is a product of two
subgroups satisfying the minimum condition on subgroups?

The minimum condition says that every strictly descending chain of subgroups is finite
(`WellFoundedLT`). The group $G$ is the product of $A$ and $B$ if every element of $G$ is $ab$
with $a\in A$ and $b\in B$.
-/
theorem _root_.eureka_kourovka_7_56_parts_i :
    ∀ (G : Type) (_ : Group G) (A B : Subgroup G), WellFoundedLT (Subgroup A) →
      WellFoundedLT (Subgroup B) → (∀ g : G, ∃ a ∈ A, ∃ b ∈ B, g = a * b) →
        WellFoundedLT (Subgroup G) := by
  sorry
