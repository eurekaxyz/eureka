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

/-! Eureka open problem `kourovka-17-69`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/17_69.lean` at 5f895c05f41b, theorem `kourovka_17_69`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 17.69

by V. D. Mazurov

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 17.69.
-/

section

namespace Kourovka.«17.69»

/-- The negation of `eureka_kourovka_17_69`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_17_69_false :
    ¬ (∀ (G : Type) (_ : Group G) (A : Type) (_ : AddCommGroup A) (_ : DistribMulAction G A)
      (p : ℕ), p.Prime → (∀ g : G, g ^ p = 1) → Nontrivial A →
        (∀ (g : G) (a : A), g • a = a → g = 1 ∨ a = 0) → IsCyclic G) := by
  sorry
