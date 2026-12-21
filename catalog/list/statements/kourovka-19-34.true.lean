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

/-! Eureka open problem `kourovka-19-34`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/19_34.lean` at 5f895c05f41b, theorem `kourovka_19_34`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 19.34

by D. Gonçalves, T. Nasybullov

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 19.34.

- [GN19] D. L. Gonçalves and T. Nasybullov, *On groups where the twisted conjugacy class of the
  unit element is a subgroup*, Comm. Algebra, 47, no. 3 (2019), 930–944,
  [arXiv:1705.06842](https://arxiv.org/abs/1705.06842).
-/

section

namespace Kourovka.«19.34»

open scoped commutatorElement

/--
Let $G$ be a finitely generated group such that for every element $g\in G$ the set of commutators
$\{[x,g]\mid x\in G\}$ is a subgroup of $G$. Is it true that $G$ is residually nilpotent?

A group is residually nilpotent if the intersection of the terms $\gamma_n(G)$, $n = 1, 2, \ldots$,
of its lower central series is trivial.

The statement uses the commutator $x g x^{-1} g^{-1}$. With the other convention
$[x,g] = x^{-1} g^{-1} x g$ the set for $g$ is the set of the statement for $g^{-1}$, so the
hypothesis is the same.

The answer is affirmative if $G$ is finite.
-/
theorem _root_.eureka_kourovka_19_34 :
    ∀ (G : Type) (_ : Group G), Group.FG G →
      (∀ g : G, ∃ H : Subgroup G, (H : Set G) = Set.range fun x : G ↦ ⁅x, g⁆) →
      ⨅ n : ℕ, (⊤ : Subgroup G).lowerCentralSeries n = ⊥ := by
  sorry
