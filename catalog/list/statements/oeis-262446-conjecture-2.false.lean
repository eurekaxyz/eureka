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

/-! Eureka open problem `oeis-262446-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/262446.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Additive decompositions of $\pi(\frac{n(n+1)}{2} + 1)$

Number of ways to write $\pi(\frac{n(n+1)}{2} + 1) = \pi(\frac{k(k+1)}{2} + 1) +
\pi(\frac{m(m+1)}{2} + 1)$ with $0 < k < m < n$, where $\pi(x)$ is the prime-counting function.

*References:*
- [A262446](https://oeis.org/A262446)
- [Problems on combinatorial properties of primes](https://arxiv.org/abs/1402.6641)
  by *Zhi-Wei Sun*, arXiv:1402.6641 (2014)
-/

section

namespace OeisA262446

/-- The auxiliary sequence $b(n) = \pi(\frac{n(n+1)}{2} + 1)$ (A262439). -/
def b (n : ℕ) : ℕ :=
  Nat.primeCounting (Nat.triangular n + 1)

/--
Number of ways to write $b(n) = b(k) + b(m)$ with $0 < k < m < n$.
-/
def a (n : ℕ) : ℕ :=
  let target := b n
  ∑ k ∈ Finset.Ico 1 n,
    ((Finset.Ico (k + 1) n).filter (fun m => target = b k + b m)).card

/-- The set of exceptional integers $n > 3$ for which $a(n) = 1$. -/
def singletons : Finset ℕ :=
  {4, 6, 11, 21, 54, 253, 325}

/-- The negation of `eureka_oeis_262446_conjecture_2`: settling the problem the other way. -/
theorem _root_.eureka_oeis_262446_conjecture_2_false :
    ¬ (∀ (n : ℕ) (hn : 3 < n), a n = 1 ↔ n ∈ singletons) := by
  sorry
