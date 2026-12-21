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

/-! Eureka open problem `arxiv-2211-10788-lucasfibonaccisumprimes`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2211.10788/LucasFibonacciSumPrimes.lean` at 5f895c05f41b, theorem `infinitely_many_lucas_fibonacci_sum_primes`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Primes of the form $F_n+L_{n+1}$

The third diagonal of the determinant Hosoya triangle contains the numbers $F_n+L_{n+1}$,
where $F_n$ and $L_n$ are the Fibonacci and Lucas numbers. Since
$L_{n+1}=F_n+F_{n+2}$, these numbers are $2F_n+F_{n+2}$. Their prime values begin
$5,23,37,97,157,1741,\ldots$. These are the terms of OEIS A091157 after its initial $3$,
which comes from extending the Fibonacci and Lucas indices to $n=-1$.

*References:*
- H.-Y. Ching, R. Flórez, F. Luca, A. Mukherjee, and J. C. Saunders,
  [Primes and composites in the determinant Hosoya triangle](https://arxiv.org/abs/2211.10788),
  introduction and Question 1 of Section 5.
- [OEIS A091157](https://oeis.org/A091157)
-/

section

namespace Arxiv.«2211.10788»

/-- The sum $F_n+L_{n+1}=2F_n+F_{n+2}$, using $F_0=0$ and $F_1=1$. -/
def lucasFibonacciSum (n : ℕ) : ℕ := 2 * Nat.fib n + Nat.fib (n + 2)

/-- The negation of `eureka_arxiv_2211_10788_lucasfibonaccisumprimes`: settling the problem the other way. -/
theorem _root_.eureka_arxiv_2211_10788_lucasfibonaccisumprimes_false :
    ¬ ({p : ℕ | p.Prime ∧ ∃ n, p = lucasFibonacciSum n}.Infinite) := by
  sorry
