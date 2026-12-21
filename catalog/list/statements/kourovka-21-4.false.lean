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

/-! Eureka open problem `kourovka-21-4`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/21_4.lean` at 5f895c05f41b, theorem `kourovka_21_4`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 21.4

by M. Anagnostopoulou-Merkouri, T. C. Burness

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 21.4.

- [AB24] M. Anagnostopoulou-Merkouri and T. C. Burness, *On the regularity number of a finite
  group and other base-related invariants*, J. Lond. Math. Soc. (2), 110, no. 6 (2024),
  Paper No. e70035, [arXiv:2405.15300](https://arxiv.org/abs/2405.15300).

See also Problem 17.41(b) of the notebook, which is the case $H_1 = \cdots = H_5$.
-/

section

namespace Kourovka.«21.4»

/-- The negation of `eureka_kourovka_21_4`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_21_4_false :
    ¬ (∀ (G : Type) (_ : Group G), Finite G →
      (∀ N : Subgroup G, N.Normal → Group.IsSolvable N → N = ⊥) →
      ∀ H : Fin 5 → Subgroup G, (∀ i, Group.IsSolvable (H i)) →
        ∃ x : Fin 5 → G, (⨅ i, (H i).map (MulAut.conj (x i)).toMonoidHom) = ⊥) := by
  sorry
