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

/-! Eureka open problem `wiki-superperfectnumbers`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/Superperfectnumbers.lean` at 5f895c05f41b, theorem `twoFivePerfect`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# (m,k)-perfect numbers

A positive integer $n$ is $(m,k)$-perfect if $\sigma^m(n)=kn$, where $\sigma^m$ is the
$m$-th iterate of the sum-of-divisors function.

*References:*
 - [Wikipedia](https://en.wikipedia.org/wiki/Superperfect_number#Generalizations)
 - [Wikipedia](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_mathematics#General)
-/

section

open ArithmeticFunction.sigma

namespace Superperfect

/-- The negation of `eureka_wiki_superperfectnumbers`: settling the problem the other way. -/
theorem _root_.eureka_wiki_superperfectnumbers_false :
    ¬ (¬ ∃ n, Nat.IsPerfectFor n 2 5) := by
  sorry
