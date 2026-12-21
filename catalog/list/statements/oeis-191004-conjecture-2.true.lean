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

/-! Eureka open problem `oeis-191004-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/191004.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Representations of $n = p + q + (n \bmod 2)q$ with Jacobi symbol constraints

The sequence $a(n)$ counts the number of ways to write $n = p + q + (n \bmod 2)q$, where $p$ is an
odd prime and $q \le n/2$ is a prime such that $\left(\frac{q}{n}\right) = 1$ if $n$ is odd, and
$\left(\frac{(q+1)/2}{n+1}\right) = 1$ if $n$ is even.

*References:*
- [A191004](https://oeis.org/A191004)
- [Conjectures involving primes and quadratic forms](https://arxiv.org/abs/1211.1588)
  by *Zhi-Wei Sun*, arXiv:1211.1588 (2012)
-/

section

namespace OeisA191004

/--
Number of ways to write $n = p + q + (n \bmod 2)q$, where $p$ is an odd prime and $q \le n/2$ is a
prime such that $\left(\frac{q}{n}\right) = 1$ if $n$ is odd, and
$\left(\frac{(q+1)/2}{n+1}\right) = 1$ if $n$ is even.
-/
def a (n : ℕ) : ℕ :=
  ∑ q ∈ Finset.range (n / 2 + 1),
    if q.Prime ∧ 2 * q ≤ n then
      let p := if n % 2 = 1 then n - 2 * q else n - q
      if p.Prime ∧ p ≠ 2 then
        if n % 2 = 1 then
          if jacobiSym (q : ℤ) n = 1 then 1 else 0
        else
          if jacobiSym (((q + 1) / 2) : ℤ) (n + 1) = 1 then 1 else 0
      else 0
    else 0

/--
Refinement conjecture (odd case): Any odd number $2n+1 > 64$ not among $105, 247, 255, 1105$ can be
written as $p + 2q$, where $p$ and $q$ are primes, and $\left(\frac{q}{p'}\right) = 1$ for any prime
divisor $p'$ of $2n+1$.
- _Zhi-Wei Sun_, Dec 30 2012
-/
theorem _root_.eureka_oeis_191004_conjecture_2 (m : ℕ) (hm : 64 < m) (hodd : Odd m) (hnot : m ∉ ({105, 247, 255, 1105} : Finset ℕ)) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ m = p + 2 * q ∧
      ∀ p' ∈ m.primeFactors, jacobiSym (q : ℤ) p' = 1 := by
  sorry
