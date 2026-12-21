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

/-! Eureka open problem `wiki-propertyb`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/PropertyB.lean` at 5f895c05f41b, theorem `erdos_lovasz_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# The Property B Number

For an `n`-uniform finite hypergraph, Property B means that the vertices admit a two-colouring
with no monochromatic edge. The number `m(n)` is the minimum number of edges in an `n`-uniform
hypergraph without Property B.

*References:*
- [Wikipedia: Property B](https://en.wikipedia.org/wiki/Property_B)
- [EL75] Erdős, Paul, and László Lovász. "Problems and results on 3-chromatic hypergraphs and some
  related questions." Infinite and Finite Sets (1975), 609-627.
  https://www.renyi.hu/~p_erdos/1975-34.pdf
- [GL24] Grill, Karl, and Daniel Linzmayer. "Improved Lower Bounds for Property B."
  https://arxiv.org/abs/2403.05674
- [Erdős Problems: Property B](https://mathweb.ucsd.edu/~erdosproblems/erdos/newproblems/PropertyB.html)
-/

section

open Filter Set

namespace PropertyBNumber

/-- An `n`-uniform finite set system that does not have Property B. -/
def IsCounterexample {m v : ℕ} (n : ℕ) (A : Fin m → Finset (Fin v)) : Prop :=
  (∀ i, (A i).card = n) ∧ ¬Finset.HasPropertyB (Finset.univ.image A)

/-- The possible edge counts of finite `n`-uniform hypergraphs without Property B. -/
def counterexampleSizes (n : ℕ) : Set ℕ :=
  {m | ∃ (v : ℕ) (A : Fin m → Finset (Fin v)), IsCounterexample n A}

/-- The Property B number `m(n)`: the minimum number of edges in an `n`-uniform hypergraph
without Property B. -/
noncomputable def propertyBNumber (n : ℕ) : ℕ :=
  sInf (counterexampleSizes n)

/-- The negation of `eureka_wiki_propertyb`: settling the problem the other way. -/
theorem _root_.eureka_wiki_propertyb_false :
    ¬ ((fun n : ℕ ↦ (propertyBNumber n : ℝ)) =Θ[atTop]
      (fun n : ℕ ↦ (n : ℝ) * 2 ^ n)) := by
  sorry
