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

/-! Eureka open problem `kourovka-12-4-parts-i`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/12_4.lean` at 5f895c05f41b, theorem `kourovka_12_4.parts.i`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 12.4

by R. Brandl

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 12.4.
-/

section

namespace Kourovka.«12.4»

open scoped commutatorElement

/--
Let $G$ be a group and assume that we have $[x,y]^{3}=1$ for all $x,y\in G$. Is $G^{\prime}$ of
finite exponent?

By a result of N. D. Gupta and N. S. Mendelssohn, 1967, we know that $G^{\prime}$ is a 3-group.

Mathlib's commutator is `⁅x, y⁆ = x * y * x⁻¹ * y⁻¹`, which is $[x^{-1},y^{-1}]$ in the
Notebook's convention $[x,y]=x^{-1}y^{-1}xy$; since the hypothesis is for all $x, y$, the two
readings agree.
-/
theorem _root_.eureka_kourovka_12_4_parts_i :
    ∀ (G : Type) (_ : Group G), (∀ x y : G, ⁅x, y⁆ ^ 3 = 1) →
      ∃ n : ℕ, 0 < n ∧ ∀ g ∈ commutator G, g ^ n = 1 := by
  sorry
