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

/-! Eureka open problem `kourovka-21-27`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/21_27.lean` at 5f895c05f41b, theorem `kourovka_21_27`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 21.27

by T. C. Burness

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 21.27.

- [LST20] M. Larsen, A. Shalev and P. H. Tiep, *Products of normal subsets and derangements*,
  [arXiv:2003.12882](https://arxiv.org/abs/2003.12882) (2020).
- [BF24] T. C. Burness and M. Fusari, *On derangements in simple permutation groups*,
  [arXiv:2409.01043](https://arxiv.org/abs/2409.01043) (2024).
-/

section

namespace Kourovka.«21.27»

/-- The negation of `eureka_kourovka_21_27`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_21_27_false :
    ¬ (∀ (G : Type) (_ : Group G) (Ω : Type) (_ : MulAction G Ω), Finite G → IsSimpleGroup G →
      (∃ x y : G, x * y ≠ y * x) → FaithfulSMul G Ω → MulAction.IsPretransitive G Ω →
        ∀ g : G, ∃ a b : G, (∀ ω : Ω, a • ω ≠ ω) ∧ (∀ ω : Ω, b • ω ≠ ω) ∧ g = a * b) := by
  sorry
