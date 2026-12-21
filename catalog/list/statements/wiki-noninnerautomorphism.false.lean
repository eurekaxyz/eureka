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

/-! Eureka open problem `wiki-noninnerautomorphism`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/NonInnerAutomorphism.lean` at 5f895c05f41b, theorem `berkovich_non_inner_automorphism_order_p`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Finite $p$-Group Non-Inner Automorphisms

Wolfgang Gaschütz (1966) proved that every non-abelian finite $p$-group $G$ admits a
$p$-power-order non-inner automorphism; in that 1966 paper Gaschütz deduced that every finite
$p$-group of cardinality exceeding $p$ possesses an outer automorphism.

Whether every non-abelian finite $p$-group $G$ admits a non-inner automorphism of exact order $p$
(posed by Yakov Berkovich in 1973 as Problem 4.13 of the Kourovka Notebook) remains an open
question. Among known special cases, Alireza Abdollahi (2007) proved an affirmative answer whenever
$G$ has nilpotency class $2$.

*References:*
- [Wikipedia: Inner automorphism](https://en.wikipedia.org/wiki/Inner_automorphism)
- W. Gaschütz, *Nichtabelsche $p$-Gruppen besitzen äussere $p$-Automorphismen*, J. Algebra **4**
  (1966), 1–2.
- A. Abdollahi, *Finite $p$-groups of class $2$ have noninner automorphisms of order $p$*,
  J. Algebra **312** (2007), 876–879.
- V. D. Mazurov and E. I. Khukhro (eds.), *The Kourovka Notebook: Unsolved Problems in Group
  Theory*, Problem 4.13 (Ya. G. Berkovich, 1973).
-/

section

namespace NonInnerAutomorphism

/-- Predicate that a group $G$ admits an automorphism outside $\operatorname{Inn}(G)$. -/
def HasNonInnerAut (G : Type*) [Group G] : Prop :=
  ∃ φ : MulAut G, φ ∉ (MulAut.conj (G := G)).range

/-- The negation of `eureka_wiki_noninnerautomorphism`: settling the problem the other way. -/
theorem _root_.eureka_wiki_noninnerautomorphism_false :
    ¬ (∀ (p : ℕ) (hp : p.Prime) (G : Type*) [Group G] [Finite G] (hG : IsPGroup p G) (hnonab : ¬ ∀ a b : G, a * b = b * a), ∃ φ : MulAut G, φ ∉ (MulAut.conj (G := G)).range ∧ orderOf φ = p) := by
  sorry
