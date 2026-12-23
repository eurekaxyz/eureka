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

/-! Eureka open problem `erdos-1157-brown-erdos-sos`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1157.lean` at e1e1fae55a4e, theorem `erdos_1157.variants.brown_erdos_sos`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 1157

*References:*
- [erdosproblems.com/1157](https://www.erdosproblems.com/1157)
- [BES73] Brown, W. G. and Erdős, P. and S\'os, V. T., Some extremal problems on {$r$}-graphs.
  (1973), 53--63.
-/

section

namespace Erdos1157

open Filter Asymptotics

/--
The Brown–Erdős–Sós conjecture. For $r>t\geq 2$ and $s\geq 3$, if
$k\geq (r-t)s+t+1$ then $\mathrm{ex}_r(n,\mathcal{F})=o(n^t)$.
Here $r$ is the uniformity and $t$ is the exponent.
-/
theorem _root_.eureka_erdos_1157_brown_erdos_sos (r t k s : ℕ) (ht : 2 ≤ t) (hr : t < r) (hs : 3 ≤ s) (hk : (r - t) * s + t + 1 ≤ k) :
    (fun n ↦ (Hypergraph.configurationExtremalNumber n r k s : ℝ)) =o[atTop]
      (fun n ↦ (n : ℝ) ^ t) := by
  sorry
