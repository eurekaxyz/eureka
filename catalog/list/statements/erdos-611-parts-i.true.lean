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

/-! Eureka open problem `erdos-611-parts-i`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/611.lean` at 5f895c05f41b, theorem `erdos_611.parts.i`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 611

*References:*
- [erdosproblems.com/611](https://www.erdosproblems.com/611)
- [EGT92] Erdős, Paul and Gallai, Tibor and Tuza, Zsolt, *Covering the cliques of a graph with
  vertices*. Discrete Math. (1992), 279-289.
- [Er94] Erdős, P., *Problems and results on set systems and hypergraphs*. Extremal problems for
  finite sets (Visegrád, 1991) (1994), 217-227.
- [Er99] Erdős, Paul, *A selection of problems and results in combinatorics*. Combin. Probab.
  Comput. (1999), 1-6.
-/

section

open Filter

namespace Erdos611

/-- `AllMaximalCliquesAtLeast G k` means that every maximal clique of `G` has at least `k`
vertices. -/
def AllMaximalCliquesAtLeast {V : Type} (G : SimpleGraph V) (k : ℝ) : Prop :=
  ∀ s ∈ G.cliqueSizes, k ≤ (s : ℝ)

/--
`cliqueThreshold c n` is $k_c(n)$: the least $k$ such that every graph on $n$ vertices whose
maximal cliques all have at least $k$ vertices satisfies $\tau(G) < (1 - c)n$.

For large $n$ only $k \geq 2$ matters, since some triangle-free graph has $\tau(G) \geq (1 - c)n$;
so ignoring maximal cliques on one vertex does not change $k_c(n)$ asymptotically.
-/
noncomputable def cliqueThreshold (c : ℝ) (n : ℕ) : ℕ :=
  sInf {k : ℕ | ∀ G : SimpleGraph (Fin n), AllMaximalCliquesAtLeast G (k : ℝ) →
    (G.cliqueTransversalNumber : ℝ) < (1 - c) * (n : ℝ)}

/--
For a graph $G$ let $\tau(G)$ denote the minimal number of vertices that include at least one
from each maximal clique of $G$. Is it true that if all maximal cliques in $G$ have at least $cn$
vertices then $\tau(G) = o_c(n)$?

Here $n$ is the number of vertices, and $o_c(n)$ is uniform over all such graphs on $n$ vertices.
$\tau(G)$ is `SimpleGraph.cliqueTransversalNumber`, which (as in Erdős Problem 151) ignores
maximal cliques on one vertex; this makes no difference here, since for large $n$ every maximal
clique has at least $cn \geq 2$ vertices.
-/
theorem _root_.eureka_erdos_611_parts_i :
    ∀ c > (0 : ℝ), ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ G : SimpleGraph (Fin n),
      AllMaximalCliquesAtLeast G (c * (n : ℝ)) →
        (G.cliqueTransversalNumber : ℝ) ≤ ε * (n : ℝ) := by
  sorry
