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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `wiki-stablefieldconjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/StableFieldConjecture.lean` at 5f895c05f41b, theorem `stable_field_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Stable field conjecture

A structure's first-order theory is model-theoretically stable when no partitioned formula defines
arbitrarily long finite half-graphs (Shelah's order property; see
`FirstOrder.Ring.IsStableRing`). Every algebraically closed field is stable in `Language.ring`
([Ma02, Example 4.1.14]; [Wikipedia: Stable theory](https://en.wikipedia.org/wiki/Stable_theory)).
Motivated by the classification of superstable fields [CS80], the **stable field conjecture**
(listed on [Wikipedia's unsolved problems list](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_mathematics#Model_theory_and_formal_languages))
states that any infinite field $K$ whose
theory in `Language.ring` is stable must be separably closed (`IsSepClosed K`). Finite fields are
excluded because every finite ring is automatically stable while no finite field is separably
closed.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_mathematics#Model_theory_and_formal_languages)
  (model-theory section, stating the stable field conjecture)
- [Wikipedia: Stable theory](https://en.wikipedia.org/wiki/Stable_theory)
  (order-property characterization and stability of algebraically closed fields)
- [CS80] G. Cherlin and S. Shelah, *Superstable fields and groups*, Ann. Math. Logic **18**
  (1980), no. 3, 227–270.
- [Ma02] D. Marker, *Model Theory: An Introduction*, Graduate Texts in Mathematics **217**,
  Springer, 2002, Example 4.1.14.
-/

section

namespace StableFieldConjecture

open FirstOrder FirstOrder.Language

/-- **Stable field conjecture** ([CS80];
[Wikipedia](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_mathematics#Model_theory_and_formal_languages)).
Any infinite field $K$ that is stable in `Language.ring` is separably closed (`IsSepClosed K`). -/
theorem _root_.eureka_wiki_stablefieldconjecture (K : Type*) [Field K] [Infinite K] (hK : FirstOrder.Ring.IsStableRing K) :
    IsSepClosed K := by
  sorry
