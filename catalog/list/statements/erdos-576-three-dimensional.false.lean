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

set_option autoImplicit false

/-! Eureka open problem `erdos-576-three-dimensional`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/576.lean` at 5f895c05f41b, theorem `erdos_576.variants.three_dimensional`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 576

*References:*
- [erdosproblems.com/576](https://www.erdosproblems.com/576)
- [Er74c] Erdős, Paul, *Extremal problems on graphs and hypergraphs*. (1974), 75-84.
- [Er81] Erdős, P., *On the combinatorial problems which I would most like to see solved*.
  Combinatorica (1981), 25-42.
- [Er93] Erdős, Paul, *Some of my favorite solved and unsolved problems in graph theory*.
  Quaestiones Math. (1993), 333-350.
- [ErSi70] Erdős, P. and Simonovits, M., *Some extremal problems in graph theory*.
  Combinatorial theory and its applications, I-III (1970), 377-390.
- [SuTo22] Sudakov, Benny and Tomon, István, *The extremal number of tight cycles*.
  Int. Math. Res. Not. IMRN (2022), 9663-9684.
- [JaSu22] Janzer, O. and Sudakov, B., *On the Turán number of the hypercube*.
  arXiv:2211.02015 (2024).
-/

section

namespace Erdos576

open Asymptotics Filter SimpleGraph

/-- The negation of `eureka_erdos_576_three_dimensional`: settling the problem the other way. -/
theorem _root_.eureka_erdos_576_three_dimensional_false :
    ¬ ((fun n : ℕ => (extremalNumber n (hypercube 3) : ℝ)) =Θ[atTop]
        (fun n : ℕ => (n : ℝ) ^ (8 / 5 : ℝ))) := by
  sorry
