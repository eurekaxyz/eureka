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

/-! Eureka open problem `erdos-149`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/149.lean` at 5f895c05f41b, theorem `erdos_149`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 149

*References:*
- [erdosproblems.com/149](https://www.erdosproblems.com/149)
- [FGST89] Faudree, R. J., Gyárfás, A., Schelp, R. H. and Tuza, Zs., Induced matchings in
  bipartite graphs. Discrete Math. (1989), 83-87.
- [An92] Andersen, L. D., The strong chromatic index of a cubic graph is at most 10. Discrete
  Math. (1992), 231-252.
- [HHT93] Horák, P., He, Q. and Trotter, W. T., Induced matchings in cubic graphs. J. Graph
  Theory (1993), 151-160.
- [HJK22] Hurley, E., de Joannis de Verclos, R. and Kang, R. J., An improved procedure for
  colouring graphs of bounded local density. Adv. Comb. (2022).
-/

section

open Finset SimpleGraph

namespace Erdos149

/--
Let $G$ be a finite graph with maximum degree $\Delta$. Is it true that
$sq(G) \le \frac{5}{4}\Delta^2$?

Here $sq(G)$ is the strong chromatic index: the least $k$ such that the edges of $G$ can be
partitioned into $k$ sets of strongly independent edges. A question of Erdős and Nešetřil.
-/
theorem _root_.eureka_erdos_149 :
    ∀ (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj],
      (G.strongChromaticIndex : ℝ) ≤ 5 / 4 * (G.maxDegree : ℝ) ^ 2 := by
  sorry
