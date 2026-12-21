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

/-! Eureka open problem `kourovka-18-117`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/18_117.lean` at 5f895c05f41b, theorem `kourovka_18_117`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 18.117

by P. Shumyatsky

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v51), Problem 18.117.

- [Sh15] P. Shumyatsky, *Commutators of elements of coprime orders in finite groups*,
  Forum Math., 27, no. 1 (2015), 575–583.
- [PS12] M. A. Pellegrini and P. Shumyatsky, *Coprime commutators in $PSL(2,q)$*,
  Arch. Math., 99 (2012), 501–507.
- [LOST10] M. W. Liebeck, E. A. O'Brien, A. Shalev and Pham Huu Tiep, *The Ore conjecture*,
  J. Eur. Math. Soc., 12, no. 4 (2010), 939–1008.
-/

section

open scoped commutatorElement

namespace Kourovka.«18.117»

/--
Is every element of a nonabelian finite simple group a commutator of two elements of coprime
orders?

The answer is known to be "yes" for the alternating groups [Sh15] and for $PSL(2, q)$ [PS12].

The hypothesis `∃ a b : G, a * b ≠ b * a` says that the group is nonabelian. The commutator
`⁅x, y⁆` is `x * y * x⁻¹ * y⁻¹`. Other conventions give the same set of commutators, and
coprimality of orders is symmetric, so the choice does not matter.
-/
theorem _root_.eureka_kourovka_18_117 :
    ∀ (G : Type) (_ : Group G), Finite G → IsSimpleGroup G → (∃ a b : G, a * b ≠ b * a) →
      ∀ g : G, ∃ x y : G, g = ⁅x, y⁆ ∧ Nat.Coprime (orderOf x) (orderOf y) := by
  sorry
