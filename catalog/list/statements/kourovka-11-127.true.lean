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

/-! Eureka open problem `kourovka-11-127`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/11_127.lean` at 5f895c05f41b, theorem `kourovka_11_127`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 11.127

by V. P. Shunkov

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 11.127.
-/

section

namespace Kourovka.«11.127»

/--
Is every group of exponent 12 locally finite?

A group is locally finite if every finitely generated subgroup is finite. The hypothesis
$g^{12} = 1$ for all $g$ allows exponents that divide $12$; this gives the same question, since
$G$ is locally finite exactly when $G \times \mathbb{Z}/12$ is, and $G \times \mathbb{Z}/12$ has
exponent exactly $12$.
-/
theorem _root_.eureka_kourovka_11_127 :
    ∀ (G : Type) (_ : Group G), (∀ g : G, g ^ 12 = 1) →
      ∀ s : Finset G, Finite (Subgroup.closure (s : Set G)) := by
  sorry
