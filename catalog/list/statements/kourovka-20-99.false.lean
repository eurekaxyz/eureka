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

/-! Eureka open problem `kourovka-20-99`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/20_99.lean` at 5f895c05f41b, theorem `kourovka_20_99`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 20.99

by Z.-W. Sun

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 20.99.

- [Zh08] W.-J. Zhu, *On Sun's conjecture concerning disjoint cosets*, Int. J. Mod. Math., 3
  (2008), 197–206, [arXiv:0807.2207](https://arxiv.org/abs/0807.2207).
-/

section

namespace Kourovka.«20.99»

open Pointwise

/-- The negation of `eureka_kourovka_20_99`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_20_99_false :
    ¬ (∀ (G : Type) (_ : Group G) (k : ℕ), 1 < k → ∀ (H : Fin k → Subgroup G) (a : Fin k → G),
      (∀ i, (H i).FiniteIndex) →
      (Pairwise fun i j => Disjoint (a i • (H i : Set G)) (a j • (H j : Set G))) →
        ∃ i j, i < j ∧ k ≤ Nat.gcd (H i).index (H j).index) := by
  sorry
