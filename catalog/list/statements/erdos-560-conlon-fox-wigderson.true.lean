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

/-! Eureka open problem `erdos-560-conlon-fox-wigderson`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/560.lean` at 5f895c05f41b, theorem `erdos_560.variants.conlon_fox_wigderson`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 560

*References:*
- [erdosproblems.com/560](https://www.erdosproblems.com/560)
- [EFRS82] Erdős, P. and Faudree, R. J. and Rousseau, C. C. and Schelp, R. H., Ramsey numbers
  for brooms. Proceedings of the thirteenth Southeastern conference on combinatorics, graph
  theory and computing (1982), 283-293.
- [ErRo93] Erdős, P. and Rousseau, C. C., The size Ramsey number of a complete bipartite graph.
  Discrete Math. (1993), 259-262.
- [EFRS78b] Erdős, P. and Faudree, R. J. and Rousseau, C. C. and Schelp, R. H., The size Ramsey
  number. Period. Math. Hungar. (1978), 145-161.
- [NeRo78] Nešetřil, J. and Rödl, V., The structure of critical Ramsey graphs.
  Acta Math. Acad. Sci. Hungar. (1978), 295-300.
- [CFW23] Conlon, D. and Fox, J. and Wigderson, Y., Three early problems on size Ramsey numbers.
  Combinatorica (2023), 743-768.
-/

section

namespace Erdos560

open Filter SimpleGraph
open scoped Asymptotics

local notation "r̂(" n ")" =>
  sizeRamsey (completeBipartiteGraph (Fin n) (Fin n))
    (completeBipartiteGraph (Fin n) (Fin n))

/--
Conlon, Fox, and Wigderson [CFW23] conjecture that
$$\hat{R}(K_{s,t})\asymp s^2t2^s$$
for all $s\leq t$, and so in particular we should have
$$\hat{R}(K_{n,n})\asymp n^32^n.$$
-/
theorem _root_.eureka_erdos_560_conlon_fox_wigderson :
    (fun n : ℕ ↦ (r̂(n) : ℝ)) =Θ[atTop] (fun n : ℕ ↦ (n : ℝ) ^ 3 * 2 ^ n) := by
  sorry
