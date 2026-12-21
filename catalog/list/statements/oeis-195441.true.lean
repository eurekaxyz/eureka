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

/-! Eureka open problem `oeis-195441`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/195441.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Denominator of $B_{n+1}(x) - B_{n+1}$

The sequence $a(n)$ is the least common multiple of the denominators of the coefficients of the
polynomial $B_{n+1}(x) - B_{n+1}$, where $B_m(x) = \sum_{k=0}^m \binom{m}{k} B_{m-k} x^k$ is the
$m$-th Bernoulli polynomial and $B_m$ is the $m$-th Bernoulli number.

*References:*
- [A195441](https://oeis.org/A195441)
- [Finiteness of Bernoulli polynomials](https://arxiv.org/abs/2310.01325)
  by *Bernd C. Kellner*, J. Integer Seq. 27 (2024)
-/

section

namespace OeisA195441

/--
The least common multiple of the denominators of the coefficients of $B_{n+1}(x) - B_{n+1}$.
Since $B_{n+1}(x) - B_{n+1} = \sum_{k=1}^{n+1} \binom{n+1}{k} B_{n+1-k} x^k$, this is the least
common multiple of the denominators of $\binom{n+1}{k} B_{n+1-k}$ for $1 \le k \le n + 1$.
-/
def a (n : ℕ) : ℕ :=
  let N := n + 1
  (Finset.Icc 1 N).lcm fun k => (((N.choose k : ℚ) * bernoulli (N - k)).den)

/--
The equation $a(n-1) = \operatorname{rad}(n+1)$ has only finitely many solutions, where
$\operatorname{rad}(n)$ is the radical of $n$. It is conjectured that
$S = \{3, 5, 8, 9, 11, 27, 29, 35, 59\}$ is the full set of all such solutions.
- _Bernd C. Kellner_, Oct 18 2023
-/
theorem _root_.eureka_oeis_195441 :
    {n : ℕ | 1 ≤ n ∧ a (n - 1) = UniqueFactorizationMonoid.radical (n + 1)} =
      ({3, 5, 8, 9, 11, 27, 29, 35, 59} : Finset ℕ) := by
  sorry
