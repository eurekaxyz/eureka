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

/-! Eureka open problem `kourovka-21-26`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/21_26.lean` at 5f895c05f41b, theorem `kourovka_21_26`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 21.26

by T. C. Burness

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 21.26.

- [LS26] F. Lisi and L. Sabatini, *Sylow subgroups for distinct primes and intersection of
  nilpotent subgroups*, J. Algebra, 693 (2026), 824–837,
  [arXiv:2505.21222](https://arxiv.org/abs/2505.21222).
- [BH25] T. C. Burness and H. Y. Huang, *On the intersections of nilpotent subgroups in simple
  groups*, [arXiv:2508.03479](https://arxiv.org/abs/2508.03479).
- [HLRS26] H. Y. Huang, F. Lisi, A. Rizzoli and L. Sabatini, *Sylow synchronization in finite
  groups: the good case*, [arXiv:2609.28403](https://arxiv.org/abs/2609.28403).
-/

section

namespace Kourovka.«21.26»

/-- The negation of `eureka_kourovka_21_26`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_21_26_false :
    ¬ (∀ (G : Type) (_ : Group G), Finite G → Nontrivial G →
      ∀ H : (p : (Nat.card G).primeFactors) → Sylow (p : ℕ) G,
        ∃ x : G, ∀ p : (Nat.card G).primeFactors,
          Minimal
            (· ∈ Set.range fun g : G ↦
              (H p : Subgroup G) ⊓ (H p : Subgroup G).map (MulAut.conj g).toMonoidHom)
            ((H p : Subgroup G) ⊓ (H p : Subgroup G).map (MulAut.conj x).toMonoidHom)) := by
  sorry
