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

/-! Eureka open problem `erdos-165-conjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/165.lean` at 5f895c05f41b, theorem `erdos_165.variants.conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 165

*References:*
- [erdosproblems.com/165](https://www.erdosproblems.com/165)
- [Er61] Erdős, P., *Graph theory and probability. II*. Canad. J. Math. (1961), 346-352.
- [Er71] Erdős, P., *Some unsolved problems in graph theory and combinatorial analysis*.
  Combinatorial Mathematics and its Applications (Proc. Conf., Oxford, 1969) (1971), 97-109.
- [Er90b] Erdős, Paul, *Problems and results on graphs and hypergraphs: similarities and
  differences*. Mathematics of Ramsey theory (1990), 12-28.
- [Er93] Erdős, Paul, *Some of my favorite solved and unsolved problems in graph theory*.
  Quaestiones Math. (1993), 333-350.
- [Er97c] Erdős, Paul, *Some of my favorite problems and results*. The mathematics of Paul Erdős,
  I (1997), 47-67.
- [Sh83] Shearer, J. B., *A note on the independence number of triangle-free graphs*. Discrete
  Math. (1983), 83-87.
- [Ki95] Kim, J. H., *The Ramsey number $R(3,t)$ has order of magnitude $t^2/\log t$*. Random
  Structures Algorithms (1995), 173-207.
- [CJMS25] Campos, M. and Jenssen, M. and Michelen, M. and Sahasrabudhe, J., *A new lower bound
  for the Ramsey numbers $R(3,k)$*. arXiv:2505.13371 (2025).
- [HHKP25] Hefty, Z. and Horn, P. and King, D. and Pfender, F., *Improving $R(3,k)$ in just two
  bites*. arXiv:2510.19718 (2025).
- [BoKe21] Bohman, T. and Keevash, P., *Dynamic concentration of the triangle-free process*.
  Random Structures Algorithms 58 (2021), 221–293.
- [PGM20] Fiz Pontiveros, G., Griffiths, S. and Morris, R., *The triangle-free process and the
  Ramsey number $R(3,k)$*. Mem. Amer. Math. Soc. 263 (2020), no. 1274.
-/

section

open Filter

open scoped Asymptotics

open Real Topology

namespace Erdos165

local notation "R(" k ", " l ")" => SimpleGraph.classicalRamsey k l

/--
Campos, Jenssen, Michelen and Sahasrabudhe [CJMS25] and Hefty, Horn, King and Pfender [HHKP25]
conjecture that $R(3,k) \sim \frac{k^2}{2\log k}$.
-/
theorem _root_.eureka_erdos_165_conjecture :
    (fun k : ℕ ↦ (R(3, k) : ℝ)) ~[atTop] (fun k : ℕ ↦ (k : ℝ) ^ 2 / (2 * Real.log k)) := by
  sorry
