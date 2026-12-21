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

/-! Eureka open problem `wotw-graphconjecture182`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/WrittenOnTheWallII/GraphConjecture182.lean` at 5f895c05f41b, theorem `conjecture182`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Written on the Wall II - Conjecture 182

*Reference:*
[E. DeLaVina, Written on the Wall II, Conjectures of Graffiti.pc](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html)

The register (checked 9 December 2026) lists this conjecture as open, with a submission that has
not been reviewed.

As in Conjecture 181, the degrees of the vertices of $B(G^2)$ are measured in $G^2$.
-/

section

namespace WrittenOnTheWallII.GraphConjecture182

open SimpleGraph

open scoped Classical in
/--
WOWII [Conjecture 182](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html)

For a simple connected graph $G$ on at least two vertices,
$$L_s(G) + b(G) \ge \Delta(B(G^2)) + \mathrm{diam}(G),$$
where $L_s(G)$ is the maximum number of leaves of a spanning tree, $b(G)$ is the order of a
largest induced bipartite subgraph, $G^2$ is the square of $G$, $B(G^2)$ is the set of vertices
of maximum eccentricity in $G^2$, and $\Delta(B(G^2))$ is the largest degree in $G^2$ of a vertex
of $B(G^2)$.
-/
theorem _root_.eureka_wotw_graphconjecture182 {α : Type*} [Fintype α] [DecidableEq α] [Nontrivial α] (G : SimpleGraph α) [DecidableRel G.Adj] (hG : G.Connected) :
    let H := graphSquare G
    let B := Finset.univ.filter fun v => v ∈ H.maxEccentricityVertices
    ((B.sup fun v => H.degree v : ℕ) : ℝ) + G.diam ≤ Ls G + b G := by
  sorry
