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

/-! Eureka open problem `erdos-739`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/739.lean` at 5f895c05f41b, theorem `erdos_739`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 739

*References:*
- [erdosproblems.com/739](https://www.erdosproblems.com/739)
- [dBE51] de Bruijn, N. G. and Erdős, P., *A colour problem for infinite graphs and a problem in
  the theory of relations*. Indag. Math. (1951), 369-373.
- [Ga73] Galvin, F., *Chromatic numbers of subgraphs*. Period. Math. Hungar. (1973), 117-119.
- [Ko88b] Komjáth, Péter, *Consistency results on infinite graphs*. Israel J. Math. (1988),
  285-294.
- [Sh90] Shelah, Saharon, *Incompactness for chromatic numbers of graphs*. A tribute to Paul Erdős
  (1990), 361-371.
-/

section

open Cardinal SimpleGraph

universe u

namespace Erdos739

/--
Let $\mathfrak{m}$ be an infinite cardinal and $G$ be a graph with chromatic number $\mathfrak{m}$.
Is it true that, for every infinite cardinal $\mathfrak{n}< \mathfrak{m}$, there exists a subgraph
of $G$ with chromatic number $\mathfrak{n}$?

A question of Galvin [Ga73]. Komjáth [Ko88b] proved it is consistent that
$2^{\aleph_0}=2^{\aleph_1}=2^{\aleph_2}=\aleph_3$ and that there exist graphs which fail this
property (with $\mathfrak{m}=\aleph_2$ and $\mathfrak{n}=\aleph_1$), so the statement below is
not provable in ZFC (if ZFC is consistent). Shelah [Sh90] proved that, assuming the axiom of
constructibility, the answer is yes with $\mathfrak{m}=\aleph_2$ and $\mathfrak{n}=\aleph_1$. It
remains open whether the answer is yes assuming the Generalized Continuum Hypothesis (see
`erdos_739.variants.gch`), so the statement is not known to be refutable either. Consistency
results about models of ZFC are not directly formalizable inside Lean's fixed model, so only the
question is recorded here.

The subgraph need not be induced (see `erdos_739.variants.induced`). The hypothesis that
$\mathfrak{m}$ is infinite follows from $\aleph_0 \le \mathfrak{n} < \mathfrak{m}$.
-/
theorem _root_.eureka_erdos_739 :
    ∀ (V : Type u) (G : SimpleGraph V) (n : Cardinal.{u}),
      ℵ₀ ≤ n → n < G.chromaticCardinal →
        ∃ H : G.Subgraph, H.coe.chromaticCardinal = n := by
  sorry
