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

/-! Eureka open problem `kourovka-20-100`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/20_100.lean` at 5f895c05f41b, theorem `kourovka_20_100`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 20.100

by Z.-W. Sun

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 20.100.

- [Su18] Z.-W. Sun, *On permutations of $\{1,\ldots,n\}$ and related topics*,
  [arXiv:1811.10503](https://arxiv.org/abs/1811.10503) (2018).
-/

section

namespace Kourovka.«20.100»

/-- The negation of `eureka_kourovka_20_100`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_20_100_false :
    ¬ (∀ (G : Type) (_ : Group G) (n : ℕ), 0 < n →
      (∀ g : G, ¬ (2 ≤ orderOf g ∧ orderOf g ≤ n + 1)) →
      ∀ A : Finset G, A.card = n →
        ∃ a : Fin n → G, Function.Injective a ∧ (∀ i, a i ∈ A) ∧
          Function.Injective fun i => a i ^ (i.val + 1)) := by
  sorry
