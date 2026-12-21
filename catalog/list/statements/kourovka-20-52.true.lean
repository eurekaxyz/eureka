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

/-! Eureka open problem `kourovka-20-52`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/20_52.lean` at 5f895c05f41b, theorem `kourovka_20_52`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 20.52

by D. MacHale

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v50), Problem 20.52.
-/

section

namespace Kourovka.«20.52»

/--
Let $k(G)$ be the number of conjugacy classes of a finite group $G$. Is it true that for every
integer $m > 0$ there exists a finite non-abelian group $G(m)$ of odd order such that
$|G(m)| - k(G(m)) = 16m$?
-/
theorem _root_.eureka_kourovka_20_52 :
    ∀ m > 0, ∃ (G : Type) (_ : Group G), Finite G ∧ (∃ a b : G, a * b ≠ b * a) ∧
      Odd (Nat.card G) ∧ Nat.card G = Nat.card (ConjClasses G) + 16 * m := by
  sorry
