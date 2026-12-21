/-
Copyright 2025 The Formal Conjectures Authors.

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

/-! Eureka open problem `erdos-1106`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1106.lean` at 5f895c05f41b, theorem `erdos_1106.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 1106

*References:*
- [erdosproblems.com/1106](https://www.erdosproblems.com/1106)
- [ScWi87] Schinzel, A. and Wirsing, E., Multiplicative properties of the partition function.
  Proc. Indian Acad. Sci. Math. Sci. (1987), 297--303.
-/

section

open Nat Finset Filter Topology

namespace Erdos1106

/--
Let $p(n)$ be the partition number of $n$ and $F(n)$ be the number of distinct prime factors of
$\prod_{i= 1} ^ {n} p(n)$, $F(n)>n$ for sufficiently large $n$.
-/
theorem _root_.eureka_erdos_1106 :
    ∀ᶠ n in atTop, #(∏ i ∈ Icc 1 n, partitionNumber i).primeFactors > n := by
  sorry
