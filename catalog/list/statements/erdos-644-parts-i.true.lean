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

/-! Eureka open problem `erdos-644-parts-i`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/644.lean` at 5f895c05f41b, theorem `erdos_644.parts.i`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 644

*References:*
- [erdosproblems.com/644](https://www.erdosproblems.com/644)
- [EFKT92] Erdős, P. and Fon-Der-Flaass, D. and Kostochka, A. V. and Tuza, Zs., Small transversals in
  uniform hypergraphs. Siberian Adv. Math. (1992), 82-88.
-/

section

namespace Erdos644

open Filter Asymptotics

/--
Let $f(k,r)$ be minimal such that if $A_1,A_2,\ldots$ is a family of sets, all of size $k$, such
that for every collection of $r$ of the $A_is$ there is some pair $\{x,y\}$ which intersects all of
the $A_j$, then there is some set of size $f(k,r)$ which intersects all of the sets $A_i$. Is it
true that
$$f(k,7)=(1+o(1))\frac{3}{4}k?$$
-/
theorem _root_.eureka_erdos_644_parts_i :
    (fun k ↦ ((Hypergraph.subfamilyTransversalBound k 7 2).toNat : ℝ)) ~[atTop]
      (fun k ↦ (3 / 4 : ℝ) * k) := by
  sorry
