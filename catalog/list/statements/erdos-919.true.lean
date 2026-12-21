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

/-! Eureka open problem `erdos-919`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/919.lean` at 5f895c05f41b, theorem `erdos_919.variants.aleph_1`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 919

*References:*
- [erdosproblems.com/919](https://www.erdosproblems.com/919)
- [Er69b] Erdős, P., Problems and results in chromatic graph theory. Proof Techniques in Graph
  Theory (Proc. Second Ann Arbor Graph Theory Conf., Ann Arbor, Mich., 1968) (1969), 27-35.
- [ErHa68b] Erdős, P. and Hajnal, A., On chromatic number of infinite graphs. (1968), 83--98.
- [Ba84] Baumgartner, J. E., Generic graph construction. J. Symbolic Logic (1984), 234--240.
- [FoLa88] Foreman, M. and Laver, R., Some downwards transfer properties for $\aleph_2$.
  Adv. in Math. (1988), 230--238.
- [Sh90] Shelah, S., Incompactness for chromatic numbers of graphs. A tribute to Paul Erdős,
  Cambridge Univ. Press (1990), 361--371.
-/

section

universe u

open Cardinal Ordinal
open scoped Cardinal Ordinal

namespace Erdos919

/--
What if instead we ask for $G$ to have chromatic number $\aleph_1$?

By `erdos_919.variants.aleph_1_iff` this asks whether there is a graph on $\aleph_2$ vertices with
uncountable chromatic number all of whose subgraphs on $\aleph_1$ vertices have chromatic number
$\leq \aleph_0$. The answer is yes under CH (`erdos_919.variants.aleph_1_of_CH`) and whenever
the $\aleph_2$ question has a positive answer (`erdos_919.variants.aleph_2_imp_aleph_1`).
-/
theorem _root_.eureka_erdos_919 :
    ∃ G : SimpleGraph (ω_ 2 ^ 2 : Ordinal.{u}).ToType, G.chromaticCardinal = ℵ₁ ∧
      ∀ X : Set (ω_ 2 ^ 2 : Ordinal.{u}).ToType, typeLT X < ω_ 2 ^ 2 →
        (G.induce X).chromaticCardinal ≤ ℵ₀ := by
  sorry
