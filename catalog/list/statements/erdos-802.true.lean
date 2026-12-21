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

/-! Eureka open problem `erdos-802`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/802.lean` at 5f895c05f41b, theorem `erdos_802`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 802

*References:*
- [erdosproblems.com/802](https://www.erdosproblems.com/802)
- [AEKS81] Ajtai, M. and Erdős, P. and Komlós, J. and Szemerédi, E., *On Turán's theorem for
  sparse graphs*. Combinatorica (1981), 313-317.
- [AKS80] Ajtai, Miklós and Komlós, János and Szemerédi, Endre, *A note on Ramsey numbers*.
  J. Combin. Theory Ser. A (1980), 354-360.
- [Al96b] Alon, Noga, *Independence numbers of locally sparse graphs and a Ramsey type problem*.
  Random Structures Algorithms (1996), 271-278.
- [Sh95] Shearer, James B., *On the independence number of sparse graphs*. Random Structures
  Algorithms (1995), 269-271.
-/

section

open Real

namespace Erdos802

open scoped Classical in
/--
Is it true that any $K_r$-free graph on $n$ vertices with average degree $t$ contains an
independent set on
$$\gg_r \frac{\log t}{t}n$$
many vertices?

A conjecture of Ajtai, Erdős, Komlós, and Szemerédi [AEKS81].
-/
theorem _root_.eureka_erdos_802 :
    ∀ r : ℕ, ∃ c > (0 : ℝ), ∀ n : ℕ, ∀ G : SimpleGraph (Fin n),
    G.CliqueFree r →
      c * (log G.averageDegree / G.averageDegree) * n ≤ G.indepNum := by
  sorry
