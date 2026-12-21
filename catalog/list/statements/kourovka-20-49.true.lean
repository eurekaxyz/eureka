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

/-! Eureka open problem `kourovka-20-49`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/20_49.lean` at 5f895c05f41b, theorem `kourovka_20_49`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 20.49

by A. Lucchini

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v50), Problem 20.49.

- [DL13] E. Detomi and A. Lucchini, *Probabilistic generation of finite groups with a unique
  minimal normal subgroup*, J. London Math. Soc. (2), 87, no. 3 (2013), 689–706.
-/

section

namespace Kourovka.«20.49»

/--
Is it true that any finite group contains a $2$-generated subgroup with the same exponent?
-/
theorem _root_.eureka_kourovka_20_49 :
    ∀ (G : Type) (_ : Group G), Finite G →
      ∃ a b : G, Monoid.exponent (Subgroup.closure {a, b}) = Monoid.exponent G := by
  sorry
