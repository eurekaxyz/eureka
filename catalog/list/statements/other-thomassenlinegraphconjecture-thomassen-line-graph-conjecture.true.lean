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

/-! Eureka open problem `other-thomassenlinegraphconjecture-thomassen-line-graph-conjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Other/ThomassenLineGraphConjecture.lean` at 5f895c05f41b, theorem `thomassen_line_graph_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Thomassen's conjecture on Hamiltonian line graphs

The line graph $L(G)$ of a graph $G$ has the edges of $G$ as vertices, two edges being adjacent
when they share an endpoint. Thomassen conjectured that every $4$-connected line graph is
Hamiltonian [Th86]. By Ryjáček's closure, it is equivalent to the Matthews–Sumner conjecture
that every $4$-connected claw-free graph is Hamiltonian [MS84], [Ry97].

*References:*
* [Open Problem Garden](https://www.openproblemgarden.org/op/hamiltonian_cycles_in_line_graphs)
* [Th86] Thomassen, C. (1986). "Reflections on graph theory." *J. Graph Theory* 10,
  pp. 309--324.
* [MS84] Matthews, M. M., Sumner, D. P. (1984). "Hamiltonian results in $K_{1,3}$-free graphs."
  *J. Graph Theory* 8, pp. 139--146.
* [Ry97] Ryjáček, Z. (1997). "On a closure concept in claw-free graphs." *J. Combin. Theory
  Ser. B* 70, pp. 217--224.
* [Zh91] Zhan, S. (1991). "On hamiltonian line graphs and connectivity." *Discrete Math.* 89,
  pp. 89--95.
* [KV12] Kaiser, T., Vrána, P. (2012). "Hamilton cycles in 5-connected line graphs." *European
  J. Combin.* 33, pp. 924--947. [arXiv:1009.3754](https://arxiv.org/abs/1009.3754)
* [KRV26] Kabela, A., Ryjáček, Z., Vrána, P. "Equivalent formulation of Thomassen's conjecture
  using Tutte paths in claw-free graphs." *J. Graph Theory* (2026).
  [arXiv:1907.08029](https://arxiv.org/abs/1907.08029)
-/

section

open SimpleGraph

namespace ThomassenLineGraphConjecture

/--
**Thomassen's conjecture.** Every $4$-connected line graph is Hamiltonian [Th86]. Kabela,
Ryjáček and Vrána give an equivalent formulation in terms of Tutte paths [KRV26].

Here $G$ is a finite simple graph and `G.lineGraph` is its line graph $L(G)$, whose vertices are
the edges of $G$.
-/
theorem _root_.eureka_other_thomassenlinegraphconjecture_thomassen_line_graph_conjecture :
    ∀ {V : Type} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
      IsKConnected G.lineGraph 4 → G.lineGraph.IsHamiltonian := by
  sorry
