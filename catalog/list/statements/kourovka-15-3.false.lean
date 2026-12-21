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

/-! Eureka open problem `kourovka-15-3`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/15_3.lean` at 5f895c05f41b, theorem `kourovka_15_3`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 15.3

by I. M. Isaacs

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 15.3.
-/

section

namespace Kourovka.«15.3»

open CategoryTheory

/-- The negation of `eureka_kourovka_15_3`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_15_3_false :
    ¬ (∃ (G : Type) (_ : Group G), Finite G ∧ Group.IsSolvable G ∧
      ∃ V W U : FDRep ℂ G, Simple V ∧ Simple W ∧ Simple U ∧
        Function.Injective V.ρ ∧ Function.Injective W.ρ ∧
        1 < Module.finrank ℂ V ∧ 1 < Module.finrank ℂ W ∧
        U.character = V.character * W.character) := by
  sorry
