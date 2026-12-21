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

/-! Eureka open problem `erdos-1109`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1109.lean` at 5f895c05f41b, theorem `erdos_1109`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 1109

*References:*
- [erdosproblems.com/1109](https://www.erdosproblems.com/1109)
- [ErSa87] P. Erdős and A. Sárközy, *On divisibility properties of integers of the form
  $a+a'$*, Acta Math. Hungar. (1987), 117--122.
- [Gy01] Katalin Gyarmati, *On divisibility properties of integers of the form $ab+1$*,
  Period. Math. Hungar. (2001), 71--79.
- [Ko04] S. V. Konyagin, *Problems of the set of square-free numbers*,
  Izv. Ross. Akad. Nauk Ser. Mat. (2004), 63--90.
- [Sa92c] G. N. Sárközy, *On a problem of P. Erdős*, Acta Math. Hungar.
  (1992), 271--282.
-/

section

open Filter Asymptotics
open scoped Pointwise

namespace Erdos1109

/--
`f N` is the largest size of a subset `A ⊆ {1, ..., N}` such that every element
of `A + A` is squarefree.
-/
noncomputable def f (N : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ A : Finset ℕ,
    A ⊆ Finset.Icc 1 N ∧ (∀ n ∈ A + A, Squarefree n) ∧ A.card = k}

/--
Let $f(N)$ be the size of the largest subset $A\subseteq \{1,\ldots,N\}$ such that
every $n\in A+A$ is squarefree. Estimate $f(N)$. In particular, is it true that
$f(N)\leq N^{o(1)}$, or even $f(N) \leq (\log N)^{O(1)}$?

This theorem formalizes the subpolynomial bound as `f(N) = O(N^ε)` for every `ε > 0`.
-/
theorem _root_.eureka_erdos_1109 :
    ∀ ε > (0 : ℝ),
      (fun N : ℕ => (f N : ℝ)) ≪ fun N : ℕ => (N : ℝ) ^ ε := by
  sorry
