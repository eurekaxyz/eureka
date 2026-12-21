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

/-! Eureka open problem `kourovka-20-15`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/20_15.lean` at 5f895c05f41b, theorem `kourovka_20_15`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 20.15
by G.M.Bergman
*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v50)
-/

section
namespace Kourovka.«20.15»
-- define the residually finite group G

/-- The negation of `eureka_kourovka_20_15`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_20_15_false :
    ¬ (∀ (G : Type*) (s : Type*), [Group G] → Infinite s → Group.ResiduallyFinite G
    → (∃ f : G →* Equiv.Perm s, Function.Injective f) →
    ∃ H : s → FiniteGrp, ∃ ψ : G →* Π ι, H ι, Function.Injective ψ) := by
  sorry
