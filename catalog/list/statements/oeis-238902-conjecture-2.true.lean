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

/-! Eureka open problem `oeis-238902-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/238902.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Number of integers $0 < k \le n$ such that $\pi(\pi(k n))$ is a square

The sequence $a(n)$ counts the number of integers $k \in \{1, \dots, n\}$ such that
$\pi(\pi(k n))$ is a square, where $\pi(x)$ is the prime counting function:
$$a(n) = |\{0 < k \le n : \pi(\pi(k n)) \text{ is a square}\}|$$

*References:*
- [A238902](https://oeis.org/A238902)
- [Problems on combinatorial properties of primes](https://arxiv.org/abs/1402.6641)
  by *Zhi-Wei Sun* (2014)
-/

section

namespace OeisA238902

open Finset

/-- Number of integers $0 < k \le n$ such that $\pi(\pi(k n))$ is a square. -/
def a (n : ℕ) : ℕ :=
  ((Icc 1 n).filter fun k =>
    let m := Nat.primeCounting (Nat.primeCounting (k * n))
    m.sqrt ^ 2 = m).card

/--
Conjecture (ii): For every $n = 1, 2, 3, \dots$, there exists a positive integer
$k \le (n + 1) / 2$ such that $\pi(\pi(k n))$ is a triangular number.
-/
theorem _root_.eureka_oeis_238902_conjecture_2 (n : ℕ) (hn : 0 < n) :
    ∃ k : ℕ, 0 < k ∧ k ≤ (n + 1) / 2 ∧
      (Nat.primeCounting (Nat.primeCounting (k * n))).IsTriangular := by
  sorry
