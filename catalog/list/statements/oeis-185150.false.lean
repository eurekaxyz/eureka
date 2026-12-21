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

set_option autoImplicit false

/-! Eureka open problem `oeis-185150`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/185150.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of odd primes between $n^2$ and $(n+1)^2$ with $(n/p) = 1$

$a(n)$ is the number of odd primes $p$ between $n^2$ and $(n+1)^2$ such that the Legendre symbol
$\left(\frac{n}{p}\right) = 1$.

*References:*
- [A185150](https://oeis.org/A185150)
- Z.-W. Sun, "Conjectures involving primes and quadratic forms", arXiv preprint
  [arXiv:1211.1588](https://arxiv.org/abs/1211.1588) [math.NT], 2012.-/

section

namespace OeisA185150

/-- Number of odd primes $p \in (n^2, (n+1)^2)$ with $(n/p) = 1$. -/
def a (n : ℕ) : ℕ :=
  ∑ p ∈ Finset.Ioo (n ^ 2) ((n + 1) ^ 2),
    if p.Prime ∧ p ≠ 2 ∧ jacobiSym (n : ℤ) p = 1 then 1 else 0

/-- The negation of `eureka_oeis_185150`: settling the problem the other way. -/
theorem _root_.eureka_oeis_185150_false :
    ¬ (∀ (n : ℕ) (hn : 0 < n), 0 < a n) := by
  sorry
