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

/-! Eureka open problem `erdos-1053`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1053.lean` at 5f895c05f41b, theorem `erdos_1053`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 1053

*References:*
- [erdosproblems.com/1053](https://www.erdosproblems.com/1053)
- [Gu04] Guy, Richard K., Unsolved problems in number theory. Springer-Verlag, New York (2004).
-/

section

open ArithmeticFunction Filter
open scoped ArithmeticFunction.sigma

namespace Erdos1053

/--
Call a number $k$-perfect if $\sigma(n)=kn$, where $\sigma(n)$ is the sum of the divisors
of $n$. Must $k=o(\log\log n)$?

A question of Erdős, as reported in problem B2 of Guy's collection [Gu04].
The little-$o$ relation is taken as $n \to \infty$ within the positive integers for which
$\sigma(n) = kn$ for some $k$; on this set, $\sigma(n)/n$ is precisely that multiplier $k$.
-/
theorem _root_.eureka_erdos_1053 :
    (fun n : ℕ ↦ (σ 1 n : ℝ) / (n : ℝ)) =o[atTop ⊓ 𝓟 {n : ℕ | ∃ k, Nat.IsPerfectFor n 1 k}]
      (fun n : ℕ ↦ Real.log (Real.log (n : ℝ))) := by
  sorry
