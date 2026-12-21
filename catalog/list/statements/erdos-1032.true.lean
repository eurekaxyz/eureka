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

/-! Eureka open problem `erdos-1032`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1032.lean` at 5f895c05f41b, theorem `erdos_1032`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 1032

*References:*
- [erdosproblems.com/1032](https://www.erdosproblems.com/1032)
- [Er93] Erdős, P., *Some of my favorite solved and unsolved problems in graph theory*.
  Quaestiones Math. 16 (1993), 333-350.
- [Va99] Various, *Some of Paul's favorite problems*. Booklet produced for the conference
  "Paul Erdős and his mathematics", Budapest, July 1999 (1999).
- [Di52] Dirac, G. A., *A property of $4$-chromatic graphs and some remarks on critical graphs*.
  J. London Math. Soc. 27 (1952), 85-92.
- [Si72] Simonovits, M., *On colour-critical graphs*. Studia Sci. Math. Hungar. 7 (1972), 67-81.
- [To72] Toft, B., *Two theorems on critical $4$-chromatic graphs*. Studia Sci. Math. Hungar. 7
  (1972), 83-89.
- [Ma15] Markström, K. (ed.), *Problem collection from the IML programme: Graphs, Hypergraphs,
  and Computing*. [arXiv:1511.00270](https://arxiv.org/abs/1511.00270) (2015). Problem 5.1
  (M. Simonovits).

See also [erdosproblems.com/917](https://www.erdosproblems.com/917) and
[erdosproblems.com/944](https://www.erdosproblems.com/944).
-/

section

open Filter

namespace Erdos1032

/-- A graph `G` is `k`-critical if it has chromatic number `k` and every proper subgraph has
chromatic number less than `k`. For a finite graph a proper subgraph misses a vertex or an edge, so
this holds iff `G.IsCritical k` (deleting any vertex lowers the chromatic number) and deleting any
edge lowers the chromatic number.

The definition on the problem page uses only the edge condition. This would allow isolated
vertices, but a minimum degree $\geq cn$ with $c > 0$ excludes them, so the two notions agree in
the statements below. -/
def IsKCritical {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  G.IsCritical k ∧ ∀ e ∈ G.edgeSet, G.IsCriticalEdge e

open scoped Classical in
/--
We say that a graph is $4$-chromatic critical if it has chromatic number $4$, and removing any edge
decreases the chromatic number to $3$.

Is there, for arbitrarily large $n$, a $4$-chromatic critical graph on $n$ vertices with minimum
degree $\gg n$?

This is a question of Erdős [Er93, p. 341] (see also [Va99, 3.60]). We read $\gg n$ as
$\geq cn$ for a fixed constant $c > 0$.
-/
theorem _root_.eureka_erdos_1032 :
    ∃ c : ℝ, 0 < c ∧ ∃ᶠ n : ℕ in atTop,
      ∃ G : SimpleGraph (Fin n), IsKCritical G 4 ∧ c * (n : ℝ) ≤ (G.minDegree : ℝ) := by
  sorry
