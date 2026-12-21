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

/-! Eureka open problem `kourovka-17-125`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/17_125.lean` at 5f895c05f41b, theorem `kourovka_17_125`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 17.125

by P. Shumyatsky

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v51), Problem 17.125.

- [LMS12] A. Lucchini, M. Morigi and P. Shumyatsky, *Boundedly generated subgroups of finite
  groups*, Forum Math., 24 (2012), 875–887.
-/

section

namespace Kourovka.«17.125»

/-- The negation of `eureka_kourovka_17_125`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_17_125_false :
    ¬ (∀ (G : Type) (_ : Group G), Finite G →
      ∃ a b : G, IsConj a b ∧
        (Nat.card (Subgroup.closure ({a, b} : Set G))).primeFactors =
          (Nat.card G).primeFactors) := by
  sorry
