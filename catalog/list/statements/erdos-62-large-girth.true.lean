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

/-! Eureka open problem `erdos-62-large-girth`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/62.lean` at 5f895c05f41b, theorem `erdos_62.variants.large_girth`: the other theorems of the file and the project's own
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
Erdős wrote [Er87] that 'probably' every graph with chromatic number $\aleph_1$ contains as
subgraphs all graphs with chromatic number $4$ with sufficiently large girth.

We state this for finite graphs $H$. The girth bound $g$ may depend on $G$. Since there are
finite graphs with chromatic number $4$ and arbitrarily large girth, a positive answer implies
a positive answer to `erdos_62`.
-/
theorem _root_.eureka_erdos_62_large_girth :
    ∀ (V : Type) (G : SimpleGraph V), G.chromaticCardinal = ℵ_ 1 →
        ∃ g : ℕ, ∀ (W : Type) [Finite W] (H : SimpleGraph W),
          H.chromaticCardinal = 4 → g ≤ H.girth → H ⊑ G := by
  sorry
