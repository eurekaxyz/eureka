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

/-! Eureka open problem `kourovka-8-8`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/8_8.lean` at 5f895c05f41b, theorem `kourovka_8_8b`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 8.8

by R. I. Grigorchuk

Both parts of the problem are due to D. V. Anosov.

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v46)
-/

section

namespace Kourovka.«8.8»

/--
Does there exist a non-cyclic finitely presented group $G$ which contains an
element $a$ such that each element of $G$ is conjugate to some power of $a$?

Here a power of $a$ means $a^n$ for some $n \in \mathbb{Z}$.
-/
theorem _root_.eureka_kourovka_8_8 :
    ∃ (G : Type) (_ : Group G), ¬ IsCyclic G ∧ Group.IsFinitelyPresented G ∧
      ∃ a : G, ∀ g : G, ∃ n : ℤ, IsConj g (a ^ n) := by
  sorry
