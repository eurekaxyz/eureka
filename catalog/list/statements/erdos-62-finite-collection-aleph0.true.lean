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

/-! Eureka open problem `erdos-62-finite-collection-aleph0`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/62.lean` at 5f895c05f41b, theorem `erdos_62.variants.finite_collection_aleph0`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 62

*References:*
- [erdosproblems.com/62](https://www.erdosproblems.com/62)
- [Er87] Erdős, Paul, *Some problems on finite and infinite graphs*. Logic and combinatorics
  (Arcata, Calif., 1985), Contemp. Math. 65 (1987), 223-228.
- [Er90] Erdős, Paul, *Some of my favourite unsolved problems*. A tribute to Paul Erdős (1990),
  467-478.
- [Er95d] Erdős, Paul, *Some of my favourite problems in various branches of combinatorics*.
  Matematiche (Catania) 47 (1992), no. 2, 231-240 (1995).
- [Va99] Various, *Some of Paul's favorite problems*. Booklet produced for the conference "Paul
  Erdős and his mathematics", Budapest, July 1999 (1999), Problem 7.89.
-/

section

open Cardinal SimpleGraph

namespace Erdos62

/--
The stronger version of `erdos_62.variants.finite_collection` [Er87]: given finitely many graphs
$G_1, \dots, G_n$ with chromatic number $\aleph_1$, must there be a graph $H$ with chromatic
number $\aleph_0$ which is a subgraph of every $G_i$?
-/
theorem _root_.eureka_erdos_62_finite_collection_aleph0 :
    ∀ (n : ℕ) (V : Fin n → Type) (G : ∀ i, SimpleGraph (V i)),
        (∀ i, (G i).chromaticCardinal = ℵ_ 1) →
          ∃ (W : Type) (H : SimpleGraph W), H.chromaticCardinal = ℵ₀ ∧ ∀ i, H ⊑ G i := by
  sorry
