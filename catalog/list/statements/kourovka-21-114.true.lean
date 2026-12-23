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

/-! Eureka open problem `kourovka-21-114`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/21_114.lean` at e1e1fae55a4e, theorem `kourovka_21_114`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 21.114

by L. Sabatini

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 21.114.
-/

section

namespace Kourovka.«21.114»

/--
A finite group $G$ is called weakly ab-maximal if $|H:[H,H]|\leqslant|G:[G,G]|$ for all
$H\leqslant G$.
-/
def IsWeaklyAbMaximal (G : Type*) [Group G] : Prop :=
  ∀ H : Subgroup G, (commutator H).index ≤ (commutator G).index

/--
A finite group $G$ is called weakly ab-maximal if $|H:[H,H]|\leqslant|G:[G,G]|$ for all
$H\leqslant G$. Do weakly ab-maximal groups have bounded derived length? It is known that weakly
ab-maximal groups are direct products of weakly ab-maximal $p$-groups (F. Lisi, L. Sabatini,
J. Group Theory, 27 (2024), 1203–1217).

Bounded derived length means that there is one $N$ such that the $N$-th derived subgroup of
every finite weakly ab-maximal group is trivial.
-/
theorem _root_.eureka_kourovka_21_114 :
    ∃ N : ℕ, ∀ (G : Type) (_ : Group G), Finite G → IsWeaklyAbMaximal G →
      Subgroup.derivedSeries G N = ⊥ := by
  sorry
