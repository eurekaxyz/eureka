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

/-! Eureka open problem `oeis-240088`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/240088.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Ways of writing $n$ as an ordered sum of a triangular, square, and pentagonal number

The sequence $a(n)$ counts the number of tuples $(i, j, k) \in \mathbb{N}^3$ such that
$T_i + S_j + P_k = n$, where $T_i = i(i+1)/2$, $S_j = j^2$, and $P_k = k(3k-1)/2$:
$$a(n) = |\{(i, j, k) \in \mathbb{N}^3 : i(i+1)/2 + j^2 + k(3k-1)/2 = n\}|$$

*References:*
- [A240088](https://oeis.org/A240088)
- [On universal sums of polygonal numbers](https://doi.org/10.1007/s11425-015-4994-4)
  by *Zhi-Wei Sun*, Sci. China Math. **58** (2015), 1367–1396.
-/

section

namespace OeisA240088

open Finset

/-- Number of ways of writing $n$ as an ordered sum of a triangular number, a square,
and a pentagonal number. -/
def a (n : ℕ) : ℕ :=
  ∑ i ∈ range (n + 2), ∑ j ∈ range (n + 2), ∑ k ∈ range (n + 2),
    if Nat.triangular i + j ^ 2 + Nat.polygonalNumber 5 k = n then 1 else 0

/-- The negation of `eureka_oeis_240088`: settling the problem the other way. -/
theorem _root_.eureka_oeis_240088_false :
    ¬ (∀ (n : ℕ), 0 < a n) := by
  sorry
