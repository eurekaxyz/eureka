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

/-! Eureka open problem `erdos-1174-parts-i`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1174.lean` at 5f895c05f41b, theorem `erdos_1174.parts.i`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 1174

*References:*
- [erdosproblems.com/1174](https://www.erdosproblems.com/1174)
- [Va99] Various, *Some of Paul's favorite problems*. Booklet produced for the conference
  "Paul Erdős and his mathematics", Budapest, July 1999 (1999), problem 7.91.
-/

section

open Cardinal
open scoped Cardinal

namespace Erdos1174

/--
**Erdős Problem 1174, part (i)** [Va99, 7.91]. A problem of Erdős and Hajnal:
does there exist a graph $G$ with no $K_4$ such that every edge colouring of $G$
with countably many colours contains a monochromatic $K_3$?

For simplicity the colourings are given on all unordered pairs $\operatorname{Sym}_2(V)$;
only the values on the edges of $G$ matter, since a monochromatic triangle is witnessed by
edges alone.

Shelah proved that a graph with this property can consistently exist, so the
problem is not disprovable in ZFC; whether such a graph exists outright remains open.
-/
theorem _root_.eureka_erdos_1174_parts_i :
    ∃ (V : Type) (G : SimpleGraph V), G.CliqueFree 4 ∧
      ∀ c : Sym2 V → ℕ, ∃ x y z : V,
        G.Adj x y ∧ G.Adj y z ∧ G.Adj x z ∧
        c s(x, y) = c s(y, z) ∧ c s(y, z) = c s(x, z) := by
  sorry
