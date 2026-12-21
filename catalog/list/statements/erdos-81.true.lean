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

/-! Eureka open problem `erdos-81`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/81.lean` at 5f895c05f41b, theorem `erdos_81`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 81

*References:*
- [erdosproblems.com/81](https://www.erdosproblems.com/81)
- [EOZ93] Erdős, Paul and Ordman, Edward T. and Zalcstein, Yechezkel,
  *Clique partitions of chordal graphs*. Combin. Probab. Comput. (1993), 409–415.
- [CEO94] Chen, Guan-Tao and Erdős, Paul and Ordman, Edward T.,
  *Clique partitions of split graphs*. Combinatorics, graph theory, algorithms and applications
  (Beijing, 1993) (1994), 21–30.
-/

section

namespace Erdos81

open SimpleGraph

/-- Let $G$ be a chordal graph on $n$ vertices - that is, $G$ has no induced cycles of
length greater than $3$. Can the edges of $G$ be partitioned into $n^2/6+O(n)$ many cliques? -/
theorem _root_.eureka_erdos_81 :
    ∃ C : ℝ, ∀ n : ℕ, ∀ G : SimpleGraph (Fin n), G.IsChordal →
      ∃ P : Finset (Finset (Fin n)), G.IsCliqueEdgePartition P ∧
        (P.card : ℝ) ≤ (n : ℝ) ^ 2 / 6 + C * n := by
  sorry
