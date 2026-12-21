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

/-! Eureka open problem `kourovka-16-4`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/16_4.lean` at 5f895c05f41b, theorem `kourovka_16_4`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 16.4

by Z. Arad

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 16.4.

- [BFM24] A. Beltrán, M. J. Felipe and C. Melchor, *Some problems about products of conjugacy
  classes in finite groups*, [arXiv:2402.08131](https://arxiv.org/abs/2402.08131) (2024).
-/

section

namespace Kourovka.«16.4»

open Pointwise

/-- The negation of `eureka_kourovka_16_4`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_16_4_false :
    ¬ (∃ (G : Type) (_ : Group G), Finite G ∧ IsSimpleGroup G ∧ (∃ x y : G, x * y ≠ y * x) ∧
      ∃ C D E : ConjClasses G, C ≠ ConjClasses.mk 1 ∧ D ≠ ConjClasses.mk 1 ∧
        C.carrier * D.carrier = E.carrier) := by
  sorry
