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

/-! Eureka open problem `other-ruskeysavage`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Other/RuskeySavage.lean` at 5f895c05f41b, theorem `ruskey_savage`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# The Ruskey–Savage problem

Ruskey and Savage asked whether every matching of the hypercube $Q_n$, $n \ge 2$, extends to a
Hamiltonian cycle of $Q_n$ [RS93]. The question is open; it is known for perfect matchings [Fi07],
for $n \le 5$ [WZ18], for matchings with few edges [DF19] and for matchings using at most five
directions [FH26]. Every matching extends to a $2$-factor [Fi19] and to a cycle through at least
two thirds of the vertices [FM25].

*References:*
* [Open Problem Garden](https://www.openproblemgarden.org/op/matchings_extends_to_hamilton_cycles_in_hypercubes)
* [RS93] Ruskey, F., Savage, C. (1993). "Hamilton cycles that extend transposition matchings in
  Cayley graphs of $S_n$." *SIAM J. Discrete Math.* 6, pp. 152--166.
* [Kr96] Kreweras, G. (1996). "Matchings and Hamiltonian cycles on hypercubes." *Bull. Inst.
  Combin. Appl.* 16, pp. 87--91.
* [Fi07] Fink, J. (2007). "Perfect matchings extend to Hamilton cycles in hypercubes."
  *J. Combin. Theory Ser. B* 97, pp. 1074--1076.
* [WZ18] Wang, F., Zhao, W. (2018). "Matchings extend to Hamiltonian cycles in 5-cube."
  *Discuss. Math. Graph Theory* 38, pp. 217--231.
* [DF19] Dvořák, T., Fink, J. (2019). "Gray codes extending quadratic matchings."
  *J. Graph Theory* 90, pp. 123--136.
* [Fi19] Fink, J. (2019). "Matchings extend into 2-factors in hypercubes." *Combinatorica* 39,
  pp. 77--84.
* [FM25] Fink, J., Mütze, T. (2025). "Matchings in hypercubes extend to long cycles."
  *SIAM J. Discrete Math.* 39, pp. 1826--1854.
  [arXiv:2401.01769](https://arxiv.org/abs/2401.01769)
* [FH26] Fink, J., Hotmar, V. (2026). "Matchings with five directions in hypercubes extend to
  Hamilton cycles and paths with prescribed ends." *Lecture Notes in Comput. Sci.*,
  pp. 258--269. [arXiv:2501.19029](https://arxiv.org/abs/2501.19029)
* [LW26] Lü, H., Wu, T. (2026). "On the complexity of extending prescribed linear forests to
  Hamiltonian cycles in hypercubes." [arXiv:2611.11476](https://arxiv.org/abs/2611.11476)
-/

section

open SimpleGraph

namespace RuskeySavage

/--
**The Ruskey–Savage problem.** Does every matching of the hypercube $Q_n$, $n \ge 2$, extend to
a Hamiltonian cycle of $Q_n$ [RS93]?
-/
theorem _root_.eureka_other_ruskeysavage :
    ∀ n : ℕ, 2 ≤ n → ∀ M : (hypercube n).Subgraph, M.IsMatching →
      ∃ (a : Fin n → Bool) (p : (hypercube n).Walk a a),
        p.IsHamiltonianCycle ∧ M.edgeSet ⊆ p.edgeSet := by
  sorry
