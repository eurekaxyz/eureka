/-
Copyright 2025 The Formal Conjectures Authors.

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

/-! Eureka open problem `wiki-landerparkinandselfridgeconjecture-lander-parkin-selfridge-five-three`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/LanderParkinAndSelfridgeConjecture.lean` at 5f895c05f41b, theorem `lander_parkin_selfridge.variants.five_three`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Lander, Parkin, and Selfridge Conjecture

**Reference:** https://en.wikipedia.org/wiki/Lander,_Parkin,_and_Selfridge_conjecture
-/

section

namespace LanderParkinSelfridge

/-- The negation of `eureka_wiki_landerparkinandselfridgeconjecture_lander_parkin_selfridge_five_three`: settling the problem the other way. -/
theorem _root_.eureka_wiki_landerparkinandselfridgeconjecture_lander_parkin_selfridge_five_three_false :
    ¬ (∀ x₁ x₂ x₃ y : ℕ,
      0 < x₁ → 0 < x₂ → 0 < x₃ → 0 < y →
      x₁ ^ 5 + x₂ ^ 5 + x₃ ^ 5 ≠ y ^ 5) := by
  sorry
